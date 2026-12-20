// SPDX-License-Identifier: GPL-3.0-or-later
//! App passwords: typed by the person at a hidden prompt, kept in the
//! operating system's keychain, wiped from memory after use.
//!
//! A password never goes into a file, an environment variable, the
//! database, a log line or the tool's output. [`Secret`] has no `Display`,
//! its `Debug` prints three stars, and nothing in this crate writes its
//! content anywhere except to the keychain and to the mail server it
//! belongs to, over TLS.

#[cfg(any(test, feature = "test-support"))]
use std::collections::HashMap;
#[cfg(any(test, feature = "test-support"))]
use std::sync::Mutex;
use zeroize::Zeroizing;

/// A password in memory. The bytes are overwritten when it is dropped.
pub struct Secret(Zeroizing<String>);

impl Secret {
    pub fn new(value: String) -> Secret {
        Secret(Zeroizing::new(value))
    }

    /// The password itself. Call only where it is handed to a mail server
    /// login or to the keychain.
    pub fn expose(&self) -> &str {
        &self.0
    }

    pub fn is_empty(&self) -> bool {
        self.0.is_empty()
    }
}

impl std::fmt::Debug for Secret {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        f.write_str("Secret(***)")
    }
}

/// Where passwords are kept.
pub trait SecretStore {
    fn set(&self, key: &str, secret: &Secret) -> Result<(), String>;
    fn get(&self, key: &str) -> Result<Secret, String>;
    fn delete(&self, key: &str) -> Result<(), String>;
}

/// The key under which an account's password is kept.
pub fn account_key(username: &str, imap_host: &str, imap_port: u16) -> String {
    format!("{username}@{imap_host}:{imap_port}")
}

/// The operating system's password store: the login keychain on macOS,
/// the Credential Manager on Windows, the Secret Service (GNOME Keyring,
/// KWallet) on Linux. One entry per account, under a service name and the
/// account key. On macOS these are the same generic-password items as
/// before, so existing entries keep working.
pub struct Keychain {
    service: String,
}

impl Keychain {
    /// Service name for real accounts.
    pub const SERVICE: &'static str = "Setaright mail account";
    /// Service name for the throwaway test mailbox; safe to delete.
    pub const TEST_SERVICE: &'static str = "Setaright test mailbox (safe to delete)";

    pub fn new(service: &str) -> Keychain {
        Keychain { service: service.to_string() }
    }

    fn entry(&self, key: &str) -> Result<keyring_core::Entry, String> {
        system_store()?;
        keyring_core::Entry::new(&self.service, key).map_err(|e| format!("the system password store refused the entry: {e}"))
    }
}

/// Picks this system's password store once per run.
fn system_store() -> Result<(), String> {
    static READY: std::sync::OnceLock<Result<(), String>> = std::sync::OnceLock::new();
    READY
        .get_or_init(|| {
            #[cfg(target_os = "macos")]
            let store = apple_native_keyring_store::keychain::Store::new();
            #[cfg(target_os = "windows")]
            let store = windows_native_keyring_store::Store::new();
            #[cfg(target_os = "linux")]
            let store = zbus_secret_service_keyring_store::Store::new();
            #[cfg(not(any(target_os = "macos", target_os = "windows", target_os = "linux")))]
            let store: keyring_core::Result<std::sync::Arc<keyring_core::CredentialStore>> = Err(keyring_core::Error::NoDefaultStore);
            let store = store.map_err(|e| format!("this system's password store is not available: {e}"))?;
            keyring_core::set_default_store(store);
            Ok(())
        })
        .clone()
}

impl SecretStore for Keychain {
    fn set(&self, key: &str, secret: &Secret) -> Result<(), String> {
        self.entry(key)?
            .set_password(secret.expose())
            .map_err(|e| format!("could not store the password in the system password store: {e}"))
    }

