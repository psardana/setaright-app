// SPDX-License-Identifier: GPL-3.0-or-later
//! Telling the person that a newer version of Setaright exists.
//!
//! The program asks the public repository's releases on GitHub for the
//! newest release: its version (the tag, such as `v0.3.0`), its date and
//! its page. That is the whole exchange: the request carries no version, no
//! identifier and nothing about the person or their requests, only a fixed
//! program name (`USER_AGENT`). Redirects are not followed. Nothing is
//! downloaded or installed: the screens only say that a newer version
//! exists and open the release's page, and only a page of this
//! repository's releases (`release_page`).
//!
//! Only stable releases count, unless this program is itself a test version
//! (a prerelease such as `0.3.0-beta.1`): then prereleases count too.
//! Drafts never do.
//!
//! It asks only when the person clicks "Check now", or once a week if they
//! chose that in the settings. The default is on a click only.

use chrono::NaiveDate;

/// The public repository whose releases are asked: owner/name. The one
/// place it is written; every address below is made from it.
macro_rules! repository {
    () => {
        "psardana/setaright-app"
    };
}
pub const REPOSITORY: &str = repository!();

/// The newest stable release (GitHub leaves out drafts and prereleases).
pub const LATEST_URL: &str = concat!("https://api.github.com/repos/", repository!(), "/releases/latest");

/// The newest releases, prereleases included (for a test version).
pub const RELEASES_URL: &str = concat!("https://api.github.com/repos/", repository!(), "/releases?per_page=20");

/// The releases page, opened when a release named no page of its own.
pub const RELEASES_PAGE: &str = concat!("https://github.com/", repository!(), "/releases/latest");

/// The only name the request gives: no version, nothing about the computer.
pub const USER_AGENT: &str = "Setaright-update-check";

/// The version of this program.
pub const CURRENT: &str = env!("CARGO_PKG_VERSION");

/// A release with its notes is a few kilobytes, twenty of them rarely more
/// than a hundred; anything over 1 MiB is refused.
const MAX_BYTES: usize = 1024 * 1024;

/// How often the weekly check asks.
const WEEK_DAYS: i64 = 7;

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum UpdateCheck {
    /// Only when the person clicks "Check now".
    OnRequest,
    /// When the app opens, at most once in 7 days.
    Weekly,
}

impl UpdateCheck {
    pub fn as_str(self) -> &'static str {
        match self {
            UpdateCheck::OnRequest => "on-request",
            UpdateCheck::Weekly => "weekly",
        }
    }

    pub fn parse(text: &str) -> Option<UpdateCheck> {
        match text {
            "on-request" => Some(UpdateCheck::OnRequest),
            "weekly" => Some(UpdateCheck::Weekly),
            _ => None,
        }
    }

    /// Whether the app should ask on its own today. Never "on request";
    /// weekly: when it never asked, or 7 days have passed. A clock set back
    /// does not start a check.
    pub fn is_due(self, last: Option<NaiveDate>, today: NaiveDate) -> bool {
        match (self, last) {
            (UpdateCheck::OnRequest, _) => false,
            (UpdateCheck::Weekly, None) => true,
            (UpdateCheck::Weekly, Some(last)) => (today - last).num_days() >= WEEK_DAYS,
        }
    }
}

/// The newest release that counts.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct Latest {
    /// The version, without a leading `v` ("0.3.0").
    pub version: String,
    pub published: Option<NaiveDate>,
    /// The release's page, only if it is one of this repository's
    /// (`release_page`).
    pub page: Option<String>,
}

/// A version number by semver, with or without a leading `v`. Only digits,
/// letters, dots and hyphens can pass, so a tag cannot put words on the
/// screens.
fn version(text: &str) -> Option<semver::Version> {
    let text = text.trim();
    let text = text.strip_prefix('v').unwrap_or(text);
    if text.len() > 40 {
        return None;
    }
    semver::Version::parse(text).ok().filter(|v| v.build.is_empty())
}

/// Whether `current` is a test version (a prerelease).
pub fn is_prerelease(current: &str) -> bool {
    version(current).is_some_and(|v| !v.pre.is_empty())
}

