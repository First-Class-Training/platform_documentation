---
flow: quiz-pass-mark
audience: author
url_paths: []
source_files:
  - submodules/Freedom-LS/claude_plugins/fls-content/skills/content-types/resources/form-files.md
  - submodules/Freedom-LS/claude_plugins/fls-content/validate/schema.py
  - submodules/Freedom-LS/freedom_ls/form_engine/schema.py
  - submodules/Freedom-LS/freedom_ls/form_engine/models.py
  - submodules/Freedom-LS/freedom_ls/form_engine/queries.py
  - submodules/Freedom-LS/freedom_ls/learner_progress/attempts.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/views.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/utils.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/course_form_complete.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/partials/exam_score_ring.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/course/content_preview.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/learner_course.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/quiz_attempt.py
  - submodules/Freedom-LS/freedom_ls/reports/at_risk.py
  - submodules/Freedom-LS/freedom_ls/reports/templates/reports/partials/methodology.html
  - apps/qa_helpers/demo_courses_c.py
captured: c1debeaa
upstream_flow: quiz-pass-mark
---

# How to set a quiz pass mark

Set the score a learner needs to pass a quiz, and see what learners and educators see when an
attempt passes, fails, or the quiz has no pass mark. The example is the course **RPC Human Factors
Review**. Its **Human Factors Quiz** has a pass mark of 50, and its **Human Factors Self-Check**
has none.

## Who this is for

Course author.

## Settings

| Name | Type | Description | Required | Examples |
| --- | --- | --- | --- | --- |
| `quiz_pass_percentage` | Whole number | The pass mark: the percentage of the quiz's marks a learner needs to pass. A score equal to the pass mark passes | Yes, on every quiz | `50`, `80` |

A learner's score is the marks they earned as a percentage of the quiz's total marks. With a pass
mark of `50`, a learner who gets 2 of 4 marks scores 50% and passes.

## What the pass mark decides

| Name | Type | Description |
| --- | --- | --- |
| `quiz_pass_percentage` | Whole number | The percentage a learner needs to pass |

- **Moving on.** A learner who fails cannot open the course items after the quiz. The course
  outline marks the quiz **Needs retry** until they pass.
- **Finishing the course.** A course counts as complete only when every quiz in it is passed.
- **Retakes.** A failed attempt offers the learner another try. A pass ends the quiz when it also
  has an attempt limit or a retry wait. See [How to limit quiz attempts](limit-quiz-attempts.md).
- **Changes later.** Each attempt is judged against the pass mark the quiz has now. If you change
  the pass mark, earlier attempts keep their scores, but may change from failed to passed or back.

The pass mark leaves the questions, the marking and the scores alone.

Some values have a special effect:

| Pass mark | Effect |
| --- | --- |
| `0` | Every attempt passes, whatever the score |
| `100` | Only an attempt with every mark earned passes |

## A quiz with no pass mark

Every quiz you write needs a pass mark. A quiz saved before pass marks became required can still
have none, like the Human Factors Self-Check in the example. Such a quiz gives a score and no
verdict: no pass and no fail.

- The learner sees their score, with **Quiz complete** in place of passed or not passed.
- Finishing an attempt is enough to move on, whatever the score.
- The quiz does not count towards **Quizzes passed** on the learner's course page.

## What is checked

| Name | Accepted values |
| --- | --- |
| `quiz_pass_percentage` | A whole number from 0 to 100, on every quiz |

The setting is refused on a form that is not a quiz. A quiz that fails a learner who leaves
part-way through needs a pass mark above 0. See [How to set quiz disturbance](set-quiz-disturbance.md).

## What learners see

The result page opens when the learner submits an attempt. A learner below the pass mark sees
**Quiz not passed**, with the pass mark they needed and an invitation to try again. Brandon Naicker
scored 0% on the Human Factors Quiz.

![Brandon Naicker's result page. The outlined box reads Quiz not passed, You need 50% to pass, above a score of 0% and 0 of 4 correct.](../images/author-set-a-quiz-pass-mark-01.png){ .screenshot loading=lazy }

*As Learner: a score below the pass mark shows Quiz not passed. The Your Brand logo above the course outline is where the organisation appears.*

A learner at or above the pass mark sees **Quiz passed!** and can continue. Thandeka Mkhize scored
50%, exactly the pass mark.

![Thandeka Mkhize's result page. The outlined box reads Quiz passed! Well done for completing Human Factors Quiz, above a score of 50%.](../images/author-set-a-quiz-pass-mark-02.png){ .screenshot loading=lazy }

*As Learner: a score of 50% passes a quiz whose pass mark is 50.*

A learner who sat a quiz with no pass mark sees **Quiz complete** and their score, with a line that
says there is no pass or fail.

![Thandeka's Self-Check result page. The outlined box reads Quiz complete, Human Factors Self-Check has no pass mark, so there is no pass or fail, above a score of 100%.](../images/author-set-a-quiz-pass-mark-03.png){ .screenshot loading=lazy }

*As Learner: a quiz with no pass mark shows the score and no verdict.*

## What educators see

On a learner's course page, the **Quiz results** table shows each quiz's **Pass mark** and the
learner's **Result**. A quiz with no pass mark shows **None** as its pass mark and no result.

![Naledi Dlamini's view of Thandeka's course page. The outlined Quiz results table shows the Self-Check with pass mark None and the Human Factors Quiz at 50%, Passed.](../images/author-set-a-quiz-pass-mark-04.png){ .screenshot loading=lazy }

*As Educator: Thandeka passed the Human Factors Quiz. The Self-Check has no pass mark, so it has no result.*

A learner whose latest quiz attempt failed gets the badge **Failed most recent quiz**. A quiz with
no pass mark never raises it.

![Naledi Dlamini's view of Brandon's course page, with the Failed most recent quiz badge. The outlined Quiz results table shows the Human Factors Quiz at 0%, Failed.](../images/author-set-a-quiz-pass-mark-05.png){ .screenshot loading=lazy }

*As Educator: Brandon's failed attempt shows as Failed, and his progress card carries the badge.*

[About quiz attempt records](../reference/about-quiz-attempt-records.md) says what each attempt
keeps.

## Result

Each attempt at the quiz is passed or not passed against the pass mark, and learners must pass to
move on.

## Related pages

- [How to limit quiz attempts](limit-quiz-attempts.md)
- [How to show incorrect answers after a quiz](show-incorrect-answers-after-a-quiz.md)
- [About quiz attempt records](../reference/about-quiz-attempt-records.md)
- [About loading course content](../reference/about-loading-course-content.md)
