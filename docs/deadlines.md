# The deadline function

`setaright deadline` takes the date the request was sent, the confirmed replies and today's date, and returns the due date under Art. 12(3) GDPR, whether the request is overdue, and the names of the rules it applied, so a screen can show the rule next to the date. It reports what the calendar says. It does not say that a company broke the law.

| Rule | Source |
|---|---|
| One month from the day the request reached the company. Received 5 March, due 5 April. If the next month has no such day, its last day counts. | Art. 12(3) GDPR; EDPB Guidelines 01/2022, paras 57, 159-161 |
| If the last day is a Saturday, Sunday or public holiday, the next working day counts. | Regulation 1182/71 Art. 3(4), as applied by the EDPB |
| An extension notice that arrives inside the first month moves the date to three months from the start. A later notice moves nothing. | Art. 12(3) GDPR |
| An acknowledgement or automatic reply moves nothing. | BayLDA activity report 2022, ch. 4.3 |
| `answered`, `refused` or `deleted` closes the request; a closed request is never overdue. | design choice |

**Unsettled point, implemented conservatively.** The feasibility study (section 3.1) found two readings of what an ID request does to the period and marked the question for a lawyer: the EDPB speaks of a suspension until the proof arrives; the Bavarian authority says the period only begins once the proof is supplied. This code takes the reading that never shows "overdue" too early. After a confirmed `id_requested` reply, the request is not overdue while the person has not supplied the proof, and once they have, a full new month runs from that day. The other reading (only the remaining days) is not implemented. The result always carries the note `id_request_effect_on_period_is_unsettled`. See the comment on `IdClockRule` in `crates/setaright-reply/src/deadline.rs`.

Further limits, each reported as a note in the output:

- The study does not cover what a request for clarification (a question back) does to the period. The date stays as if the clock kept running and is flagged. Once you have answered, Setaright also shows the date if the clock had paused (a full new period from your answer, never earlier) and counts the request as overdue only after the later of the two.
- Code cannot tell whether an extension notice gives reasons.
- Holidays: only the nine holidays observed in all German Länder. No Land-specific holidays, no other country. For a company elsewhere this can only make the date later.
- The request is assumed to reach the company on the day it was sent unless `received_by_company` is given.
