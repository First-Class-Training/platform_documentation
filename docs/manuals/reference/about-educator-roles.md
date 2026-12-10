---
kind: concept
audience:
  - educator
  - admin
source_files:
  - submodules/Freedom-LS/freedom_ls/role_based_permissions/roles.py
  - submodules/Freedom-LS/freedom_ls/messaging_policy/policy.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/messages.py
  - submodules/Freedom-LS/docs/product/educator-interface.md
  - submodules/Freedom-LS/freedom_ls/learner_management/capabilities.py
  - submodules/Freedom-LS/freedom_ls/learner_management/role_assignment.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/common/question_detail.py
  - submodules/Freedom-LS/docs/product/security-and-data-handling.md
  - submodules/Freedom-LS/freedom_ls/learner_management/queries.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/extra_attempts_actions.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/cohort/instance_view.py
captured: 91c22209
---

# About educator roles

Understand what each staff role lets a person see and do, so you can choose who gets which role.

## Who this is for

- **Educator**, to choose which roles to give staff, and who can give them.
- **Administrator**, to choose which staff roles learners can message, under **Offered educator
  roles**.

## How roles work

A role is given to a person for one cohort, one organisation or the whole site. It covers only
that:

- A role on a cohort covers that cohort and its learners.
- A role on an organisation covers every cohort in it, including cohorts created later.
- **Site admin** covers every organisation on the site.

A person with several roles gets everything each role allows. A role with nothing after it in
the tables below gives no access to learners.

No role lets a person create an organisation. Only a superuser can, from the organisation
switcher.

The roles below are the standard ones every site starts with. Your site can also have custom
roles of its own, and can change what a standard role allows. A custom role appears in lists
such as **Offered educator roles** but not on this page. See
[About custom roles](about-custom-roles.md).

## Roles that work with learners

Staff with one of these roles are the educators of the learners the role covers.

| Role | Covers | What the person can do |
| --- | --- | --- |
| **Cohort viewer** | One cohort | See the cohort's learners and their progress, and download the cohort report. Changes nothing. |
| **Cohort admin** | One cohort | Everything a cohort viewer can. Also add and remove learners, manage course registrations, see the cohort's history, and give the two cohort roles to others. |
| **Organisation admin** | One organisation | Manage the organisation's learners, cohorts and staff. |
| **Mark moderator** | One organisation | See every learner and cohort in the organisation, and each question's correct answer. Award or remove the mark for one question in a learner's completed quiz attempt, giving a reason. Changes nothing else. |
| **Site admin** | The whole site | Full access to every organisation. |

## Roles that do not work with learners

| Role | What the person can do |
| --- | --- |
| **Organisation staff viewer** | See who is on the organisation's staff, without their roles. Changes nothing. |
| **Organisation staff and roles viewer** | See who is on the organisation's staff and the roles they hold. Changes nothing. |
| **Question bank viewer** | See quiz questions and correct answers wherever their other roles already let them look. |

## Who can give roles

- **Site admin** and **Organisation admin** give every standard staff role except **Site admin**,
  from the **Staff** page. See [How to give a staff role](../educator/give-a-staff-role.md).
- **Cohort admin** gives **Cohort admin** and **Cohort viewer** on their own cohorts only, from
  each cohort's **Settings** tab.
- No other role gives roles.

## Who can see quiz questions

Only **Question bank viewer** and **Mark moderator** show quiz questions and correct answers, not
**Organisation admin** or **Site admin**. See [How to view quiz questions](../educator/view-quiz-questions.md).

## Who can change marks

Only **Mark moderator** can change a mark, so an organisation admin who moderates marks needs it
too. See [How to moderate a quiz mark](../educator/moderate-a-quiz-mark.md).

## Who can give extra quiz attempts

Only **Organisation admin** and **Site admin** can give or revoke extra quiz attempts. See
[How to give a learner extra quiz attempts](../educator/give-extra-quiz-attempts.md).

## What each role means for messaging

| Role | Can message the learners it covers | Can be offered to learners as someone to message | Can read a learner's conversations with other educators |
| --- | --- | --- | --- |
| **Cohort viewer** | Yes | Yes, when ticked | No |
| **Cohort admin** | Yes | Yes, when ticked | No |
| **Organisation admin** | Yes | Yes, when ticked | Yes |
| **Mark moderator** | Yes | Yes, when ticked | No |
| **Site admin** | Yes | Yes, when ticked | Yes |
| The other roles | No | No | No |

- **Can message.** Any educator can start a conversation with a learner they can see. No
  messaging setting stops this.
- **Can be offered.** A learner starting a conversation is offered only educators whose role is
  ticked under **Offered educator roles**. Give the ticked roles to the people who should answer
  learners' questions.
- **Can read.** Reading is for oversight. The reader cannot reply in the conversation, and each
  viewing is recorded in the learner's history.

## Related pages

- [How to choose who learners can message](../admin/choose-who-learners-can-message.md)
- [About custom roles](about-custom-roles.md)
- [How to message a learner](../educator/message-a-learner.md)
- [How to reply to a learner](../educator/reply-to-a-learner.md)
- [How to read a learner's conversations](../educator/read-a-learners-conversations.md)
- [How to give a staff role](../educator/give-a-staff-role.md)
- [How to give access to quiz questions](../educator/give-access-to-quiz-questions.md)
- [How to view quiz questions](../educator/view-quiz-questions.md)
- [How to review a quiz attempt](../educator/review-a-quiz-attempt.md)
- [How to moderate a quiz mark](../educator/moderate-a-quiz-mark.md)
- [How to give a learner extra quiz attempts](../educator/give-extra-quiz-attempts.md)
- [Reference](index.md)
