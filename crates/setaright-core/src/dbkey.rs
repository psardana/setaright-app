// SPDX-License-Identifier: GPL-3.0-or-later
//! The key that encrypts the local database (SQLCipher, AES-256).
//!
//! 32 random bytes, made on the first start and kept in the system
//! password store next to the mailbox passwords; nothing to type. The same
//! key can be written as 24 recovery words (the BIP-39 English word list),
//! shown once so that the database can be opened again if the password
//! store is lost. Without the key or the words the database cannot be read.

use crate::secret::{Secret, SecretStore};
use crate::store::Store;
use std::path::Path;
use zeroize::Zeroizing;

/// The name the first version kept the key under, for one database only.
/// A key found there is moved to its database's own name (see `key_name`).
pub const KEY_NAME: &str = "database-key";

/// The name under which a database's key is kept in the password store:
/// one per database file, so the app's database and the command line's
/// (different folders) never overwrite each other's key.
pub fn key_name(path: &Path) -> String {
    let file = path.file_name().map(|f| f.to_os_string()).unwrap_or_default();
    let folder = path.parent().filter(|p| !p.as_os_str().is_empty()).unwrap_or(Path::new("."));
    let folder =
        std::fs::canonicalize(folder).or_else(|_| std::env::current_dir().map(|d| d.join(folder))).unwrap_or_else(|_| folder.to_path_buf());
    let full = folder.join(file);
    let digest = ring::digest::digest(&ring::digest::SHA256, full.to_string_lossy().as_bytes());
    let short: String = digest.as_ref()[..8].iter().map(|b| format!("{b:02x}")).collect();
    format!("{KEY_NAME} {short}")
}

pub struct DbKey(Zeroizing<[u8; 32]>);

impl DbKey {
    /// A new random key.
    pub fn generate() -> Result<DbKey, String> {
        use ring::rand::SecureRandom;
        let mut bytes = Zeroizing::new([0u8; 32]);
        ring::rand::SystemRandom::new().fill(bytes.as_mut()).map_err(|_| "could not get random bytes".to_string())?;
        Ok(DbKey(bytes))
    }

    /// The key from its 24 recovery words (spaces and case do not matter).
    pub fn from_words(words: &str) -> Result<DbKey, String> {
        let normalized = words.split_whitespace().map(str::to_lowercase).collect::<Vec<_>>().join(" ");
        let mnemonic = bip39::Mnemonic::parse_in_normalized(bip39::Language::English, &normalized)
            .map_err(|_| "these are not the 24 recovery words of a Setaright database".to_string())?;
        let entropy = Zeroizing::new(mnemonic.to_entropy());
        let bytes: [u8; 32] =
            entropy.as_slice().try_into().map_err(|_| "these are not the 24 recovery words of a Setaright database".to_string())?;
        Ok(DbKey(Zeroizing::new(bytes)))
    }

    /// The 24 recovery words.
    pub fn words(&self) -> Zeroizing<String> {
        let mnemonic = bip39::Mnemonic::from_entropy_in(bip39::Language::English, self.0.as_ref()).expect("32 bytes make 24 words");
        Zeroizing::new(mnemonic.words().collect::<Vec<_>>().join(" "))
    }

    /// Lower-case hex, as SQLCipher takes a raw key.
    pub(crate) fn hex(&self) -> Zeroizing<String> {
        Zeroizing::new(self.0.iter().map(|b| format!("{b:02x}")).collect())
    }

    fn from_hex(text: &str) -> Result<DbKey, String> {
        let text = text.trim();
        if text.len() != 64 {
            return Err("the stored database key is damaged".to_string());
        }
        let mut bytes = Zeroizing::new([0u8; 32]);
        for (i, byte) in bytes.iter_mut().enumerate() {
            *byte = u8::from_str_radix(&text[2 * i..2 * i + 2], 16).map_err(|_| "the stored database key is damaged".to_string())?;
        }
        Ok(DbKey(bytes))
    }
}

fn get(secrets: &dyn SecretStore, name: &str) -> Result<Option<DbKey>, String> {
    match secrets.get(name) {
        Ok(secret) => DbKey::from_hex(secret.expose()).map(Some),
        Err(e) if e.starts_with("no password for") => Ok(None),
        Err(e) => Err(e),
    }
}

