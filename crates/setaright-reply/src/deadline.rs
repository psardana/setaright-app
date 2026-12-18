// SPDX-License-Identifier: GPL-3.0-or-later
//! The response deadline under Art. 12(3) GDPR, as date arithmetic.
//!
//! Nothing here reads an e-mail or asks a model. The inputs are dates and
//! statuses that a person has confirmed; the output is a date, a flag and the
//! names of the rules that were applied, so the screen can show the rule next
//! to the date. The function states what the calendar says. It does not say
//! whether a company broke the law.
//!
//! Rules applied (sources: Art. 12(3) GDPR; EDPB Guidelines 01/2022 on the
//! right of access, paras 57 and 159-164; Regulation (EEC, Euratom) 1182/71
//! Art. 3(4)):
//!
//! 1. The period is one month from the day the request reached the company.
//!    A request received on 5 March is due on 5 April. If the next month has
//!    no such day, the last day of that month counts (31 January -> 28 or
//!    29 February).
//! 2. If the last day is a Saturday, a Sunday or a public holiday, the period
//!    ends on the next working day.
//! 3. An extension notice that arrives within the first month moves the due
//!    date to three months from the start of the period (one month plus two
//!    further months). A notice that arrives later moves nothing.
//! 4. An acknowledgement or an automatic reply moves nothing.
//! 5. A reply that answers, refuses or confirms deletion closes the request;
//!    a closed request is never overdue.
//! 6. ID request: see [`IdClockRule`]. The effect on the period is unsettled.

use crate::labels::Status;
use chrono::{Datelike, Days, Months, NaiveDate, Weekday};
use serde::{Deserialize, Serialize};

/// What an ID request does to the period.
///
/// UNSETTLED POINT (feasibility study, section 3.1, marked "needs a lawyer"):
/// the EDPB speaks of a "suspension" until the requested information arrives
/// (Guidelines 01/2022, para 159), the Bavarian authority says the period
/// only begins once the information is supplied (BayLDA Infoblatt Art. 15,
/// December 2024). This code takes the reading that is kinder to the company
/// and therefore never shows "overdue" too early: after an ID request the
/// request is not overdue while the person has not supplied the proof, and
/// once they have, a full new month runs from that day. The due date never
/// moves earlier than it was before the ID request.
///
/// The other reading (count only the remaining days) is not implemented.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum IdClockRule {
    /// A full new month from the day the proof was supplied.
    NewMonthAfterProof,
}

/// Which law sets the period. Only the period differs; everything else
/// (holidays, ID requests, closing replies) is applied the same way.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum Period {
    /// One month, extendable to three (Art. 12(3) GDPR).
    #[default]
    Gdpr,
    /// Three months (§ 16 Abs. 3 DSG-EKD, the data protection law of the
    /// Protestant Church in Germany), for requests written under it. Its
    /// own extension rule is not modelled.
    DsgEkd,
}

/// Which public holidays move a due date to the next working day.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum HolidayCalendar {
    /// Weekends only.
    None,
    /// The nine holidays observed in all German Länder. Holidays of a single
    /// Land (e.g. Fronleichnam, Reformationstag) are not included, and no
    /// other country's calendar exists yet. Using it for a company elsewhere
    /// can only make the due date later, never earlier.
    #[default]
    DeNationwide,
}

