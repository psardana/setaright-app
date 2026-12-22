// SPDX-License-Identifier: GPL-3.0-or-later
//! The Setaright engine, shared by the command-line program and the app.
//!
//! Everything that reads, decides, stores or sends lives here; the
//! programs on top only ask the person and show results.

pub mod companies;
pub mod extra;
mod special_texts;


pub mod dbkey;
pub mod discover;
pub mod http;
pub mod hub;
pub mod i18n;
pub mod imap_reader;
pub mod ispdb;
pub mod letters;
pub mod mailer;
pub mod matching;
pub mod model_download;
pub mod oauth;
pub mod pdf;
pub mod problems;
pub mod providers;
pub mod secret;
pub mod settings;
pub mod store;
pub mod templates;
pub mod test_servers;
pub mod tls;
pub mod update_check;

#[cfg(any(test, feature = "test-support"))]
pub mod test_support;

#[cfg(test)]
mod flow_tests;
