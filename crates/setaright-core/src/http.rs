// SPDX-License-Identifier: GPL-3.0-or-later
//! A minimal HTTP/1.1 client for the few requests this program makes on
//! its own: token requests at a mail provider and the company directory
//! update. Always TLS with the certificate checked (`tls.rs`), except to
//! this machine, where the test stand-ins speak plain HTTP. Callers check
//! the this-machine-only guard before calling.

use crate::tls;
use std::io::{Read, Write};
use std::net::TcpStream;
use std::path::Path;
use std::time::Duration;
use url::Url;

#[derive(Debug)]
pub struct Response {
    pub status: u16,
    /// Header names in lower case.
    pub headers: Vec<(String, String)>,
    pub body: Vec<u8>,
}

impl Response {
    pub fn header(&self, name: &str) -> Option<&str> {
        self.headers.iter().find(|(k, _)| k == &name.to_ascii_lowercase()).map(|(_, v)| v.as_str())
    }
}

/// Sends one request and reads the whole answer (at most `max_bytes`).
/// Asks for an uncompressed answer, so no decoder is needed.
pub fn send(
    method: &str,
    url: &Url,
    headers: &[(&str, &str)],
    body: &[u8],
    local_test_ca: Option<&Path>,
    max_bytes: usize,
) -> Result<Response, String> {
    let host = url.host_str().unwrap_or_default().to_string();
    match url.scheme() {
        "https" => {}
        "http" if tls::is_loopback_host(&host) => {}
        _ => return Err(format!("{url}: only https is used")),
    }
    let port = url.port_or_known_default().unwrap_or(443);
    let path = match url.query() {
        Some(query) => format!("{}?{query}", url.path()),
        None => url.path().to_string(),
    };
    // A caller may name the program differently (the update check does);
    // otherwise the plain name.
    let agent = if headers.iter().any(|(name, _)| name.eq_ignore_ascii_case("User-Agent")) { "" } else { "User-Agent: Setaright\r\n" };
    let mut request = format!("{method} {path} HTTP/1.1\r\nHost: {host}\r\n{agent}Accept-Encoding: identity\r\nConnection: close\r\n");
    for (name, value) in headers {
        request.push_str(&format!("{name}: {value}\r\n"));
    }
    if method != "GET" || !body.is_empty() {
        request.push_str(&format!("Content-Length: {}\r\n", body.len()));
    }
    request.push_str("\r\n");
    let mut bytes = request.into_bytes();
    bytes.extend_from_slice(body);

    let tcp = TcpStream::connect((host.trim_matches(['[', ']']), port)).map_err(|e| format!("could not reach {host}: {e}"))?;
    tcp.set_read_timeout(Some(Duration::from_secs(60))).ok();
    tcp.set_write_timeout(Some(Duration::from_secs(30))).ok();
    let mut raw = Vec::new();
    if url.scheme() == "https" {
        let config = tls::client_config(&host, local_test_ca)?;
        let name = tls::server_name(&host)?;
        let connection = rustls::ClientConnection::new(config, name).map_err(|e| e.to_string())?;
        let mut stream = rustls::StreamOwned::new(connection, tcp);
        stream.write_all(&bytes).map_err(|e| format!("TLS with {host} failed: {e}"))?;
        read_all(&mut stream, &mut raw, max_bytes)?;
    } else {
        let mut stream = tcp;
        stream.write_all(&bytes).map_err(|e| e.to_string())?;
        read_all(&mut stream, &mut raw, max_bytes)?;
    }
    parse_response(&raw)
}

fn read_all(stream: &mut impl Read, into: &mut Vec<u8>, max_bytes: usize) -> Result<(), String> {
    let mut chunk = [0u8; 16384];
    loop {
        match stream.read(&mut chunk) {
            Ok(0) => return Ok(()),
            Ok(n) => {
                into.extend_from_slice(&chunk[..n]);
                if into.len() > max_bytes + 64 * 1024 {
                    return Err("the answer was larger than expected; stopped reading".to_string());
                }
            }
            // Some servers close TLS without a close_notify.
            Err(e) if e.kind() == std::io::ErrorKind::UnexpectedEof => return Ok(()),
            Err(e) => return Err(format!("reading the answer failed: {e}")),
        }
    }
}