    fn get(&self, key: &str) -> Result<Secret, String> {
        match self.entry(key)?.get_password() {
            Ok(password) => Ok(Secret::new(password)),
            Err(keyring_core::Error::NoEntry) => {
                Err(format!("no password for {key} in the system password store; run `setaright account add` again"))
            }
            Err(e) => Err(format!("could not read the system password store: {e}")),
        }
    }

    fn delete(&self, key: &str) -> Result<(), String> {
        self.entry(key)?.delete_credential().map_err(|e| format!("could not remove the password store entry: {e}"))
    }
}

/// Passwords in memory, for tests.
#[cfg(any(test, feature = "test-support"))]
#[derive(Default)]
pub struct MemorySecrets(Mutex<HashMap<String, String>>);

#[cfg(any(test, feature = "test-support"))]
impl SecretStore for MemorySecrets {
    fn set(&self, key: &str, secret: &Secret) -> Result<(), String> {
        self.0.lock().unwrap().insert(key.to_string(), secret.expose().to_string());
        Ok(())
    }

    fn get(&self, key: &str) -> Result<Secret, String> {
        self.0.lock().unwrap().get(key).cloned().map(Secret::new).ok_or_else(|| format!("no password for {key}"))
    }

    fn delete(&self, key: &str) -> Result<(), String> {
        self.0.lock().unwrap().remove(key);
        Ok(())
    }
}

/// Asks for a password at the terminal without showing what is typed.
/// Fails when there is no terminal, so a script cannot feed it silently.
pub fn prompt(label: &str) -> Result<Secret, String> {
    let typed = rpassword::prompt_password(label).map_err(|e| format!("could not read the password from the terminal: {e}"))?;
    let secret = Secret::new(typed);
    if secret.is_empty() {
        return Err("no password entered".to_string());
    }
    Ok(secret)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn a_secret_does_not_show_itself() {
        let secret = Secret::new("hunter2-dummy".into());
        assert_eq!(format!("{secret:?}"), "Secret(***)");
        assert_eq!(secret.expose(), "hunter2-dummy");
    }

    #[test]
    fn memory_store_round_trip() {
        let store = MemorySecrets::default();
        let key = account_key("tester", "127.0.0.1", 993);
        assert_eq!(key, "tester@127.0.0.1:993");
        assert!(store.get(&key).is_err());
        store.set(&key, &Secret::new("dummy".into())).unwrap();
        assert_eq!(store.get(&key).unwrap().expose(), "dummy");
        store.delete(&key).unwrap();
        assert!(store.get(&key).is_err());
    }

    /// Touches the real login keychain with a dummy value and removes it
    /// again. Not part of the normal test run: `cargo test -- --ignored keychain`.
    #[test]
    #[ignore]
    fn keychain_round_trip_with_a_dummy_password() {
        let keychain = Keychain::new(Keychain::TEST_SERVICE);
        let key = format!("unit-test-{}@127.0.0.1:0", std::process::id());
        keychain.set(&key, &Secret::new("dummy-not-a-real-password".into())).unwrap();
        assert_eq!(keychain.get(&key).unwrap().expose(), "dummy-not-a-real-password");
        keychain.delete(&key).unwrap();
        assert!(keychain.get(&key).is_err());
    }

    /// An entry written by macOS's own `security` tool, as the earlier
    /// version of this program wrote them, is read by the new store.
    #[cfg(target_os = "macos")]
    #[test]
    #[ignore]
    fn keychain_reads_an_entry_written_the_old_way() {
        let key = format!("compat-check-{}@127.0.0.1:0", std::process::id());
        let status = std::process::Command::new("security")
            .args(["add-generic-password", "-s", Keychain::TEST_SERVICE, "-a", &key, "-w", "dummy-compat-value"])
            .status()
            .unwrap();
        assert!(status.success());
        let keychain = Keychain::new(Keychain::TEST_SERVICE);
        assert_eq!(keychain.get(&key).unwrap().expose(), "dummy-compat-value");
        keychain.delete(&key).unwrap();
        assert!(keychain.get(&key).is_err());
    }
}
