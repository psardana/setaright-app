// SPDX-License-Identifier: GPL-3.0-or-later
//! Starts and stops a llama.cpp server on this machine for the evaluation.

use crate::model::ModelClient;
use std::collections::hash_map::RandomState;
use std::fs::File;
use std::hash::{BuildHasher, Hasher};
use std::io;
use std::net::TcpListener;
use std::path::{Path, PathBuf};
use std::process::{Child, Command, Stdio};
use std::time::{Duration, Instant};

/// A running `llama-server` child process. It is stopped when dropped.
pub struct LlamaServer {
    child: Child,
    pub url: String,
    /// Key the server demands on every request. Without it, any web page
    /// open in a browser on this machine could send requests to the port.
    pub api_key: String,
    pub log_path: PathBuf,
}

/// A port on 127.0.0.1 that is free right now.
fn free_port() -> io::Result<u16> {
    Ok(TcpListener::bind(("127.0.0.1", 0))?.local_addr()?.port())
}

/// 256 random bits as hex, from the operating system's seed for hash maps.
fn random_key() -> String {
    (0..4).map(|_| format!("{:016x}", RandomState::new().build_hasher().finish())).collect()
}

/// Context size in tokens. Enough for the instruction, a shortened body
/// (see `model::MAX_BODY_CHARS`) and the answer.
pub const CONTEXT_TOKENS: u32 = 8192;

impl LlamaServer {
    /// Starts the server bound to 127.0.0.1 with one slot, all layers on the
    /// GPU, thinking switched off and no web interface. `--offline` stops
    /// llama.cpp from fetching anything. The server gets a random key for
    /// this run through its environment. Without `port` a free one is used.
    pub fn start(binary: &str, model: &Path, port: Option<u16>, log_path: &Path) -> io::Result<Self> {
        let port = match port {
            Some(port) => port,
            None => free_port()?,
        };
        let api_key = random_key();
        let log = File::create(log_path)?;
        let child = quiet_command(binary)
            .env("LLAMA_API_KEY", &api_key)
            .arg("--model")
            .arg(model)
            .args(["--host", "127.0.0.1"])
            .args(["--port", &port.to_string()])
            .args(["--ctx-size", &CONTEXT_TOKENS.to_string()])
            .args(["--parallel", "1"])
            .args(["--n-gpu-layers", "99"])
            .args(["--reasoning", "off"])
            .args(["--reasoning-budget", "0"])
            .arg("--jinja")
            .arg("--no-webui")
            .arg("--offline")
            .stdin(Stdio::null())
            .stdout(Stdio::from(log.try_clone()?))
            .stderr(Stdio::from(log))
            .spawn()?;
        Ok(LlamaServer { child, url: format!("http://127.0.0.1:{port}"), api_key, log_path: log_path.to_path_buf() })
    }

    /// Waits until the model is loaded. Returns false if the server exits
    /// or the time runs out.
    pub fn wait_ready(&mut self, client: &ModelClient, timeout: Duration) -> bool {
        let started = Instant::now();
        while started.elapsed() < timeout {
            if let Ok(Some(_)) = self.child.try_wait() {
                return false;
            }
            if client.is_ready() {
                return true;
            }
            std::thread::sleep(Duration::from_millis(500));
        }
        false
    }
}

impl Drop for LlamaServer {
    fn drop(&mut self) {
        let _ = self.child.kill();
        let _ = self.child.wait();
    }
}

/// A command for the llama.cpp server. On Windows the app has no console
/// (release builds), so Windows would open a console window for the server
/// next to it; CREATE_NO_WINDOW keeps the server hidden. Elsewhere a plain
/// command.
fn quiet_command(binary: &str) -> Command {
    #[allow(unused_mut)]
    let mut command = Command::new(binary);
    #[cfg(windows)]
    {
        use std::os::windows::process::CommandExt;
        const CREATE_NO_WINDOW: u32 = 0x0800_0000;
        command.creation_flags(CREATE_NO_WINDOW);
    }
    command
}

/// First line of `llama-server --version`.
pub fn version(binary: &str) -> Option<String> {
    let output = quiet_command(binary).arg("--version").output().ok()?;
    let text = format!("{}{}", String::from_utf8_lossy(&output.stdout), String::from_utf8_lossy(&output.stderr));
    text.lines()
        .map(str::trim)
        .find(|line| line.to_lowercase().contains("version"))
        .or_else(|| text.lines().map(str::trim).find(|l| !l.is_empty()))
        .map(str::to_string)
}