/// Where to ask: the newest stable release, or for a test version the
/// list with prereleases.
pub fn url_for(current: &str) -> &'static str {
    if is_prerelease(current) { RELEASES_URL } else { LATEST_URL }
}

/// `address` if it is a page of this repository's releases on GitHub
/// (`https://github.com/<repository>/releases/…`), else nothing.
pub fn release_page(address: &str) -> Option<String> {
    let url = url::Url::parse(address).ok()?;
    let prefix = concat!("/", repository!(), "/releases/");
    let fine = url.scheme() == "https"
        && url.host_str() == Some("github.com")
        && url.port().is_none()
        && url.username().is_empty()
        && url.password().is_none()
        && url.query().is_none()
        && url.fragment().is_none()
        && url.path().starts_with(prefix)
        && url.path().len() > prefix.len()
        && !url.path().contains("/../");
    fine.then(|| url.to_string())
}

/// Reads GitHub's answer: one release (`/releases/latest`) or a list of
/// them (`/releases`). Drafts never count, prereleases only when `current`
/// is one itself. The newest by semver wins.
pub fn parse(body: &[u8], current: &str) -> Result<Latest, String> {
    let value: serde_json::Value = serde_json::from_slice(body).map_err(|e| format!("the releases answer is not JSON: {e}"))?;
    let releases = match &value {
        serde_json::Value::Array(list) => list.iter().collect::<Vec<_>>(),
        object @ serde_json::Value::Object(_) => vec![object],
        _ => return Err("the releases answer is neither a release nor a list".to_string()),
    };
    let with_prereleases = is_prerelease(current);
    releases
        .into_iter()
        .filter(|r| !r.get("draft").and_then(|d| d.as_bool()).unwrap_or(false))
        .filter(|r| with_prereleases || !r.get("prerelease").and_then(|p| p.as_bool()).unwrap_or(false))
        .filter_map(|r| {
            let found = version(r.get("tag_name")?.as_str()?)?;
            if !with_prereleases && !found.pre.is_empty() {
                return None;
            }
            let published = r
                .get("published_at")
                .and_then(|d| d.as_str())
                .and_then(|d| d.get(..10))
                .and_then(|d| NaiveDate::parse_from_str(d, "%Y-%m-%d").ok());
            let page = r.get("html_url").and_then(|u| u.as_str()).and_then(release_page);
            Some((found, published, page))
        })
        .max_by(|a, b| a.0.cmp(&b.0))
        .map(|(v, published, page)| Latest { version: v.to_string(), published, page })
        .ok_or_else(|| "no release with a plain version number".to_string())
}

/// Whether `latest` is a later version than `current` by semver ("0.10.0"
/// after "0.9.2"; "0.3.0" after "0.3.0-beta.1"). Anything that is not a
/// version is never newer.
pub fn is_newer(latest: &str, current: &str) -> bool {
    match (version(latest), version(current)) {
        (Some(a), Some(b)) => a > b,
        _ => false,
    }
}

/// Asks `url` for the newest release. `remote_allowed` is false only in
/// tests, which answer from this machine. A redirect, an error status or an
/// answer over the size limit is a failure; nothing is followed.
pub fn fetch(url: &str, current: &str, remote_allowed: bool) -> Result<Latest, String> {
    let parsed = url::Url::parse(url).map_err(|e| format!("{url}: {e}"))?;
    let host = parsed.host_str().ok_or_else(|| format!("{url} has no host"))?;
    crate::tls::check_host_allowed(host, remote_allowed)?;
    let headers = [("Accept", "application/vnd.github+json"), ("User-Agent", USER_AGENT), ("X-GitHub-Api-Version", "2022-11-28")];
    let response = crate::http::send("GET", &parsed, &headers, b"", None, MAX_BYTES)?;
    if response.status != 200 {
        return Err(format!("GitHub answered HTTP {}", response.status));
    }
    parse(&response.body, current)
}

#[cfg(test)]
mod tests {
    use super::*;

