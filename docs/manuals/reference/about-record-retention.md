---
kind: concept
audience:
  - educator
  - admin
source_files:
  - submodules/Freedom-LS/freedom_ls/deployment/housekeeping.py
  - submodules/Freedom-LS/freedom_ls/deployment/management/commands/fls_run_housekeeping.py
  - submodules/Freedom-LS/freedom_ls/mail/config.py
  - submodules/Freedom-LS/freedom_ls/mail/sweeps.py
  - submodules/Freedom-LS/freedom_ls/referral_tracking/config.py
  - submodules/Freedom-LS/freedom_ls/referral_tracking/sweeps.py
  - submodules/Freedom-LS/freedom_ls/learner_management/config.py
  - submodules/Freedom-LS/freedom_ls/learner_management/learner_actions.py
  - submodules/Freedom-LS/freedom_ls/learner_progress/force_delete.py
  - submodules/Freedom-LS/freedom_ls/learner_progress/force_delete_admin.py
  - submodules/Freedom-LS/freedom_ls/learner_progress/admin.py
  - submodules/Freedom-LS/freedom_ls/form_engine/admin.py
  - submodules/Freedom-LS/freedom_ls/form_engine/models.py
  - submodules/Freedom-LS/freedom_ls/audit_log/config.py
  - submodules/Freedom-LS/freedom_ls/audit_log/models.py
  - submodules/Freedom-LS/freedom_ls/audit_log/management/commands/prune_audit_log.py
  - config/settings_prod.py
captured: 400c031f
---

# About record retention

Understand how long the learning system keeps each kind of record, what removes a record, and
who can.

## Who this is for

- **Educator**: what stays on record when a learner is deactivated or their course is restarted.
- **Administrator**: what is deleted on a schedule and after how long, and how to answer an
  auditor's question about retention.

## Training records are kept

A learner's training records are kept for as long as the account exists. Nothing deletes them on a
schedule. They include:

- topic and course progress, with the date and time of each step
- every quiz and form attempt, re-sits included, with the paper served, the answers and the score
- course registrations and course runs

In the Admin Panel these records are read only, for every staff member, superusers included.

One thing changes inside an attempt. A form can send a learner down different questions depending
on their answers. When the learner finishes it, the answers to questions off their final path
are removed. The answers on their path are kept.

## What keeps records in place

| Action | What happens to the learner's records |
| --- | --- |
| Deactivating a learner | Everything stays. Only the learner's status changes, and reactivating restores their access. See [How to deactivate a learner](../educator/deactivate-a-learner.md). |
| Restarting a learner's course | The earlier run is kept for the record, readable beside the new one. See [How to read a learner's earlier course run](../educator/read-an-earlier-course-run.md). |
| A deadline ending access | Progress, attempts and the registration are kept. See [How to set a deadline policy](../admin/set-a-deadline-policy.md). |

## Erasing a person

Only a superuser can erase a person's account and the records attached to it, through force
delete in the Admin Panel. Force delete asks for a reason, and the audit log keeps the reason, who
did it and when. The ordinary delete is turned off for user accounts. See
[How to force delete a user](../admin/force-delete-a-user.md).

## Records deleted on a schedule

A few working records are deleted once they are old enough. None of them is a training record.

| Record | Kept for |
| --- | --- |
| A sent email, or one that failed for good, with its delivery history | 30 days after the last try to deliver it |
| The text of an email that failed for good | 3 days after the last try, so it can still be sent again. The record of the email stays for the 30 days above |
| A visit through a referral link | 365 days. The link's visit count is a separate number and doesn't go down |
| A marketing touch, kept to show what led someone to sign up, apply or register | 365 days. A touch that a signup, application or registration was credited to is kept |
| A finished bulk action or learner import, with its rows | 30 days after it finished |
| A learner import that was previewed and never confirmed | 24 hours |
| A sign-in session | Two weeks after sign-in. After that, the person signs in again |

The deletion runs on a regular schedule, so a record can stay a little past its time.

## Audit log entries

Audit log entries are kept until someone removes old ones on purpose. Nobody can edit or delete an
entry from the learning system, and the scheduled deletion above never touches them. See
[About audit log entries](about-audit-log-entries.md).

## Who can change these periods

As an administrator, you can't change these periods from the Admin Panel. Whoever runs the server
sets each one, except the 24 hours for an unconfirmed import. A change applies to every site on
that server. Ask them to remove old audit log entries too. They choose an age, and only entries
older than it are deleted.

## Related pages

- [How to deactivate a learner](../educator/deactivate-a-learner.md)
- [How to read a learner's earlier course run](../educator/read-an-earlier-course-run.md)
- [How to force delete a user](../admin/force-delete-a-user.md)
- [About audit log entries](about-audit-log-entries.md)
- [About quiz attempt records](about-quiz-attempt-records.md)
