---
flow: quiz-attempt-limits
audience: author
part: 1 of 2
url_paths: []
source_files:
  - submodules/Freedom-LS/claude_plugins/fls-content/skills/content-types/resources/form-files.md
  - submodules/Freedom-LS/claude_plugins/fls-content/validate/schema.py
  - submodules/Freedom-LS/demo_content/functionality_demo_end_with_quiz/3. quiz/form.md
  - submodules/Freedom-LS/freedom_ls/form_engine/schema.py
  - submodules/Freedom-LS/freedom_ls/form_engine/models.py
  - submodules/Freedom-LS/freedom_ls/learner_progress/attempts.py
  - submodules/Freedom-LS/freedom_ls/learner_progress/extra_attempts.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/views.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/partials/attempt_decision.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/course/content_preview.py
  - submodules/Freedom-LS/freedom_ls/content_engine/validate.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/common/attempt_status.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/learner_course.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/quiz_attempt.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/partials/attempt_status_lines.html
  - submodules/Freedom-LS/freedom_ls/reports/at_risk.py
  - apps/qa_helpers/demo_courses_c.py
captured: 65f02ec9
upstream_flow: quiz-attempt-limits
---

# How to limit quiz attempts

Set the most attempts a learner can make at a quiz, and make them wait after a failed attempt
before they try again. The example is the **Airspace Quiz** in the course **RPC Airspace Module**.
It allows 3 attempts, needs 80% to pass, and makes a learner wait 1 minute after their first
failure and 2 minutes after each later one. Lwazi Hadebe takes it in
[How to retake a quiz](../learner/retake-a-quiz.md).

Part 1 of 2. Next: [How to retake a quiz](../learner/retake-a-quiz.md).

## Who this is for

Course author.

## Settings

Both are quiz settings. They work only on a quiz with a pass mark, because a wait follows a
failed attempt. Use either one, or both.

| Name | Type | Description | Required | Examples |
| --- | --- | --- | --- | --- |
| `max_attempts` | Whole number | The attempt limit: the most attempts a learner can submit. `0` means no limit. Left out, there is no limit | No | `3` |
| `retry_wait_minutes` | List of whole numbers | The retry waits: how many minutes a learner waits after each failed attempt before they can start another. The first number follows the first failure, the second follows the second failure, and so on. Left out, there is no wait | No | `[60]`, `[1, 2]` |

The Airspace Quiz sets `max_attempts: 3` and `retry_wait_minutes: [1, 2]`. Real courses use longer
waits; the example's are short so the pages can show a wait ending.

## How the retry waits are used

| Name | Type | Description |
| --- | --- | --- |
| `retry_wait_minutes` | List of whole numbers | Minutes to wait after each failed attempt |

When a learner has failed more times than the list has numbers, the last number repeats. With
`[1, 2]`, a learner waits 1 minute after their first failure and 2 minutes after the second.
After every later failure they wait 2 minutes again.

A list of one number, such as `[30]`, gives the same wait after every failure.

The wait starts when the failed attempt is submitted.

## How the two settings work together

| Name | Type | Description |
| --- | --- | --- |
| `max_attempts` | Whole number | The attempt limit: the most attempts a learner can submit |
| `retry_wait_minutes` | List of whole numbers | Minutes to wait after each failed attempt |

![Flowchart: after an attempt, a pass ends the quiz. A failure with attempts left leads to the retry wait, then a new attempt. A failure with none left ends at No attempts left.](../images/author-limit-quiz-attempts-after-an-attempt.drawio.svg)

*What happens after each attempt at a quiz with both settings.*

- **Only `max_attempts`.** After a failure the learner can try again at once, until they reach
  the attempt limit.
- **Only `retry_wait_minutes`.** There is no attempt limit. The learner waits after each failure
  and can keep trying.
- **Both.** The learner waits after each failure until they reach the attempt limit. When the
  last allowed attempt fails, the learner sees **No attempts left**, not a wait.
- **Neither.** The learner can sit the quiz as often as they like, with no waits, even after
  passing.

With either setting, a learner who passes can't start another attempt.

## What counts as an attempt

- An attempt counts once it is submitted. That includes an attempt a time limit ended, and one
  the quiz submitted when the learner left it. An attempt still open doesn't count.
- Counts belong to one place in one course. If the same quiz appears twice in a course, each
  place has its own count.
- Every attempt is kept as its own record. See
  [About quiz attempt records](../reference/about-quiz-attempt-records.md).