/// The key of the database at `path` from the password store, if one is
/// kept there. A key under the first version's single name is taken only
/// if it opens this database, and is then kept under its own name.
pub fn load(secrets: &dyn SecretStore, path: &Path) -> Result<Option<DbKey>, String> {
    if let Some(key) = get(secrets, &key_name(path))? {
        return Ok(Some(key));
    }
    match get(secrets, KEY_NAME)? {
        Some(key) if file_state(path) == FileState::Encrypted && Store::open_encrypted(path, &key).is_ok() => {
            save(secrets, path, &key)?;
            Ok(Some(key))
        }
        _ => Ok(None),
    }
}

pub fn save(secrets: &dyn SecretStore, path: &Path, key: &DbKey) -> Result<(), String> {
    secrets.set(&key_name(path), &Secret::new(key.hex().to_string()))
}

/// What a database file on disk is.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum FileState {
    Absent,
    /// An ordinary, unencrypted SQLite file (from before encryption).
    Plain,
    /// Anything else: an encrypted database.
    Encrypted,
}

pub fn file_state(path: &Path) -> FileState {
    use std::io::Read;
    let Ok(mut file) = std::fs::File::open(path) else { return FileState::Absent };
    let mut head = [0u8; 16];
    match file.read(&mut head) {
        Ok(0) => FileState::Absent,
        Ok(16) if &head == b"SQLite format 3\0" => FileState::Plain,
        _ => FileState::Encrypted,
    }
}

/// How opening went.
pub enum Opened {
    /// Ready. `new_key` is set when the key was made just now (first start,
    /// or an unencrypted database was converted): show its words once.
    Ready { store: Store, new_key: bool },
    /// The database is encrypted but its key is not in the password store
    /// (a new computer, a reset password store): the 24 words are needed.
    NeedsWords,
}

/// Opens the database at `path`, encrypted: creates it with a new key, or
/// converts an unencrypted one once, or opens it with the stored key.
pub fn open_protected(path: &Path, secrets: &dyn SecretStore) -> Result<Opened, String> {
    let state = file_state(path);
    let (key, new_key) = match (load(secrets, path)?, state) {
        (Some(key), _) => (key, false),
        (None, FileState::Encrypted) => return Ok(Opened::NeedsWords),
        (None, _) => {
            let key = DbKey::generate()?;
            save(secrets, path, &key)?;
            (key, true)
        }
    };
    if state == FileState::Plain {
        Store::encrypt_existing(path, &key)?;
    }
    Ok(Opened::Ready { store: Store::open_encrypted(path, &key)?, new_key })
}

