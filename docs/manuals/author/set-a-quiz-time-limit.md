---
flow: quiz-time-limit
audience: author
part: 1 of 2
url_paths: []
source_files:
  - submodules/Freedom-LS/claude_plugins/fls-content/skills/content-types/resources/form-files.md
  - submodules/Freedom-LS/claude_plugins/fls-content/validate/schema.py
  - submodules/Freedom-LS/docs/product/content-editing-workflow.md
  - submodules/Freedom-LS/docs/product/deployment.md
  - submodules/Freedom-LS/freedom_ls/form_engine/models.py
  - submodules/Freedom-LS/freedom_ls/form_engine/enums.py
  - submodules/Freedom-LS/freedom_ls/form_engine/sweeps.py
  - submodules/Freedom-LS/freedom_ls/content_engine/validate.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/course_form.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/course_form_page.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/static/learner_interface/js/alpine-components.js
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/quiz_attempt.py
  - apps/qa_helpers/demo_courses_c.py
captured: 087430a5
upstream_flow: quiz-time-limit
---

# How to set a quiz time limit

Give a quiz a time limit, so each attempt ends and is marked when the time runs out. The example
is the **Flight Planning Mock Exam** in the course **RPC Flight Planning Mock Exam**, which gives
learners 10 minutes.

Part 1 of 2. Next: [How to take a timed quiz](../learner/take-a-timed-quiz.md).

## Who this is for

Course author.

## Settings

This is a quiz setting. Surveys and other forms cannot have a time limit.

| Name | Type | Description | Required | Examples |
| --- | --- | --- | --- | --- |
| `time_limit_minutes` | Whole number | The time limit: how many minutes the learner has for one attempt, counted from when they select **Start Form**. Left out, the quiz has no time limit | No | `10`, `45` |

Say the time limit in the quiz's introduction too, so learners know it before they start. The
Flight Planning Mock Exam's introduction opens with "You have ten minutes."

## How the time limit runs

| Name | Type | Description |
| --- | --- | --- |
| `time_limit_minutes` | Whole number | Minutes the learner has for one attempt |

- The clock starts when the learner selects **Start Form**.
- On a quiz longer than 5 minutes, warnings appear with 5 minutes and 1 minute left. A time limit
  of 5 minutes or less shows the countdown only.
- At 0:00 the quiz submits itself. The answers saved so far, and those on the open page, are
  marked.
- The clock keeps running if the learner leaves, closes the tab or signs out. The learning system
  ends the attempt at the time limit whatever the learner's browser does. The learner sees
  **Time ran out** on the result page the next time they open the quiz.
- An attempt whose learner never comes back is closed by the learning system's scheduled
  housekeeping. Ask whoever runs your learning system to check that it is scheduled.

## What the time limit leaves alone

- There is no way to give one learner extra time, and the learner cannot pause the clock.
- The questions, the marking and the pass mark do not change. Unanswered questions count as
  wrong.
- Each attempt records why it ended, **Learner submitted** or **Time ran out**, and the time limit
  that applied. See [About quiz attempt records](../reference/about-quiz-attempt-records.md).
- A change to the time limit also reaches attempts already under way once it is published: a
  shorter limit can end them sooner, and removing the limit leaves them untimed.

## What is checked

| Name | Accepted values |
| --- | --- |
| `time_limit_minutes` | A whole number of 1 or more |

The setting is refused on a form that is not a quiz.

## What learners see

The quiz page shows the time limit, with a note that the clock does not stop if the learner leaves.

![The Flight Planning Mock Exam's quiz page, showing 4 questions, 2 pages, 10 minutes and the time limit note. Start Form is outlined.](../images/learner-take-a-timed-quiz-02.png){ .screenshot loading=lazy }

*As Learner: the quiz page shows the time limit before the learner starts.*

A countdown at the top of each quiz page shows the time left.

![The first page of the Flight Planning Mock Exam with two answered questions. The countdown at 9:52 is outlined.](../images/learner-take-a-timed-quiz-03.png){ .screenshot loading=lazy }

*As Learner: the countdown sits beside the number of questions answered.*

With 5 minutes left, a warning reminds the learner that their saved answers are submitted when
time runs out. A second warning follows with 1 minute left.

![The second page of the quiz under the outlined warning: 5 minutes left. When time runs out, your quiz is submitted with your saved answers.](../images/learner-take-a-timed-quiz-04.png){ .screenshot loading=lazy }

*As Learner: the 5-minute warning.*

When the clock runs out, the result page says so.

![The result page reading Quiz passed!, with the outlined line Time ran out. Your quiz was submitted with the answers you had saved. The score is 75%.](../images/learner-take-a-timed-quiz-06.png){ .screenshot loading=lazy }

*As Learner: Sipho Ndlovu's result after the time ran out.*

## What educators see

On a learner's quiz attempt, the **Summary** shows **Time ran out** under **Completion reason**,
and the time limit that applied under **Time limit**. Werner Olivier ran out of time on his first
attempt at the Flight Planning Mock Exam.

![Werner Olivier's first attempt at the Flight Planning Mock Exam, failed at 25%. Completion reason Time ran out and Time limit 10 minutes are outlined.](../images/author-set-a-quiz-time-limit-01.png){ .screenshot loading=lazy }

*As Educator: the attempt's summary says the time ran out. The Your Brand logo at the top of the sidebar is where the organisation appears.*

[How to open a quiz attempt](../educator/open-a-quiz-attempt.md) shows educators how to reach an
attempt.

## Result

The quiz page shows the time limit, and every attempt started from now on runs against the clock.

To remove the time limit, remove the setting. The quiz goes back to untimed.

## What happens next

Learners take the quiz against the clock: [How to take a timed quiz](../learner/take-a-timed-quiz.md).

## Related pages

- [How to take a timed quiz](../learner/take-a-timed-quiz.md)
- [About quiz attempt records](../reference/about-quiz-attempt-records.md)
- [About loading course content](../reference/about-loading-course-content.md)
- [How to require a quiz declaration](require-a-quiz-declaration.md)
