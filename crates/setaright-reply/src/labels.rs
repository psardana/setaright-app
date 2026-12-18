// SPDX-License-Identifier: GPL-3.0-or-later
//! The fixed vocabulary. Nothing outside these lists can come out of the engine.

use chrono::NaiveDate;
use serde::{Deserialize, Serialize};

/// What a company's reply says, as one of nine fixed labels.
///
/// A label describes the content of the e-mail. It is not a judgement on
/// whether the company acted lawfully.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash, PartialOrd, Ord, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum Status {
    /// Marked as sent by a machine (headers or wording) and says nothing else
    /// of substance: out-of-office, automated receipt, no-reply notice.
    AutoReply,
    /// Confirms that the request arrived or is being worked on. Asks for
    /// nothing, announces no extension, gives no result.
    Acknowledged,
    /// Asks for something that shows who the requester is: ID copy, customer
    /// number, date of birth, address, a confirmation link or login.
    IdRequested,
    /// Asks what the requester wants: which data, which account or service,
    /// which scope or format.
    ClarificationRequested,
    /// Says the company needs more time than the standard period.
    ExtensionClaimed,
    /// Gives the requested information (also "we hold no data about you").
    Answered,
    /// Says the company will not do what was asked.
    Refused,
    /// Says the data or account has been deleted.
    Deleted,
    /// A mail server's notice that the request could not be delivered
    /// (bounce): the company may never have received it.
    Undeliverable,
    /// Points the person to a web form, portal or other channel instead of
    /// answering the e-mail. A plain fact: what that means is not judged.
    PortalRequested,
    /// None of the above is clear, or the engine could not back its label
    /// with a quote from the e-mail.
    Unclear,
}

impl Status {
    pub const ALL: [Status; 11] = [
        Status::AutoReply,
        Status::Acknowledged,
        Status::IdRequested,
        Status::ClarificationRequested,
        Status::ExtensionClaimed,
        Status::Answered,
        Status::Refused,
        Status::Deleted,
        Status::Undeliverable,
        Status::PortalRequested,
        Status::Unclear,
    ];

    /// When one e-mail carries two statuses, the earlier entry wins. The order
    /// puts what needs the person's attention first.
    pub const PRECEDENCE: [Status; 10] = [
        Status::Undeliverable,
        Status::IdRequested,
        Status::ClarificationRequested,
        Status::ExtensionClaimed,
        Status::Refused,
        Status::PortalRequested,
        Status::Answered,
        Status::Deleted,
        Status::Acknowledged,
        Status::AutoReply,
    ];

    pub fn as_str(self) -> &'static str {
        match self {
            Status::AutoReply => "auto_reply",
            Status::Acknowledged => "acknowledged",
            Status::IdRequested => "id_requested",
            Status::ClarificationRequested => "clarification_requested",
            Status::ExtensionClaimed => "extension_claimed",
            Status::Answered => "answered",
            Status::Refused => "refused",
            Status::Deleted => "deleted",
            Status::Undeliverable => "undeliverable",
            Status::PortalRequested => "portal_requested",
            Status::Unclear => "unclear",
        }
    }

    pub fn parse(s: &str) -> Option<Status> {
        Status::ALL.into_iter().find(|v| v.as_str() == s)
    }

    /// Position in [`Status::PRECEDENCE`]; lower wins. `Unclear` is last.
    pub fn rank(self) -> usize {
        Status::PRECEDENCE.iter().position(|s| *s == self).unwrap_or(Status::PRECEDENCE.len())
    }
}

impl std::fmt::Display for Status {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        f.write_str(self.as_str())
    }
}

/// What kind of proof an `id_requested` reply asks for.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum IdKind {
    IdDocumentCopy,
    ConfirmationLinkOrLogin,
    CustomerOrContractNumber,
    DateOfBirth,
    PostalAddress,
    SignedLetter,
    Other,
}

impl IdKind {
    pub const ALL: [IdKind; 7] = [
        IdKind::IdDocumentCopy,
        IdKind::ConfirmationLinkOrLogin,
        IdKind::CustomerOrContractNumber,
        IdKind::DateOfBirth,
        IdKind::PostalAddress,
        IdKind::SignedLetter,
        IdKind::Other,
    ];

