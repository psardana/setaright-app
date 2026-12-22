// SPDX-License-Identifier: GPL-3.0-or-later
//! Downloading the local AI model, only when the person presses the button
//! (see `docs/a6-model-download-plan.md`).
//!
//! Fixed files on Hugging Face: Google's own two and one trained for
//! Setaright (offered once it is hosted), each pinned to a commit, a size and a sha256 built into the program. The
//! download starts at `huggingface.co`, follows only its redirect to its
//! own download servers, goes over TLS with the certificate checked, writes
//! to `<file>.part`, continues an interrupted download where it stopped, and
//! renames the file into place only when size and sha256 match. Nothing
//! about the person is sent; the servers see this computer's address and
//! the program's name.

use crate::tls;
use std::fs::{File, OpenOptions};
use std::io::{Read, Write};
use std::net::TcpStream;
use std::path::{Path, PathBuf};
use std::time::Duration;
use url::Url;

/// One model file the app may download.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct ModelFile {
    pub key: &'static str,
    pub name: &'static str,
    pub repo: &'static str,
    pub commit: &'static str,
    pub file: &'static str,
    pub size: u64,
    pub sha256: &'static str,
}

/// The Gemma 4 files (Apache-2.0), the default first: the small model
/// trained for Setaright (owner, 15 Dec 2026), then Google's own two.
///
/// The trained file has no public address yet (the maintainer chooses the host
/// later). Until `repo` and `commit` are filled in it is not offered, and
/// Google's small model is the default. Where it is made and measured:
/// `docs/model-choice.md`, run 1.
pub const MODELS: [ModelFile; 3] = [
    ModelFile {
        key: "e2b-setaright",
        name: "Setaright E2B (Gemma 4)",
        repo: "",
        commit: "",
        file: "setaright-gemma-4-E2B-q4_0.gguf",
        size: 3_360_155_168,
        sha256: "3b780bcc337170b0954d8e69638a83490f201ca93c62c96d39edc4ccc54f86c1",
    },
    ModelFile {
        key: "e2b",
        name: "Gemma 4 E2B",
        repo: "google/gemma-4-E2B-it-qat-q4_0-gguf",
        commit: "675cff42a74c774d6cb76f76d8eacb49b48c9b93",
        file: "gemma-4-E2B_q4_0-it.gguf",
        size: 3_349_516_256,
        sha256: "fa401b55b07ee70a54c6dae3903c783a6e65064312529ea57175cb5f8dec6634",
    },
    ModelFile {
        key: "e4b",
        name: "Gemma 4 E4B",
        repo: "google/gemma-4-E4B-it-qat-q4_0-gguf",
        commit: "4b4a2c1d584be7264f87aac328a1bc739ce81b6c",
        file: "gemma-4-E4B_q4_0-it.gguf",
        size: 5_154_941_280,
        sha256: "676c35070db6dbe52f93e9c864ee0fba4eddea94b9c875d9cb10daff453fbaee",
    },
];

/// What is said about the model wherever it is offered.
pub const LICENCE: &str = "Gemma 4 by Google DeepMind, Apache License 2.0 (https://www.apache.org/licenses/LICENSE-2.0)";

pub fn model(key: &str) -> Option<&'static ModelFile> {
    MODELS.iter().find(|m| m.key == key)
}

/// The models that can be downloaded, the default first.
pub fn offered() -> impl Iterator<Item = &'static ModelFile> {
    MODELS.iter().filter(|m| m.hosted())
}

impl ModelFile {
    /// Whether the file has a public address to download it from.
    pub fn hosted(&self) -> bool {
        !self.repo.is_empty() && !self.commit.is_empty()
    }

    /// Where the download starts: the file at its fixed commit.
    pub fn url(&self) -> String {
        format!("https://huggingface.co/{}/resolve/{}/{}", self.repo, self.commit, self.file)
    }
}

/// Hosts the download may use: Hugging Face and its download servers;
/// this machine for the tests.
fn allowed_host(host: &str) -> bool {
    host == "huggingface.co" || host.ends_with(".huggingface.co") || host.ends_with(".hf.co") || tls::is_loopback_host(host)
}

/// An answer's status and headers, with the body still to be read.
struct Answer {
    status: u16,
    headers: Vec<(String, String)>,
    body: Box<dyn Read>,
}

impl Answer {
    fn header(&self, name: &str) -> Option<&str> {
        self.headers.iter().find(|(k, _)| k == name).map(|(_, v)| v.as_str())
    }
}

