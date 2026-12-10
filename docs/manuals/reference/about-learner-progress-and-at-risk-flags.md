---
kind: concept
audience:
  - educator
source_files:
  - submodules/Freedom-LS/freedom_ls/reports/gather.py
  - submodules/Freedom-LS/freedom_ls/reports/statuses.py
  - submodules/Freedom-LS/freedom_ls/reports/at_risk.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/common/report.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/partials/learner_badges.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/learner_course.py
  - submodules/Freedom-LS/freedom_ls/learner_progress/models.py
  - submodules/Freedom-LS/freedom_ls/learner_progress/admin.py
  - submodules/Freedom-LS/freedom_ls/form_engine/models.py
captured: 5f93a123
---

# About learner progress and at-risk flags

Understand how a learner's progress, status and completion dates are worked out, and what each
at-risk flag means.

## Who this is for

**Educator**, to read a learner's figures correctly and decide who needs help.

## What counts as completed

A course is made of items: its topics and its quizzes and forms.

- A topic is completed when the learner marks it complete. The first time counts: going back to
  it later keeps the first date.
- A quiz is completed when the learner's latest attempt passes. A quiz with no pass mark, or a
  form such as a survey, is completed once the learner finishes it.
- Content a course author has retired stays listed, so you can still read what the learner did,
  but it counts toward no figure.

The date beside a completed item is the day the learner completed it. Progress screens and reports
show the day only, and no date for when the learner first opened an item. The system keeps the
full date and time of each step, which an administrator can read in the Admin Panel (see
[About record retention](about-record-retention.md)).

## Progress and status

**Progress** is the items completed divided by the course's items, as a whole percentage. It never
rounds up to 100% before every item is done, and never down to 0% once one item is done.

| Status | When it shows |
| --- | --- |
| **Not started** | Progress is 0%. |
| **In progress** | Progress is from 1% to 99%. |
| **Complete** | Every item is completed. |

**Last completed** names the most recent item the learner finished. A finished quiz attempt
counts here even when it failed, so it can name a quiz that is not in the completed items.

## At-risk flags

A flag is a sign that a learner may need your help. Flags appear beside the learner's status on
the Dashboard's **Needs attention** list, the **Learners** page, the learner's **Courses** tab, the
learner's course page and the cohort report.

| Flag | Shown when |
| --- | --- |
| **No recorded activity** | The course has items, and the learner has made no progress on any of them. Beside a **Not started** status this flag gets no second badge. |
| **Failed most recent quiz** | The learner's most recently finished quiz attempt failed its pass mark. A quiz with no pass mark never raises it. |
| **No activity recently** | The learner has completed at least one item, has not finished the course, and has completed nothing in over 7 days. |
| **No attempts left** | The learner has used every attempt at a quiz with a pass mark, without passing it. The quiz's name shows beside the badge. |

Red flags need attention now. The amber **No activity recently** flag is a warning.

## Related pages

- [How to follow a learner's progress](../educator/follow-a-learners-progress.md)
- [How to open a cohort report](../educator/open-a-cohort-report.md)
- [How to give a learner extra quiz attempts](../educator/give-extra-quiz-attempts.md)
- [How to read a learner's history](../educator/read-a-learners-history.md)
