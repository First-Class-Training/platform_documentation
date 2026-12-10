---
flow: quiz-show-incorrect
audience: author
url_paths: []
source_files:
  - submodules/Freedom-LS/freedom_ls/form_engine/schema.py
  - submodules/Freedom-LS/freedom_ls/form_engine/models.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/views.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/course_form_complete.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/course/content_preview.py
  - apps/qa_helpers/demo_courses_c.py
captured: d68b6f46
upstream_flow: quiz-show-incorrect
---

# How to choose what learners see after a quiz

Choose whether a learner's results page lists the questions they got wrong, with the correct
answer to each. The example is the course **RPC Airspace Module**. Its **Airspace Quiz** sets
`quiz_show_incorrect: true`, and its **Airspace Final Quiz** sets `quiz_show_incorrect: false`.

## Who this is for

Course author.

## Settings

| Name | Type | Description | Required | Examples |
| --- | --- | --- | --- | --- |
| `quiz_show_incorrect` | `true` or `false` | With `true`, the results page lists each question the learner got wrong, with their answer and the correct answer. With `false`, it shows the score and the verdict only | Yes, on every quiz | `true` |

## What the setting shows

| Name | Type | Description |
| --- | --- | --- |
| `quiz_show_incorrect` | `true` or `false` | Whether the results page reviews the questions the learner got wrong |

With `true`, the results page shows a **Review incorrect answers** section straight after the
learner submits. For each question they got wrong, it shows:

- the question's number, as the learner saw it, and **Marked wrong**
- **Your answer**: each option the learner chose
- **Correct answer**: every correct option

**The correct answers are shown.** The learner sees which questions they got wrong and, for
each one, the right answer. One setting controls both: there is no way to list the wrong
questions without their correct answers.

The review leaves some questions out, and counts others in:

- A question the learner left blank counts as wrong. It shows **You did not answer this
  question.**
- A free-text question is never listed, because it has no options to compare.
- When an educator has moderated a mark, the list follows the moderated mark. The question
  then says the mark was changed on review.
- An attempt that failed because the learner left the quiz lists nothing, since every answer
  scores zero.

With `false`, the learner sees their score and the pass or fail verdict, and no questions.

The setting changes only what the learner sees after the attempt. The questions, the marking, the
score and the verdict are the same either way. Educators always see every answer when they review
an attempt. [How to set a quiz pass mark](set-a-quiz-pass-mark.md) explains the verdict, and
the score a quiz with no pass mark gives.

## What is checked

| Name | Accepted values |
| --- | --- |
| `quiz_show_incorrect` | `true` or `false`, on every quiz. A form that is not a quiz, such as a survey, must leave it out |

## What learners see

With `true`, the review sits under the learner's score on the results page. Odwa Gqola got
questions 2 and 5 of the Airspace Quiz wrong.

![Odwa Gqola's results page reading Quiz not passed, 67%, 4 of 6 correct, then Review incorrect answers, outlined, listing questions 2 and 5 with his answer and the correct answer.](../images/author-show-incorrect-answers-after-a-quiz-01.png){ .screenshot loading=lazy }

*As Learner: with `true`, each wrong question shows the learner's answer and the correct answer.*

With `false`, the results page ends at the score, even when questions were wrong. Riyaad
Hendricks got 3 of the 6 questions in the Airspace Final Quiz wrong, and still passed.

![Riyaad Hendricks's results page, outlined, reading Quiz passed!, a score of 50% and 3 of 6 correct, then Previous and Continue, with no list of questions.](../images/author-show-incorrect-answers-after-a-quiz-02.png){ .screenshot loading=lazy }

*As Learner: with `false`, the learner sees the score and verdict only. The Your Brand logo above the course outline is where the organisation appears.*

## What educators see

Staff who may see a course's questions, such as a mark moderator, see **Shows incorrect
answers**, **Yes** or **No**, when they preview the quiz in the course outline. See
[How to view course content](../educator/view-course-content.md).

![The Airspace Quiz preview dialog, with Shows incorrect answers set to Yes outlined among the quiz's settings.](../images/author-show-incorrect-answers-after-a-quiz-03.png){ .screenshot loading=lazy }

*As Educator: Pieter van der Merwe, a mark moderator, previews the Airspace Quiz.*

## Result

Learners either review their wrong answers, with the correct answers, straight after each attempt,
or see only their score and verdict.

## Related pages

- [How to set a quiz pass mark](set-a-quiz-pass-mark.md)
- [How to limit quiz attempts](limit-quiz-attempts.md)
- [About quiz attempt records](../reference/about-quiz-attempt-records.md)
- [About loading course content](../reference/about-loading-course-content.md)
- [Course author pages](index.md)