/// One reply, reduced to what the deadline needs.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Reply {
    /// Day the reply arrived.
    pub received: NaiveDate,
    pub status: Status,
    /// Whether a person has confirmed the status. Replies that are not
    /// confirmed never move the due date and never close the request.
    #[serde(default)]
    pub confirmed: bool,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct DeadlineInput {
    /// Day the person sent the request.
    pub sent: NaiveDate,
    /// Day the request reached the company, if known and different. For
    /// e-mail this is normally the day it was sent.
    #[serde(default)]
    pub received_by_company: Option<NaiveDate>,
    #[serde(default)]
    pub replies: Vec<Reply>,
    /// Day the person supplied the proof of identity the company asked for.
    #[serde(default)]
    pub id_proof_supplied: Option<NaiveDate>,
    /// Day the person answered the company's question back.
    #[serde(default)]
    pub clarification_answered: Option<NaiveDate>,
    /// The day to evaluate "overdue" for.
    pub today: NaiveDate,
    #[serde(default)]
    pub holidays: HolidayCalendar,
    /// The law the request was written under.
    #[serde(default)]
    pub period: Period,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum DeadlineState {
    /// The period is running and the due date has not passed.
    Running,
    /// The company asked for proof of identity and the person has not
    /// supplied it yet. No due date is shown.
    WaitingForPerson,
    /// The due date has passed without a closing reply.
    Overdue,
    /// A confirmed reply answered, refused or confirmed deletion.
    Closed,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct DeadlineResult {
    /// Last day of the period. `None` while waiting for the person's proof.
    pub due_date: Option<NaiveDate>,
    pub overdue: bool,
    pub state: DeadlineState,
    /// Day the period was counted from.
    pub period_start: NaiveDate,
    /// Fixed codes for the rules that produced the date, in order.
    pub rules_applied: Vec<String>,
    /// Fixed codes for things the person should know.
    pub notes: Vec<String>,
    pub id_clock_rule: IdClockRule,
    /// The company asked the person something (proof of identity or a
    /// question back) and the person has not answered yet.
    #[serde(default)]
    pub awaiting_answer: bool,
    /// UNSETTLED POINT (see [`IdClockRule`]): the date if a question back
    /// paused the clock, counted as a full new period from the person's
    /// answer and never earlier than `due_date`. `None` until the person
    /// has answered. `due_date` is the date if the clock kept running.
    #[serde(default)]
    pub due_date_if_paused: Option<NaiveDate>,
}

/// Adds whole months. If the target month has no such day, the last day of
/// that month is used.
fn add_months(date: NaiveDate, months: u32) -> NaiveDate {
    date.checked_add_months(Months::new(months)).expect("date within supported range")
}

/// Easter Sunday in the Gregorian calendar (anonymous Gregorian algorithm).
fn easter_sunday(year: i32) -> NaiveDate {
    let a = year % 19;
    let b = year / 100;
    let c = year % 100;
    let d = b / 4;
    let e = b % 4;
    let f = (b + 8) / 25;
    let g = (b - f + 1) / 3;
    let h = (19 * a + b - d - g + 15) % 30;
    let i = c / 4;
    let k = c % 4;
    let l = (32 + 2 * e + 2 * i - h - k) % 7;
    let m = (a + 11 * h + 22 * l) / 451;
    let month = (h + l - 7 * m + 114) / 31;
    let day = (h + l - 7 * m + 114) % 31 + 1;
    NaiveDate::from_ymd_opt(year, month as u32, day as u32).expect("valid Easter date")
}

fn is_german_nationwide_holiday(date: NaiveDate) -> bool {
    let fixed = matches!((date.month(), date.day()), (1, 1) | (5, 1) | (10, 3) | (12, 25) | (12, 26));
    if fixed {
        return true;
    }
    let easter = easter_sunday(date.year());
    // Good Friday, Easter Monday, Ascension Day, Whit Monday.
    [-2i64, 1, 39, 50].iter().any(|offset| {
        let day = if *offset < 0 {
            easter.checked_sub_days(Days::new(offset.unsigned_abs()))
        } else {
            easter.checked_add_days(Days::new(*offset as u64))
        };
        day == Some(date)
    })
}

fn is_working_day(date: NaiveDate, holidays: HolidayCalendar) -> bool {
    if matches!(date.weekday(), Weekday::Sat | Weekday::Sun) {
        return false;
    }
    match holidays {
        HolidayCalendar::None => true,
        HolidayCalendar::DeNationwide => !is_german_nationwide_holiday(date),
    }
}

/// Moves a date that falls on a weekend or holiday to the next working day.
fn roll_to_working_day(mut date: NaiveDate, holidays: HolidayCalendar) -> (NaiveDate, bool) {
    let mut moved = false;
    while !is_working_day(date, holidays) {
        date = date.succ_opt().expect("date within supported range");
        moved = true;
    }
    (date, moved)
}

/// Last day of a period of `months` months that starts on `start`.
fn period_end(start: NaiveDate, months: u32, holidays: HolidayCalendar) -> (NaiveDate, bool) {
    roll_to_working_day(add_months(start, months), holidays)
}

/// Computes the due date and whether the request is overdue on `input.today`.
pub fn compute(input: &DeadlineInput) -> DeadlineResult {
    let mut rules = Vec::new();
    let mut notes = Vec::new();
    let push = |list: &mut Vec<String>, code: &str| {
        if !list.iter().any(|c| c == code) {
            list.push(code.to_string());
        }
    };

    let mut replies: Vec<&Reply> = input.replies.iter().collect();
    replies.sort_by_key(|r| r.received);
    if replies.iter().any(|r| !r.confirmed) {
        push(&mut notes, "unconfirmed_replies_ignored");
    }
    let confirmed: Vec<&Reply> = replies.into_iter().filter(|r| r.confirmed).collect();
    let has = |status: Status| confirmed.iter().any(|r| r.status == status);

    let request_start = input.received_by_company.unwrap_or(input.sent);
    let months = match input.period {
        Period::Gdpr => 1,
        Period::DsgEkd => 3,
    };
    let (base_due, base_rolled) = period_end(request_start, months, input.holidays);

    // Rule 6: an ID request, read conservatively (see `IdClockRule`).
    let id_requested = has(Status::IdRequested);
    let mut period_start = request_start;
    let mut waiting = false;
    if id_requested {
        match input.id_proof_supplied {
            None => {
                waiting = true;
                push(&mut rules, "id_requested_period_not_running");
                push(&mut notes, "id_request_effect_on_period_is_unsettled");
            }
            Some(supplied) => {
                // A full new month from the proof, but never an earlier
                // start than the request itself.
                period_start = supplied.max(request_start);
                push(&mut rules, "id_requested_new_month_from_proof");
                push(&mut notes, "id_request_effect_on_period_is_unsettled");
            }
        }
    }

    // Rules 1 and 2.
    let (mut due, mut rolled) = period_end(period_start, months, input.holidays);
    push(&mut rules, if input.period == Period::DsgEkd { "three_months_dsg_ekd" } else { "one_month_from_receipt" });

    // Rule 3: extension notice inside the first month of the running period.
    let first_extension = confirmed.iter().find(|r| r.status == Status::ExtensionClaimed);
    if first_extension.is_some() && input.period == Period::DsgEkd {
        // The church law's own rule for more time is not modelled: the date stays.
        push(&mut notes, "extension_not_applied_dsg_ekd");
    } else if let Some(extension) = first_extension {
        if extension.received <= due {
            (due, rolled) = period_end(period_start, 3, input.holidays);
            push(&mut rules, "extension_notice_within_first_month_three_months_total");
        } else {
            push(&mut notes, "extension_notice_after_first_month_not_applied");
        }
        // Whether the notice gives reasons is not something code can tell.
        push(&mut notes, "extension_reasons_not_checked");
    }

    // Never earlier than the date that applied before an ID request.
    if id_requested && due < base_due {
        due = base_due;
        rolled = base_rolled;
    }
    if rolled {
        push(&mut rules, "moved_to_next_working_day");
    }

    let mut due_if_paused = None;
    let clarification = has(Status::ClarificationRequested);
    if clarification {
        // The study does not cover what a request for clarification does to
        // the period. `due` stays the date if the clock kept running. Once
        // the person has answered, the date if it paused is shown next to it
        // and "overdue" waits for the later of the two (never too early).
        // Until then the date stays and the person is told it is unsettled.
        push(&mut notes, "clarification_requested_effect_on_period_not_modelled");
        if let Some(answered) = input.clarification_answered {
            let (paused, _) = period_end(answered, months, input.holidays);
            due_if_paused = Some(paused.max(due));
            push(&mut notes, "clarification_date_shown_both_ways");
        } else {
            push(&mut notes, "clarification_waiting_for_your_answer");
        }
    }
    let awaiting_answer = (clarification && input.clarification_answered.is_none()) || (id_requested && input.id_proof_supplied.is_none());
    if has(Status::Acknowledged) || has(Status::AutoReply) {
        push(&mut notes, "acknowledgement_does_not_move_the_date");
    }
    if has(Status::PortalRequested) {
        // A plain fact; whether a company may insist on its portal is not
        // something code decides.
        push(&mut notes, "portal_requested_does_not_move_the_date");
    }
    if has(Status::Undeliverable) {
        // The request may never have reached the company: no period runs
        // until the person sends it again (to another address).
        waiting = true;
        push(&mut rules, "undeliverable_period_not_running");
    }

    // Rule 5.
    let closed = confirmed.iter().any(|r| matches!(r.status, Status::Answered | Status::Refused | Status::Deleted));

    let (state, due_date) = if closed {
        push(&mut rules, "closed_by_reply");
        (DeadlineState::Closed, if waiting { None } else { Some(due) })
    } else if waiting {
        (DeadlineState::WaitingForPerson, None)
    } else if input.today > due_if_paused.unwrap_or(due) {
        (DeadlineState::Overdue, Some(due))
    } else {
        (DeadlineState::Running, Some(due))
    };

    DeadlineResult {
        due_date,
        overdue: state == DeadlineState::Overdue,
        state,
        period_start,
        rules_applied: rules,
        notes,
        id_clock_rule: IdClockRule::NewMonthAfterProof,
        awaiting_answer,
        due_date_if_paused: due_if_paused,
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn d(y: i32, m: u32, day: u32) -> NaiveDate {
        NaiveDate::from_ymd_opt(y, m, day).unwrap()
    }

    fn input(sent: NaiveDate, today: NaiveDate) -> DeadlineInput {
        DeadlineInput {
            sent,
            received_by_company: None,
            replies: vec![],
            id_proof_supplied: None,
            clarification_answered: None,
            today,
            holidays: HolidayCalendar::DeNationwide,
            period: Period::Gdpr,
        }
    }

    #[test]
    fn the_church_law_of_the_ekd_gives_three_months_and_no_gdpr_extension() {
        // Sent 1 October 2026: three months -> 1 January 2027 (holiday) -> Monday 4 January.
        let mut i = input(d(2026, 10, 1), d(2026, 12, 1));
        i.period = Period::DsgEkd;
        let result = compute(&i);
        assert_eq!(result.due_date, Some(d(2027, 1, 4)));
        assert!(result.rules_applied.iter().any(|r| r == "three_months_dsg_ekd"));
        assert_eq!(result.state, DeadlineState::Running);
        i.replies = vec![reply(d(2026, 10, 20), Status::ExtensionClaimed)];
        let result = compute(&i);
        assert_eq!(result.due_date, Some(d(2027, 1, 4)), "no extension on top");
        assert!(result.notes.iter().any(|n| n == "extension_not_applied_dsg_ekd"));
    }

    fn reply(received: NaiveDate, status: Status) -> Reply {
        Reply { received, status, confirmed: true }
    }

    #[test]
    fn edpb_example_fifth_of_march_is_due_fifth_of_april() {
        // 5 April 2027 is a Monday.
        let r = compute(&input(d(2027, 3, 5), d(2027, 3, 20)));
        assert_eq!(r.due_date, Some(d(2027, 4, 5)));
        assert_eq!(r.state, DeadlineState::Running);
        assert!(!r.overdue);
    }

    #[test]
    fn short_month_uses_its_last_day_then_rolls_off_the_weekend() {
        // 31 January 2026 + 1 month = 28 February 2026, a Saturday -> Monday 2 March.
        let r = compute(&input(d(2026, 1, 31), d(2026, 2, 1)));
        assert_eq!(r.due_date, Some(d(2026, 3, 2)));
        assert!(r.rules_applied.contains(&"moved_to_next_working_day".to_string()));
        // 31 August 2026 + 1 month = 30 September 2026, a Wednesday.
        let r = compute(&input(d(2026, 8, 31), d(2026, 9, 1)));
        assert_eq!(r.due_date, Some(d(2026, 9, 30)));
    }

    #[test]
    fn holiday_moves_the_due_date() {
        // 25 November 2026 + 1 month = 25 December (holiday), 26 (holiday),
        // 27 is a Sunday -> Monday 28 December 2026.
        let mut i = input(d(2026, 11, 25), d(2026, 12, 1));
        assert_eq!(compute(&i).due_date, Some(d(2026, 12, 28)));
        // Without the holiday calendar 25 December 2026 (a Friday) stands.
        i.holidays = HolidayCalendar::None;
        assert_eq!(compute(&i).due_date, Some(d(2026, 12, 25)));
    }

    #[test]
    fn easter_dates() {
        assert_eq!(easter_sunday(2026), d(2026, 4, 5));
        assert_eq!(easter_sunday(2027), d(2027, 3, 28));
        assert!(is_german_nationwide_holiday(d(2026, 4, 3))); // Good Friday
        assert!(is_german_nationwide_holiday(d(2026, 4, 6))); // Easter Monday
        assert!(is_german_nationwide_holiday(d(2026, 5, 14))); // Ascension Day
        assert!(is_german_nationwide_holiday(d(2026, 5, 25))); // Whit Monday
        assert!(!is_german_nationwide_holiday(d(2026, 6, 4))); // Fronleichnam: not nationwide
    }

    #[test]
    fn overdue_the_day_after_the_due_date() {
        let sent = d(2026, 10, 1); // due Monday 2 November 2026 (1 Nov is a Sunday)
        assert_eq!(compute(&input(sent, d(2026, 11, 2))).state, DeadlineState::Running);
        let r = compute(&input(sent, d(2026, 11, 3)));
        assert_eq!(r.due_date, Some(d(2026, 11, 2)));
        assert!(r.overdue);
    }

    #[test]
    fn acknowledgement_and_auto_reply_move_nothing() {
        let mut i = input(d(2026, 10, 1), d(2026, 11, 3));
        i.replies = vec![reply(d(2026, 10, 1), Status::AutoReply), reply(d(2026, 10, 2), Status::Acknowledged)];
        let r = compute(&i);
        assert_eq!(r.due_date, Some(d(2026, 11, 2)));
        assert!(r.overdue);
    }

    #[test]
    fn extension_inside_the_first_month_gives_three_months() {
        let mut i = input(d(2026, 10, 1), d(2026, 11, 20));
        i.replies = vec![reply(d(2026, 10, 28), Status::ExtensionClaimed)];
        let r = compute(&i);
        // 1 October 2026 + 3 months = 1 January 2027 (holiday) -> Monday 4 January.
        assert_eq!(r.due_date, Some(d(2027, 1, 4)));
        assert!(!r.overdue);
        assert!(r.notes.contains(&"extension_reasons_not_checked".to_string()));
    }

    #[test]
    fn extension_on_the_last_day_still_counts_and_a_late_one_does_not() {
        let mut i = input(d(2026, 10, 1), d(2026, 11, 20));
        i.replies = vec![reply(d(2026, 11, 2), Status::ExtensionClaimed)];
        assert_eq!(compute(&i).due_date, Some(d(2027, 1, 4)));

        i.replies = vec![reply(d(2026, 11, 3), Status::ExtensionClaimed)];
        let r = compute(&i);
        assert_eq!(r.due_date, Some(d(2026, 11, 2)));
        assert!(r.overdue);
        assert!(r.notes.contains(&"extension_notice_after_first_month_not_applied".to_string()));
    }

    #[test]
    fn id_request_without_proof_is_never_overdue() {
        let mut i = input(d(2026, 10, 1), d(2027, 6, 1));
        i.replies = vec![reply(d(2026, 10, 5), Status::IdRequested)];
        let r = compute(&i);
        assert_eq!(r.state, DeadlineState::WaitingForPerson);
        assert_eq!(r.due_date, None);
        assert!(!r.overdue);
        assert!(r.notes.contains(&"id_request_effect_on_period_is_unsettled".to_string()));
    }

    #[test]
    fn id_proof_starts_a_full_new_month() {
        let mut i = input(d(2026, 10, 1), d(2026, 11, 10));
        i.replies = vec![reply(d(2026, 10, 5), Status::IdRequested)];
        i.id_proof_supplied = Some(d(2026, 10, 12));
        let r = compute(&i);
        assert_eq!(r.period_start, d(2026, 10, 12));
        assert_eq!(r.due_date, Some(d(2026, 11, 12)));
        assert!(!r.overdue);
        i.today = d(2026, 11, 13);
        assert!(compute(&i).overdue);
    }

    #[test]
    fn extension_after_id_proof_counts_from_the_proof() {
        let mut i = input(d(2026, 10, 1), d(2026, 12, 1));
        i.replies = vec![reply(d(2026, 10, 5), Status::IdRequested), reply(d(2026, 11, 10), Status::ExtensionClaimed)];
        i.id_proof_supplied = Some(d(2026, 10, 12));
        // 12 October 2026 + 3 months = 12 January 2027, a Tuesday.
        assert_eq!(compute(&i).due_date, Some(d(2027, 1, 12)));
    }

    #[test]
    fn unconfirmed_replies_change_nothing() {
        let mut i = input(d(2026, 10, 1), d(2026, 11, 3));
        i.replies = vec![
            Reply { received: d(2026, 10, 5), status: Status::ExtensionClaimed, confirmed: false },
            Reply { received: d(2026, 10, 6), status: Status::Answered, confirmed: false },
        ];
        let r = compute(&i);
        assert_eq!(r.due_date, Some(d(2026, 11, 2)));
        assert!(r.overdue);
        assert!(r.notes.contains(&"unconfirmed_replies_ignored".to_string()));
    }

    #[test]
    fn a_closing_reply_closes_even_when_late() {
        for status in [Status::Answered, Status::Refused, Status::Deleted] {
            let mut i = input(d(2026, 10, 1), d(2026, 12, 24));
            i.replies = vec![reply(d(2026, 12, 20), status)];
            let r = compute(&i);
            assert_eq!(r.state, DeadlineState::Closed);
            assert!(!r.overdue);
            assert_eq!(r.due_date, Some(d(2026, 11, 2)));
        }
    }

    #[test]
    fn clarification_leaves_the_date_and_is_flagged() {
        let mut i = input(d(2026, 10, 1), d(2026, 10, 20));
        i.replies = vec![reply(d(2026, 10, 5), Status::ClarificationRequested)];
        let r = compute(&i);
        assert_eq!(r.due_date, Some(d(2026, 11, 2)));
        assert!(r.notes.contains(&"clarification_requested_effect_on_period_not_modelled".to_string()));
    }

    #[test]
    fn a_confirmed_bounce_stops_the_clock_and_a_portal_pointer_does_not() {
        let mut i = input(d(2026, 9, 30), d(2026, 11, 13));
        i.replies = vec![reply(d(2026, 10, 1), Status::Undeliverable)];
        let r = compute(&i);
        assert_eq!(r.state, DeadlineState::WaitingForPerson);
        assert_eq!(r.due_date, None);
        assert!(r.rules_applied.iter().any(|c| c == "undeliverable_period_not_running"));
        let mut i = input(d(2026, 9, 30), d(2026, 10, 15));
        i.replies = vec![reply(d(2026, 10, 2), Status::PortalRequested)];
        let r = compute(&i);
        assert_eq!(r.state, DeadlineState::Running);
        assert!(r.due_date.is_some());
        assert!(r.notes.iter().any(|c| c == "portal_requested_does_not_move_the_date"));
    }

    #[test]
    fn an_unanswered_question_is_flagged_as_waiting_for_the_person() {
        let mut i = input(d(2026, 10, 1), d(2026, 10, 20));
        i.replies = vec![reply(d(2026, 10, 5), Status::ClarificationRequested)];
        let r = compute(&i);
        assert!(r.awaiting_answer);
        assert_eq!(r.due_date_if_paused, None);
        assert!(r.notes.contains(&"clarification_waiting_for_your_answer".to_string()));
    }

    #[test]
    fn an_answered_question_shows_the_date_both_ways() {
        let mut i = input(d(2026, 10, 1), d(2026, 11, 10));
        i.replies = vec![reply(d(2026, 10, 5), Status::ClarificationRequested)];
        i.clarification_answered = Some(d(2026, 10, 20));
        let r = compute(&i);
        assert!(!r.awaiting_answer);
        assert_eq!(r.due_date, Some(d(2026, 11, 2)));
        assert_eq!(r.due_date_if_paused, Some(d(2026, 11, 20)));
        // Past the running date but inside the paused one: not overdue yet.
        assert_eq!(r.state, DeadlineState::Running);
        i.today = d(2026, 11, 21);
        assert_eq!(compute(&i).state, DeadlineState::Overdue);
    }

    #[test]
    fn receipt_date_overrides_sent_date() {
        let mut i = input(d(2026, 10, 1), d(2026, 10, 20));
        i.received_by_company = Some(d(2026, 10, 5));
        assert_eq!(compute(&i).due_date, Some(d(2026, 11, 5)));
    }
}