/// One GET, from byte `from` on. Reads the head; the body stays a stream.
fn get(url: &Url, from: u64, local_test_ca: Option<&Path>) -> Result<Answer, String> {
    let host = url.host_str().unwrap_or_default().to_string();
    if !allowed_host(&host) {
        return Err(format!("the download may not go to {host}"));
    }
    match url.scheme() {
        "https" => {}
        "http" if tls::is_loopback_host(&host) => {}
        _ => return Err(format!("{url}: only https is used")),
    }
    let port = url.port_or_known_default().unwrap_or(443);
    let path = match url.query() {
        Some(q) => format!("{}?{q}", url.path()),
        None => url.path().to_string(),
    };
    let mut request =
        format!("GET {path} HTTP/1.1\r\nHost: {host}\r\nUser-Agent: Setaright\r\nAccept-Encoding: identity\r\nConnection: close\r\n");
    if from > 0 {
        request.push_str(&format!("Range: bytes={from}-\r\n"));
    }
    request.push_str("\r\n");
    let tcp = TcpStream::connect((host.trim_matches(['[', ']']), port)).map_err(|e| format!("could not reach {host}: {e}"))?;
    tcp.set_read_timeout(Some(Duration::from_secs(60))).ok();
    tcp.set_write_timeout(Some(Duration::from_secs(30))).ok();
    let mut stream: Box<dyn Read> = if url.scheme() == "https" {
        let config = tls::client_config(&host, local_test_ca)?;
        let connection = rustls::ClientConnection::new(config, tls::server_name(&host)?).map_err(|e| e.to_string())?;
        let mut tls_stream = rustls::StreamOwned::new(connection, tcp);
        tls_stream.write_all(request.as_bytes()).map_err(|e| format!("TLS with {host} failed: {e}"))?;
        Box::new(tls_stream)
    } else {
        let mut plain = tcp;
        plain.write_all(request.as_bytes()).map_err(|e| e.to_string())?;
        Box::new(plain)
    };
    // The head, byte by byte up to the empty line (it is short).
    let mut head = Vec::new();
    let mut byte = [0u8; 1];
    while !head.ends_with(b"\r\n\r\n") {
        if head.len() > 64 * 1024 {
            return Err("the answer's head was too long".to_string());
        }
        match stream.read(&mut byte) {
            Ok(0) => return Err("the server closed the connection".to_string()),
            Ok(_) => head.push(byte[0]),
            Err(e) => return Err(format!("reading the answer failed: {e}")),
        }
    }
    let text = String::from_utf8_lossy(&head);
    let mut lines = text.lines();
    let status = lines
        .next()
        .and_then(|l| l.split_whitespace().nth(1))
        .and_then(|s| s.parse().ok())
        .ok_or_else(|| "the answer had no status".to_string())?;
    let headers = lines.filter_map(|l| l.split_once(':')).map(|(k, v)| (k.trim().to_ascii_lowercase(), v.trim().to_string())).collect();
    Ok(Answer { status, headers, body: stream })
}

/// Follows the start address's redirects (at most 3, allowed hosts only)
/// and returns the answer that carries the file.
fn open(start: &str, from: u64, local_test_ca: Option<&Path>) -> Result<Answer, String> {
    let mut url = Url::parse(start).map_err(|e| e.to_string())?;
    for _ in 0..4 {
        let answer = get(&url, from, local_test_ca)?;
        if matches!(answer.status, 301 | 302 | 303 | 307 | 308) {
            let location = answer.header("location").ok_or_else(|| "a redirect without an address".to_string())?;
            url = url.join(location).map_err(|e| e.to_string())?;
            continue;
        }
        return Ok(answer);
    }
    Err("too many redirects".to_string())
}

/// How a download ended.
#[derive(Debug, PartialEq, Eq)]
pub enum Outcome {
    /// Complete and checked: the file is in place.
    Done(PathBuf),
    /// Stopped by the person; the part already fetched is kept for later.
    Cancelled,
}

/// The sha256 of a file, as lower-case hex.
pub fn sha256_of(path: &Path) -> Result<String, String> {
    let mut file = File::open(path).map_err(|e| format!("{}: {e}", path.display()))?;
    let mut context = ring::digest::Context::new(&ring::digest::SHA256);
    let mut buffer = vec![0u8; 1 << 20];
    loop {
        let n = file.read(&mut buffer).map_err(|e| e.to_string())?;
        if n == 0 {
            break;
        }
        context.update(&buffer[..n]);
    }
    Ok(context.finish().as_ref().iter().map(|b| format!("{b:02x}")).collect())
}