/// Status, headers and body of an HTTP/1.1 answer, chunked bodies decoded.
pub fn parse_response(raw: &[u8]) -> Result<Response, String> {
    let split = raw.windows(4).position(|w| w == b"\r\n\r\n").ok_or_else(|| "the answer was not HTTP".to_string())?;
    let head = String::from_utf8_lossy(&raw[..split]);
    let mut lines = head.lines();
    let status: u16 = lines
        .next()
        .and_then(|l| l.split_whitespace().nth(1))
        .and_then(|s| s.parse().ok())
        .ok_or_else(|| "the answer had no status".to_string())?;
    let headers: Vec<(String, String)> =
        lines.filter_map(|l| l.split_once(':')).map(|(k, v)| (k.trim().to_ascii_lowercase(), v.trim().to_string())).collect();
    let mut body = raw[split + 4..].to_vec();
    let chunked = headers.iter().any(|(k, v)| k == "transfer-encoding" && v.to_ascii_lowercase().contains("chunked"));
    if chunked {
        let mut decoded = Vec::new();
        let mut rest = &body[..];
        loop {
            let end = rest.windows(2).position(|w| w == b"\r\n").ok_or_else(|| "broken chunked answer".to_string())?;
            let size_text = String::from_utf8_lossy(&rest[..end]);
            let size = usize::from_str_radix(size_text.split(';').next().unwrap_or("").trim(), 16)
                .map_err(|_| "broken chunked answer".to_string())?;
            rest = &rest[end + 2..];
            if size == 0 {
                break;
            }
            if rest.len() < size {
                return Err("the answer was cut off".to_string());
            }
            decoded.extend_from_slice(&rest[..size]);
            rest = &rest[(size + 2).min(rest.len())..];
        }
        body = decoded;
    } else if let Some(length) = headers.iter().find(|(k, _)| k == "content-length").and_then(|(_, v)| v.parse::<usize>().ok()) {
        if body.len() < length {
            return Err("the answer was cut off".to_string());
        }
        body.truncate(length);
    }
    if headers.iter().any(|(k, v)| k == "content-encoding" && v != "identity") {
        return Err("the server sent a compressed answer although none was asked for".to_string());
    }
    Ok(Response { status, headers, body })
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn chunked_plain_and_cut_off_answers() {
        let plain = b"HTTP/1.1 200 OK\r\nContent-Type: application/json\r\nContent-Length: 7\r\nETag: \"x\"\r\n\r\n{\"a\":1}";
        let r = parse_response(plain).unwrap();
        assert_eq!((r.status, r.body.as_slice(), r.header("ETag")), (200, b"{\"a\":1}".as_slice(), Some("\"x\"")));
        let chunked = b"HTTP/1.1 400 Bad Request\r\nTransfer-Encoding: chunked\r\n\r\n4\r\n{\"a\"\r\n3\r\n:1}\r\n0\r\n\r\n";
        let r = parse_response(chunked).unwrap();
        assert_eq!((r.status, r.body.as_slice()), (400, b"{\"a\":1}".as_slice()));
        assert!(parse_response(b"HTTP/1.1 200 OK\r\nContent-Length: 10\r\n\r\nshort").is_err());
        assert!(parse_response(b"HTTP/1.1 200 OK\r\nContent-Encoding: gzip\r\n\r\nxx").is_err());
        assert!(parse_response(b"garbage").is_err());
    }

    #[test]
    fn plain_http_only_to_this_machine() {
        let remote = Url::parse("http://example.com/x").unwrap();
        assert!(send("GET", &remote, &[], b"", None, 10).unwrap_err().contains("only https"));
    }
}