    /// A shortened answer of `/releases/latest`, as GitHub gives it.
    const SAMPLE: &str = r#"{
        "url": "https://api.github.com/repos/psardana/setaright-app/releases/1",
        "html_url": "https://github.com/psardana/setaright-app/releases/tag/v0.3.0",
        "id": 1,
        "tag_name": "v0.3.0",
        "name": "Setaright 0.3.0",
        "draft": false,
        "prerelease": false,
        "created_at": "2026-12-19T18:00:00Z",
        "published_at": "2026-12-20T09:30:00Z",
        "assets": [],
        "body": "What changed: …"
    }"#;

    #[test]
    fn versions_compare_by_semver() {
        assert!(is_newer("0.3.0", "0.2.0"));
        assert!(is_newer("v0.10.0", "0.9.2"));
        assert!(is_newer("1.0.0", "0.99.99"));
        assert!(is_newer("0.3.0", "0.3.0-beta.1"), "the release after its test version");
        assert!(is_newer("0.3.0-beta.2", "0.3.0-beta.1"));
        assert!(!is_newer("v0.2.0", "0.2.0"));
        assert!(!is_newer("0.1.9", "0.2.0"));
        assert!(!is_newer("Click here", "0.2.0"), "not a version");
        assert!(!is_newer("1.0", "0.2.0"), "not three numbers");
        assert!(!is_newer("9.0.0+build", "0.2.0"), "no build metadata");
        assert!(is_prerelease("0.3.0-rc.1") && !is_prerelease("0.3.0") && !is_prerelease(CURRENT));
        assert_eq!(url_for("0.3.0"), LATEST_URL);
        assert_eq!(url_for("0.3.0-rc.1"), RELEASES_URL);
        assert!(LATEST_URL.starts_with("https://api.github.com/repos/psardana/setaright-app/"));
        assert!(!LATEST_URL.contains(CURRENT) && !RELEASES_URL.contains(CURRENT), "no version in the address");
    }

    #[test]
    fn a_release_gives_its_version_date_and_page() {
        let latest = parse(SAMPLE.as_bytes(), "0.2.0").unwrap();
        assert_eq!(latest.version, "0.3.0");
        assert_eq!(latest.published, NaiveDate::from_ymd_opt(2026, 12, 20));
        assert_eq!(latest.page.as_deref(), Some("https://github.com/psardana/setaright-app/releases/tag/v0.3.0"));
        // A tag without the v, no date, and a page elsewhere: the page is dropped.
        let other = parse(br#"{"tag_name":"0.4.1","html_url":"https://evil.example/releases/x"}"#, "0.2.0").unwrap();
        assert_eq!((other.version.as_str(), other.published, other.page), ("0.4.1", None, None));
        assert!(parse(br#"{"tag_name":"Click here to win"}"#, "0.2.0").is_err());
        assert!(parse(br#"{"name":"no tag"}"#, "0.2.0").is_err());
        assert!(parse(b"<html>", "0.2.0").is_err());
        assert!(parse(b"\"text\"", "0.2.0").is_err());
    }

    #[test]
    fn only_this_repositorys_release_pages_are_opened() {
        let good = "https://github.com/psardana/setaright-app/releases/tag/v0.3.0";
        assert_eq!(release_page(good).as_deref(), Some(good));
        assert!(release_page(RELEASES_PAGE).is_some());
        for bad in [
            "http://github.com/psardana/setaright-app/releases/tag/v0.3.0",
            "https://github.com.evil.example/psardana/setaright-app/releases/tag/v0.3.0",
            "https://evil.example/psardana/setaright-app/releases/tag/v0.3.0",
            "https://github.com/someone/setaright-app/releases/tag/v0.3.0",
            "https://github.com/psardana/setaright-app-fork/releases/tag/v0.3.0",
            "https://github.com/psardana/setaright-app/issues/1",
            "https://github.com/psardana/setaright-app/releases/",
            "https://github.com:8443/psardana/setaright-app/releases/tag/v0.3.0",
            "https://user@github.com/psardana/setaright-app/releases/tag/v0.3.0",
            "https://github.com/psardana/setaright-app/releases/tag/v0.3.0?x=1",
            "https://github.com/psardana/setaright-app/releases/../../../evil",
            "javascript:alert(1)",
            "",
        ] {
            assert_eq!(release_page(bad), None, "{bad}");
        }
    }

    #[test]
    fn drafts_never_count_and_prereleases_only_for_a_test_version() {
        let list = br#"[
            {"tag_name":"v0.5.0","draft":true,"prerelease":false},
            {"tag_name":"v0.4.0-beta.1","draft":false,"prerelease":true},
            {"tag_name":"v0.3.0","draft":false,"prerelease":false},
            {"tag_name":"v0.3.1-rc.1","draft":false,"prerelease":false}
        ]"#;
        assert_eq!(parse(list, "0.2.0").unwrap().version, "0.3.0", "a stable version sees stable releases only");
        assert_eq!(parse(list, "0.3.0-beta.1").unwrap().version, "0.4.0-beta.1", "a test version sees test versions too");
        let flagged = br#"{"tag_name":"v0.9.0","prerelease":true}"#;
        assert!(parse(flagged, "0.2.0").is_err());
        assert!(parse(br#"{"tag_name":"v0.9.0","draft":true}"#, "0.9.0-rc.1").is_err());
    }

    #[test]
    fn weekly_asks_on_opening_then_every_seven_days_and_on_request_never() {
        let day = |d: u32| NaiveDate::from_ymd_opt(2026, 12, d).unwrap();
        assert!(!UpdateCheck::OnRequest.is_due(None, day(1)));
        assert!(UpdateCheck::Weekly.is_due(None, day(1)));
        assert!(!UpdateCheck::Weekly.is_due(Some(day(1)), day(7)));
        assert!(UpdateCheck::Weekly.is_due(Some(day(1)), day(8)));
        assert!(!UpdateCheck::Weekly.is_due(Some(day(8)), day(1)), "clock set back");
    }

    /// Answers one request on this machine with `head` and `body`; returns
    /// the address and what was asked.
    fn server(head: &'static str, body: &'static str) -> (String, std::thread::JoinHandle<String>) {
        use std::io::{Read, Write};
        let listener = std::net::TcpListener::bind("127.0.0.1:0").unwrap();
        let port = listener.local_addr().unwrap().port();
        let handle = std::thread::spawn(move || {
            let (mut socket, _) = listener.accept().unwrap();
            let mut buf = [0u8; 2048];
            let n = socket.read(&mut buf).unwrap();
            write!(socket, "{head}\r\nContent-Length: {}\r\n\r\n{body}", body.len()).unwrap();
            String::from_utf8_lossy(&buf[..n]).to_string()
        });
        (format!("http://127.0.0.1:{port}/repos/x/y/releases/latest"), handle)
    }

    #[test]
    fn asks_the_address_and_reads_the_answer() {
        let (url, asked) = server("HTTP/1.1 200 OK\r\nContent-Type: application/json", SAMPLE);
        let latest = fetch(&url, "0.2.0", false).unwrap();
        assert_eq!(latest.version, "0.3.0");
        let request = asked.join().unwrap();
        // Nothing about the person or this copy of the program goes out.
        assert!(request.starts_with("GET /repos/x/y/releases/latest HTTP/1.1\r\n"), "{request}");
        assert!(request.contains("\r\nUser-Agent: Setaright-update-check\r\n"), "{request}");
        assert_eq!(request.matches("User-Agent").count(), 1, "{request}");
        assert!(!request.contains(CURRENT), "{request}");
        assert!(!request.to_lowercase().contains("cookie"), "{request}");
        assert!(fetch(LATEST_URL, "0.2.0", false).is_err(), "GitHub is refused when remote is not allowed");
    }

    #[test]
    fn a_redirect_or_an_error_is_not_followed() {
        let (url, asked) = server("HTTP/1.1 301 Moved Permanently\r\nLocation: https://evil.example/latest", "");
        assert!(fetch(&url, "0.2.0", false).unwrap_err().contains("301"));
        asked.join().unwrap();
        let (url, asked) = server("HTTP/1.1 403 Forbidden", "{\"message\":\"rate limit\"}");
        assert!(fetch(&url, "0.2.0", false).is_err());
        asked.join().unwrap();
    }
}