/// Downloads `model` into `models_dir`. `start` is where to begin (the
/// file's Hugging Face address; a stand-in in the tests). `progress` is
/// told the bytes so far and the total, and returns false to stop.
pub fn download(
    model: &ModelFile,
    models_dir: &Path,
    start: &str,
    local_test_ca: Option<&Path>,
    progress: &mut dyn FnMut(u64, u64) -> bool,
) -> Result<Outcome, String> {
    std::fs::create_dir_all(models_dir).map_err(|e| format!("{}: {e}", models_dir.display()))?;
    let target = models_dir.join(model.file);
    let part = models_dir.join(format!("{}.part", model.file));
    if target.is_file() && std::fs::metadata(&target).map(|m| m.len()).unwrap_or(0) == model.size {
        return Ok(Outcome::Done(target));
    }
    let mut have = std::fs::metadata(&part).map(|m| m.len()).unwrap_or(0);
    if have > model.size {
        std::fs::remove_file(&part).ok();
        have = 0;
    }
    // A broken connection is retried from where it stopped, a few times.
    let mut attempts = 0;
    while have < model.size {
        attempts += 1;
        let mut answer = match open(start, have, local_test_ca) {
            Ok(a) => a,
            Err(e) if attempts < 4 => {
                let _ = e;
                continue;
            }
            Err(e) => return Err(e),
        };
        let mut file = match answer.status {
            206 if have > 0 => {
                let range = answer.header("content-range").unwrap_or("");
                if !range.starts_with(&format!("bytes {have}-")) {
                    return Err(format!("the server sent another part than asked for ({range})"));
                }
                OpenOptions::new().append(true).open(&part).map_err(|e| e.to_string())?
            }
            200 => {
                // The whole file again (the server ignored the range).
                have = 0;
                File::create(&part).map_err(|e| format!("{}: {e}", part.display()))?
            }
            status => return Err(format!("the download server answered HTTP {status}")),
        };
        let mut buffer = vec![0u8; 1 << 20];
        loop {
            if !progress(have, model.size) {
                return Ok(Outcome::Cancelled);
            }
            match answer.body.read(&mut buffer) {
                Ok(0) => break,
                Ok(n) => {
                    let n = n.min((model.size - have) as usize);
                    file.write_all(&buffer[..n]).map_err(|e| format!("writing {} failed: {e}", part.display()))?;
                    have += n as u64;
                    if have >= model.size {
                        break;
                    }
                }
                // Cut off: keep what came and ask again from there.
                Err(_) => break,
            }
        }
        file.flush().map_err(|e| e.to_string())?;
        if have < model.size && attempts >= 4 {
            return Err(format!("the download stopped at {have} of {} bytes; it continues there next time", model.size));
        }
    }
    progress(have, model.size);
    let sum = sha256_of(&part)?;
    if sum != model.sha256 {
        std::fs::remove_file(&part).ok();
        return Err(format!("the downloaded file does not match its fixed checksum (sha256 {sum}); it was deleted"));
    }
    std::fs::rename(&part, &target).map_err(|e| e.to_string())?;
    Ok(Outcome::Done(target))
}

#[cfg(test)]
mod tests {
    use super::*;
    use std::net::TcpListener;
    use std::sync::{Arc, Mutex};

    /// A stand-in for Hugging Face and its download server: `/resolve`
    /// redirects to `/cdn`, which serves `data` with byte ranges. The first
    /// `cut` answers stop after half the bytes they promise.
    fn stand_in(data: Vec<u8>, cut: usize) -> (String, Arc<Mutex<Vec<String>>>) {
        let listener = TcpListener::bind(("127.0.0.1", 0)).unwrap();
        let port = listener.local_addr().unwrap().port();
        let log = Arc::new(Mutex::new(Vec::new()));
        let thread_log = Arc::clone(&log);
        std::thread::spawn(move || {
            let mut cuts = cut;
            for mut tcp in listener.incoming().flatten() {
                let mut head = Vec::new();
                let mut byte = [0u8; 1];
                while !head.ends_with(b"\r\n\r\n") && tcp.read(&mut byte).map(|n| n > 0).unwrap_or(false) {
                    head.push(byte[0]);
                }
                let text = String::from_utf8_lossy(&head).to_string();
                let path = text.split_whitespace().nth(1).unwrap_or("").to_string();
                let from: usize = text
                    .lines()
                    .find_map(|l| l.strip_prefix("Range: bytes="))
                    .and_then(|r| r.trim_end_matches('-').parse().ok())
                    .unwrap_or(0);
                thread_log.lock().unwrap().push(format!("{path} from {from}"));
                if path == "/resolve" {
                    let _ = write!(tcp, "HTTP/1.1 302 Found\r\nLocation: http://127.0.0.1:{port}/cdn\r\nContent-Length: 0\r\n\r\n");
                    continue;
                }
                let rest = &data[from..];
                let status = if from > 0 {
                    format!("206 Partial Content\r\nContent-Range: bytes {from}-{}/{}", data.len() - 1, data.len())
                } else {
                    "200 OK".to_string()
                };
                let _ = write!(tcp, "HTTP/1.1 {status}\r\nContent-Length: {}\r\nAccept-Ranges: bytes\r\n\r\n", rest.len());
                let send = if cuts > 0 {
                    cuts -= 1;
                    &rest[..rest.len() / 2]
                } else {
                    rest
                };
                let _ = tcp.write_all(send);
            }
        });
        (format!("http://127.0.0.1:{port}/resolve"), log)
    }

