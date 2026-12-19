// SPDX-License-Identifier: GPL-3.0-or-later
//! TLS for the mailbox reader and the sender.
//!
//! Certificates are always checked. The trusted roots are the Mozilla root
//! certificates bundled through the `webpki-roots` crate. There is no switch
//! that turns the check off.
//!
//! One addition exists for testing on this machine: a certificate authority
//! file made by `setaright test-servers` can be trusted as well, and only for
//! connections to 127.0.0.1, localhost or ::1. For any other host that file
//! is refused, so it cannot be used to make a real provider's certificate
//! pass.

use rustls::pki_types::pem::PemObject;
use rustls::pki_types::{CertificateDer, PrivateKeyDer, PrivatePkcs8KeyDer, ServerName};
use rustls::{ClientConfig, RootCertStore, ServerConfig};
use std::net::IpAddr;
use std::path::Path;
use std::sync::Arc;

/// True for 127.0.0.1, localhost and ::1 (with or without brackets).
pub fn is_loopback_host(host: &str) -> bool {
    matches!(host.trim().trim_matches(['[', ']']).to_ascii_lowercase().as_str(), "127.0.0.1" | "localhost" | "::1")
}

/// The guard that keeps the tool on this machine unless the person lifted
/// it for the account with `--allow-remote-host`.
pub fn check_host_allowed(host: &str, remote_allowed: bool) -> Result<(), String> {
    if is_loopback_host(host) || remote_allowed {
        return Ok(());
    }
    Err(format!(
        "refusing to connect to {host}: only this machine (127.0.0.1, localhost, ::1) is allowed unless the account was added with --allow-remote-host"
    ))
}

fn provider() -> Arc<rustls::crypto::CryptoProvider> {
    Arc::new(rustls::crypto::ring::default_provider())
}

/// Client settings for `host`: bundled roots, plus the local test authority
/// if one is given and the host is this machine.
pub fn client_config(host: &str, local_test_ca: Option<&Path>) -> Result<Arc<ClientConfig>, String> {
    let mut roots = RootCertStore::empty();
    roots.extend(webpki_roots::TLS_SERVER_ROOTS.iter().cloned());
    if let Some(path) = local_test_ca {
        if !is_loopback_host(host) {
            return Err(format!("a local test certificate authority can only be used with this machine, not with {host}"));
        }
        let certificates = CertificateDer::pem_file_iter(path)
            .map_err(|e| format!("{}: {e}", path.display()))?
            .collect::<Result<Vec<_>, _>>()
            .map_err(|e| format!("{}: {e}", path.display()))?;
        if certificates.is_empty() {
            return Err(format!("{}: no certificate found", path.display()));
        }
        for certificate in certificates {
            roots.add(certificate).map_err(|e| format!("{}: {e}", path.display()))?;
        }
    }
    let config = ClientConfig::builder_with_provider(provider())
        .with_safe_default_protocol_versions()
        .map_err(|e| e.to_string())?
        .with_root_certificates(roots)
        .with_no_client_auth();
    Ok(Arc::new(config))
}

/// The name the server's certificate has to be valid for.
pub fn server_name(host: &str) -> Result<ServerName<'static>, String> {
    let bare = host.trim().trim_matches(['[', ']']);
    if let Ok(ip) = bare.parse::<IpAddr>() {
        return Ok(ServerName::IpAddress(ip.into()));
    }
    ServerName::try_from(bare.to_string()).map_err(|e| format!("{host}: {e}"))
}

/// A certificate authority and a server certificate for this machine, made
/// on the spot for the throwaway test servers. The keys live in memory only.
pub struct LocalTestIdentity {
    /// The authority's certificate as PEM; this is what a client may trust.
    pub ca_pem: String,
    pub server_config: Arc<ServerConfig>,
}

impl LocalTestIdentity {
    pub fn generate() -> Result<LocalTestIdentity, String> {
        use rcgen::{
            BasicConstraints, CertificateParams, CertifiedIssuer, DnType, ExtendedKeyUsagePurpose, IsCa, KeyPair, KeyUsagePurpose,
        };
        let text = |e: rcgen::Error| e.to_string();

        let mut ca_params = CertificateParams::new(Vec::<String>::new()).map_err(text)?;
        ca_params.is_ca = IsCa::Ca(BasicConstraints::Unconstrained);
        ca_params.distinguished_name.push(DnType::CommonName, "Setaright local test authority (not for real use)");
        ca_params.key_usages = vec![KeyUsagePurpose::KeyCertSign, KeyUsagePurpose::DigitalSignature];
        let ca = CertifiedIssuer::self_signed(ca_params, KeyPair::generate().map_err(text)?).map_err(text)?;

        let mut server_params =
            CertificateParams::new(vec!["localhost".to_string(), "127.0.0.1".to_string(), "::1".to_string()]).map_err(text)?;
        server_params.distinguished_name.push(DnType::CommonName, "Setaright local test server");
        server_params.extended_key_usages = vec![ExtendedKeyUsagePurpose::ServerAuth];
        let server_key = KeyPair::generate().map_err(text)?;
        let server_cert = server_params.signed_by(&server_key, &ca).map_err(text)?;

        let key = PrivateKeyDer::Pkcs8(PrivatePkcs8KeyDer::from(server_key.serialize_der()));
        let server_config = ServerConfig::builder_with_provider(provider())
            .with_safe_default_protocol_versions()
            .map_err(|e| e.to_string())?
            .with_no_client_auth()
            .with_single_cert(vec![server_cert.der().clone()], key)
            .map_err(|e| e.to_string())?;
        Ok(LocalTestIdentity { ca_pem: ca.pem(), server_config: Arc::new(server_config) })
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn loopback_hosts_and_the_remote_switch() {
        for host in ["127.0.0.1", "localhost", "LOCALHOST", "::1", "[::1]"] {
            assert!(is_loopback_host(host), "{host}");
            assert!(check_host_allowed(host, false).is_ok());
        }
        for host in ["imap.gmx.net", "127.0.0.1.example.com", "localhost.example.com", "192.168.1.5", "0.0.0.0"] {
            assert!(!is_loopback_host(host), "{host}");
            assert!(check_host_allowed(host, false).is_err());
            assert!(check_host_allowed(host, true).is_ok());
        }
    }

    #[test]
    fn the_local_test_authority_is_refused_for_any_other_host() {
        let identity = LocalTestIdentity::generate().unwrap();
        let path = std::env::temp_dir().join(format!("setaright-test-ca-{}.pem", std::process::id()));
        std::fs::write(&path, &identity.ca_pem).unwrap();
        assert!(client_config("127.0.0.1", Some(&path)).is_ok());
        assert!(client_config("localhost", Some(&path)).is_ok());
        let error = client_config("imap.example.com", Some(&path)).unwrap_err();
        assert!(error.contains("only be used with this machine"));
        // Without the file, any host gets the bundled roots and nothing else.
        assert!(client_config("imap.example.com", None).is_ok());
        std::fs::remove_file(&path).ok();
    }

    #[test]
    fn server_names() {
        assert!(matches!(server_name("127.0.0.1").unwrap(), ServerName::IpAddress(_)));
        assert!(matches!(server_name("[::1]").unwrap(), ServerName::IpAddress(_)));
        assert!(matches!(server_name("imap.example.com").unwrap(), ServerName::DnsName(_)));
        assert!(server_name("not a host name").is_err());
    }
}