    pub fn as_str(self) -> &'static str {
        match self {
            IdKind::IdDocumentCopy => "id_document_copy",
            IdKind::ConfirmationLinkOrLogin => "confirmation_link_or_login",
            IdKind::CustomerOrContractNumber => "customer_or_contract_number",
            IdKind::DateOfBirth => "date_of_birth",
            IdKind::PostalAddress => "postal_address",
            IdKind::SignedLetter => "signed_letter",
            IdKind::Other => "other",
        }
    }

    pub fn parse(s: &str) -> Option<IdKind> {
        IdKind::ALL.into_iter().find(|v| v.as_str() == s)
    }
}

/// Where the verified evidence quote was found.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum EvidenceSource {
    Body,
    Subject,
    Header,
    /// Text the e-mail hides from a reader. Only a rule that sets the
    /// e-mail aside can quote from here; a model quote never can.
    HiddenText,
}

/// Which step made the decision.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum DecidedBy {
    Rules,
    Model,
    /// No step decided: no model was available, the model failed, or its
    /// answer was thrown out. The status is then always `unclear`.
    None,
}

/// Optional details pulled from the e-mail. Every value is checked in code
/// against the e-mail text before it lands here.
#[derive(Debug, Clone, Default, PartialEq, Eq, Serialize, Deserialize)]
pub struct Fields {
    /// The company's reference for the case, as written.
    #[serde(skip_serializing_if = "Option::is_none")]
    pub ticket_number: Option<String>,
    /// A date the company names as a deadline, for its own reply or for
    /// something the person must do. Parsed in code.
    #[serde(skip_serializing_if = "Option::is_none")]
    pub named_date: Option<NaiveDate>,
    /// The same date as written in the e-mail.
    #[serde(skip_serializing_if = "Option::is_none")]
    pub named_date_text: Option<String>,
    /// Only set when the status is `id_requested`.
    #[serde(skip_serializing_if = "Option::is_none")]
    pub id_kind: Option<IdKind>,
}

/// A closing label (`answered` or `deleted`) that the model proposed.
///
/// It is not the status. A closing label stops reminders, so the model's
/// word alone never sets one: the status stays `unclear` and the proposal
/// travels next to it for the person to open, read and accept or not.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Suggestion {
    pub status: Status,
    /// The model's quote; it stands word for word in the visible text.
    pub evidence: String,
    pub evidence_source: EvidenceSource,
    /// True if the rule patterns also find a phrase for this label in the
    /// visible text. False does not mean the suggestion is wrong.
    pub backed_by_phrase: bool,
}

/// The engine's output for one e-mail. A person confirms it before it counts.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Classification {
    pub status: Status,
    /// A passage that appears word for word in the e-mail. Empty only when
    /// the status is `unclear`.
    pub evidence: String,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub evidence_source: Option<EvidenceSource>,
    pub decided_by: DecidedBy,
    /// Name of the rule that decided, when rules decided.
    #[serde(skip_serializing_if = "Option::is_none")]
    pub rule: Option<String>,
    pub fields: Fields,
    /// Fixed warning codes: `instruction_like_text`, `hidden_text`,
    /// `delivery_report`, `body_shortened_for_model`.
    #[serde(skip_serializing_if = "Vec::is_empty", default)]
    pub flags: Vec<String>,
    /// Set when a model label was thrown out and replaced by `unclear`.
    #[serde(skip_serializing_if = "Option::is_none")]
    pub downgraded_from: Option<Status>,
    #[serde(skip_serializing_if = "Option::is_none")]
    pub downgrade_reason: Option<String>,
    /// A closing label the model proposed; see [`Suggestion`].
    #[serde(skip_serializing_if = "Option::is_none", default)]
    pub suggestion: Option<Suggestion>,
}

impl Classification {
    pub fn unclear(decided_by: DecidedBy, flags: Vec<String>) -> Self {
        Classification {
            status: Status::Unclear,
            evidence: String::new(),
            evidence_source: None,
            decided_by,
            rule: None,
            fields: Fields::default(),
            flags,
            downgraded_from: None,
            downgrade_reason: None,
            suggestion: None,
        }
    }
}
