// SPDX-License-Identifier: GPL-3.0-or-later
//! The Setaright reply engine.
//!
//! Reads a company's reply to a GDPR request and returns a fixed label, a
//! quote from the e-mail that backs it, and a few extracted details.
//!
//! Order of work: [`rules`] first; what they leave open goes to a local
//! model ([`model`]); every label then has to pass the [`evidence`] check.
//! [`deadline`] is separate date arithmetic and never sees a model.

pub mod deadline;
pub mod email;
pub mod evidence;
pub mod extract;
pub mod html;
pub mod labels;
pub mod model;
pub mod pipeline;
pub mod rules;
pub mod server;

pub use email::Email;
pub use labels::{Classification, DecidedBy, EvidenceSource, Fields, IdKind, Status, Suggestion};
pub use model::ModelClient;
pub use pipeline::{Outcome, classify};