First Class checks the attempt limit, the retry wait and an earlier pass each time a learner
starts an attempt. A learner can't get round them by opening the quiz in a second tab or going to
the quiz's address directly. They are sent back to the quiz page, and no attempt starts.

## What is checked

| Name | Accepted values |
| --- | --- |
| `max_attempts` | A whole number from 0 to 32767 |
| `retry_wait_minutes` | A list of one or more whole numbers, each from 1 to 525600 (one year). For no wait, leave the setting out instead of giving an empty list |

Both settings are refused on a form that is not a quiz.

## What learners see

The quiz page shows the attempts used and left before the learner starts, such as
**Attempts: 0 of 3 used, 3 left.** Without an attempt limit there is no count.

![The Airspace Quiz page reading Attempts: 0 of 3 used, 3 left, with that line and the Start Form button outlined.](../images/learner-retake-a-quiz-02.png){ .screenshot loading=lazy }

*As Learner: the quiz page shows the attempts left before Lwazi Hadebe starts. The Your Brand logo above the course outline is where the organisation appears.*

After a failed attempt with a retry wait, the result page says when the next attempt opens, in
the learner's own time zone, with a countdown.

![Lwazi's result page reading Quiz not passed, with Attempts: 1 of 3 used, 2 left and You can try again at 9 Dec 2026, 22:14 (in 51 s) outlined.](../images/learner-retake-a-quiz-04.png){ .screenshot loading=lazy }

*As Learner: the result page says when the next attempt opens.*

The **Retry quiz** button stays greyed out until the wait ends, then turns on without a reload.

![Bottom of the result page with the greyed-out Retry quiz button outlined.](../images/learner-retake-a-quiz-05.png){ .screenshot loading=lazy }

*As Learner: Retry quiz stays off during the wait.*

Once every allowed attempt is used without a pass, a warning replaces the countdown, and there
is no button to try again.

![Lwazi's result page reading Quiz not passed, with the warning No attempts left. You have used all 3 attempts outlined.](../images/learner-retake-a-quiz-09.png){ .screenshot loading=lazy }

*As Learner: the warning shows when no attempts are left.*

With no attempts left, the quiz stays locked and the learner's course stays where it is. Staff
can open the quiz again; see
[How to give a learner extra quiz attempts](../educator/give-extra-quiz-attempts.md) and
[How to restart a learner's course](../educator/restart-a-learners-course.md).

A learner who passes sees **You passed this quiz, so it can't be retaken.**

## What educators see

Staff who may see a course's questions, such as a mark moderator, see **Attempts allowed** and
**Waits after a failed attempt** when they preview the quiz in the course outline.

![The Airspace Quiz preview dialog with Attempts allowed 3 and Waits after a failed attempt 1, 2 minutes outlined.](../images/author-limit-quiz-attempts-01.png){ .screenshot loading=lazy }

*As Educator: Pieter van der Merwe, a mark moderator, previews the Airspace Quiz.*

On a learner's course page, the **Attempts** column under **Quiz results** shows the attempts
used and left, a **No attempts left** badge when none are left, and when the next attempt opens
while a retry wait runs. Carmen Februarie has used all 3 attempts at the Airspace Quiz.

![Naledi Dlamini's view of Carmen Februarie's RPC Airspace Module page. The outlined Quiz results table shows the Airspace Quiz at 3 of 3 used, No attempts left, best 67%, pass mark 80%, Failed.](../images/author-limit-quiz-attempts-02.png){ .screenshot loading=lazy }

*As Educator: Naledi Dlamini sees that Carmen has no attempts left.*

## Result

Each learner sees their attempts used and left, and First Class refuses any attempt past the
attempt limit or before a retry wait ends. The questions, the marking and the pass mark don't
change.

To remove a limit, remove its setting. The quiz goes back to no attempt limit or no wait.

## What happens next

Learners take the quiz, and wait or run out of attempts when they fail. See
[How to retake a quiz](../learner/retake-a-quiz.md).

## Related pages

- [How to retake a quiz](../learner/retake-a-quiz.md)
- [How to give a learner extra quiz attempts](../educator/give-extra-quiz-attempts.md)
- [How to set a quiz pass mark](set-a-quiz-pass-mark.md)
- [How to set a quiz time limit](set-a-quiz-time-limit.md)
- [About quiz attempt records](../reference/about-quiz-attempt-records.md)
- [About loading course content](../reference/about-loading-course-content.md)