/// Opens an encrypted database with its 24 recovery words and keeps the key
/// in the password store again.
pub fn recover(path: &Path, secrets: &dyn SecretStore, words: &str) -> Result<Store, String> {
    let key = DbKey::from_words(words)?;
    let store = Store::open_encrypted(path, &key).map_err(|_| "these words do not open this database".to_string())?;
    save(secrets, path, &key)?;
    Ok(store)
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::secret::MemorySecrets;

    fn folder(name: &str) -> std::path::PathBuf {
        let dir = std::env::temp_dir().join(format!("setaright-dbkey-{name}-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        std::fs::create_dir_all(&dir).unwrap();
        dir
    }

    #[test]
    fn the_key_and_its_words_belong_together() {
        let key = DbKey::generate().unwrap();
        let words = key.words();
        assert_eq!(words.split(' ').count(), 24);
        let back = DbKey::from_words(&words.to_uppercase().replace(' ', "  ")).unwrap();
        assert_eq!(back.hex().as_str(), key.hex().as_str());
        assert!(DbKey::from_words("not the right words at all").is_err());
        let mut wrong: Vec<&str> = words.split(' ').collect();
        wrong.swap(0, 1);
        assert!(
            DbKey::from_words(&wrong.join(" ")).is_err()
                || DbKey::from_words(&wrong.join(" ")).unwrap().hex().as_str() != key.hex().as_str()
        );
    }

    #[test]
    fn a_new_database_is_encrypted_and_opens_only_with_its_key() {
        let dir = folder("new");
        let path = dir.join("setaright.sqlite");
        let secrets = MemorySecrets::default();
        let Opened::Ready { store, new_key } = open_protected(&path, &secrets).unwrap() else { panic!("ready") };
        assert!(new_key);
        store.set_setting("language", "de").unwrap();
        drop(store);
        assert_eq!(file_state(&path), FileState::Encrypted, "no readable SQLite header on disk");
        let raw = std::fs::read(&path).unwrap();
        assert!(!raw.windows(8).any(|w| w == b"language"), "the content is not readable in the file");
        // With the stored key: opens, nothing new to show.
        let Opened::Ready { store, new_key } = open_protected(&path, &secrets).unwrap() else { panic!("ready") };
        assert!(!new_key);
        assert_eq!(store.setting("language").unwrap().as_deref(), Some("de"));
        drop(store);
        // A wrong key does not open it.
        assert!(Store::open_encrypted(&path, &DbKey::generate().unwrap()).is_err());
        let _ = std::fs::remove_dir_all(dir);
    }

    #[test]
    fn an_old_unencrypted_database_is_converted_once_and_keeps_everything() {
        let dir = folder("convert");
        let path = dir.join("setaright.sqlite");
        {
            let plain = Store::open(&path).unwrap();
            plain.set_setting("countries", "de,at").unwrap();
            plain.add_profile_item("name", "Erika Mustermann", "").unwrap();
        }
        assert_eq!(file_state(&path), FileState::Plain);
        let secrets = MemorySecrets::default();
        let Opened::Ready { store, new_key } = open_protected(&path, &secrets).unwrap() else { panic!("ready") };
        assert!(new_key, "a key was made for the conversion");
        assert_eq!(store.setting("countries").unwrap().as_deref(), Some("de,at"));
        assert_eq!(store.profile().unwrap()[0].value, "Erika Mustermann");
        drop(store);
        assert_eq!(file_state(&path), FileState::Encrypted);
        let leftovers: Vec<String> = std::fs::read_dir(&dir)
            .unwrap()
            .flatten()
            .map(|e| e.file_name().to_string_lossy().to_string())
            .filter(|n| n.contains("plain") || n.ends_with(".tmp"))
            .collect();
        assert!(leftovers.is_empty(), "{leftovers:?}");
        let _ = std::fs::remove_dir_all(dir);
    }

    #[test]
    fn two_databases_keep_two_keys_and_an_old_single_key_is_moved() {
        let dir = folder("two");
        std::fs::create_dir_all(dir.join("app")).unwrap();
        std::fs::create_dir_all(dir.join("cli")).unwrap();
        let (app, cli) = (dir.join("app/setaright.sqlite"), dir.join("cli/setaright.sqlite"));
        let secrets = MemorySecrets::default();
        let Opened::Ready { store, .. } = open_protected(&app, &secrets).unwrap() else { panic!("ready") };
        store.set_setting("language", "de").unwrap();
        drop(store);
        let Opened::Ready { store, .. } = open_protected(&cli, &secrets).unwrap() else { panic!("ready") };
        drop(store);
        assert_ne!(key_name(&app), key_name(&cli));
        // The second database did not take the first one's key away.
        let Opened::Ready { store, new_key } = open_protected(&app, &secrets).unwrap() else { panic!("app still opens") };
        assert!(!new_key);
        assert_eq!(store.setting("language").unwrap().as_deref(), Some("de"));
        drop(store);
        // A key kept under the first version's single name: moved, if it fits.
        let old = MemorySecrets::default();
        let key = load(&secrets, &app).unwrap().unwrap();
        old.set(KEY_NAME, &Secret::new(key.hex().to_string())).unwrap();
        assert!(load(&old, &cli).unwrap().is_none(), "it does not open the other database");
        assert_eq!(load(&old, &app).unwrap().unwrap().hex().as_str(), key.hex().as_str());
        assert!(old.get(&key_name(&app)).is_ok(), "now kept under its own name");
        let _ = std::fs::remove_dir_all(dir);
    }

    #[test]
    fn a_lost_key_is_replaced_by_the_recovery_words() {
        let dir = folder("recover");
        let path = dir.join("setaright.sqlite");
        let secrets = MemorySecrets::default();
        let Opened::Ready { store, .. } = open_protected(&path, &secrets).unwrap() else { panic!("ready") };
        store.set_setting("language", "en").unwrap();
        drop(store);
        let words = load(&secrets, &path).unwrap().unwrap().words();
        // A new computer: the password store is empty.
        let fresh = MemorySecrets::default();
        assert!(matches!(open_protected(&path, &fresh).unwrap(), Opened::NeedsWords));
        assert!(recover(&path, &fresh, "abandon ability able about above absent absorb abstract absurd abuse access accident account accuse achieve acid acoustic acquire across act action actor actress actual").is_err());
        let store = recover(&path, &fresh, &words).unwrap();
        assert_eq!(store.setting("language").unwrap().as_deref(), Some("en"));
        drop(store);
        assert!(matches!(open_protected(&path, &fresh).unwrap(), Opened::Ready { new_key: false, .. }));
        let _ = std::fs::remove_dir_all(dir);
    }
}