    fn fake_model(data: &[u8], dir: &Path) -> ModelFile {
        let probe = dir.join("probe");
        std::fs::write(&probe, data).unwrap();
        let sum = sha256_of(&probe).unwrap();
        std::fs::remove_file(&probe).unwrap();
        ModelFile {
            key: "test",
            name: "test model",
            repo: "test/repo",
            commit: "0",
            file: "test.gguf",
            size: data.len() as u64,
            sha256: Box::leak(sum.into_boxed_str()),
        }
    }

    fn folder(name: &str) -> PathBuf {
        let dir = std::env::temp_dir().join(format!("setaright-model-{name}-{}", std::process::id()));
        let _ = std::fs::remove_dir_all(&dir);
        std::fs::create_dir_all(&dir).unwrap();
        dir
    }

    #[test]
    fn a_cut_download_continues_where_it_stopped_and_is_checked() {
        let dir = folder("resume");
        let data: Vec<u8> = (0..3_000_000u32).map(|i| (i % 251) as u8).collect();
        let model = fake_model(&data, &dir);
        let (start, log) = stand_in(data.clone(), 1);
        let mut seen = Vec::new();
        let outcome = download(&model, &dir.join("models"), &start, None, &mut |done, total| {
            seen.push((done, total));
            true
        })
        .unwrap();
        assert_eq!(outcome, Outcome::Done(dir.join("models/test.gguf")));
        assert_eq!(std::fs::read(dir.join("models/test.gguf")).unwrap(), data);
        assert!(!dir.join("models/test.gguf.part").exists());
        let log = log.lock().unwrap().clone();
        // Redirected, cut halfway, asked again from there.
        assert_eq!(log[0], "/resolve from 0");
        assert_eq!(log[1], "/cdn from 0");
        assert!(log.iter().any(|l| l.starts_with("/cdn from 1500000")), "{log:?}");
        assert_eq!(seen.last(), Some(&(3_000_000, 3_000_000)));
        let _ = std::fs::remove_dir_all(dir);
    }

    #[test]
    fn a_wrong_file_is_deleted_and_a_stop_keeps_the_part() {
        let dir = folder("wrong");
        let data = vec![7u8; 2_500_000];
        let mut model = fake_model(&data, &dir);
        model.sha256 = "0000000000000000000000000000000000000000000000000000000000000000";
        let (start, _) = stand_in(data.clone(), 0);
        let error = download(&model, &dir.join("models"), &start, None, &mut |_, _| true).unwrap_err();
        assert!(error.contains("does not match its fixed checksum"), "{error}");
        assert!(!dir.join("models/test.gguf").exists() && !dir.join("models/test.gguf.part").exists());
        // Stopped by the person after the first part: kept, and continued later.
        let model = fake_model(&data, &dir);
        let mut calls = 0;
        let stopped = download(&model, &dir.join("models"), &start, None, &mut |_, _| {
            calls += 1;
            calls < 3
        })
        .unwrap();
        assert_eq!(stopped, Outcome::Cancelled);
        let kept = std::fs::metadata(dir.join("models/test.gguf.part")).unwrap().len();
        assert!(kept > 0 && kept < data.len() as u64);
        assert!(matches!(download(&model, &dir.join("models"), &start, None, &mut |_, _| true).unwrap(), Outcome::Done(_)));
        let _ = std::fs::remove_dir_all(dir);
    }

    #[test]
    fn only_hugging_face_and_this_machine() {
        assert!(allowed_host("huggingface.co") && allowed_host("us.aws.cdn.hf.co") && allowed_host("cdn-lfs.huggingface.co"));
        assert!(!allowed_host("evil.example") && !allowed_host("hf.co.evil.example"));
        assert!(get(&Url::parse("https://evil.example/x").unwrap(), 0, None).err().unwrap().contains("may not go to"));
        assert!(model("e2b").unwrap().url().starts_with("https://huggingface.co/google/gemma-4-E2B-it-qat-q4_0-gguf/resolve/675cff42"));
        assert_eq!(model("e4b").unwrap().size, 5_154_941_280);
    }

    #[test]
    fn the_trained_model_is_the_default_as_soon_as_it_is_hosted() {
        let trained = model("e2b-setaright").unwrap();
        assert_eq!(MODELS[0], *trained);
        let first = offered().next().unwrap();
        assert_eq!(first.key, if trained.hosted() { "e2b-setaright" } else { "e2b" });
        assert!(offered().all(|m| m.hosted() && m.sha256.len() == 64 && m.commit.len() == 40));
    }
}
