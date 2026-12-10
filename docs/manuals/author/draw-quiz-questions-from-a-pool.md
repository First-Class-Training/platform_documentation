---
flow: draw-quiz-questions
audience: author
part: 1 of 2
url_paths: []
source_files:
  - submodules/Freedom-LS/claude_plugins/fls-content/skills/content-types/resources/form-files.md
  - submodules/Freedom-LS/claude_plugins/fls-content/validate/schema.py
  - submodules/Freedom-LS/freedom_ls/form_engine/schema.py
  - submodules/Freedom-LS/freedom_ls/form_engine/models.py
  - submodules/Freedom-LS/freedom_ls/form_engine/served_paper.py
  - submodules/Freedom-LS/freedom_ls/form_engine/queries.py
  - submodules/Freedom-LS/freedom_ls/content_engine/validate.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/course/content_preview.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/modal/content_preview.html
  - submodules/Freedom-LS/freedom_ls/learner_management/capabilities.py
  - submodules/Freedom-LS/freedom_ls/role_based_permissions/roles.py
  - apps/qa_helpers/demo_courses_c.py
captured: ce0c8d29
upstream_flow: draw-quiz-questions
---

# How to draw quiz questions from a pool

Write more questions than a quiz page asks, so each attempt gets its own set and a re-sit asks
different questions. Use it for a revision quiz learners sit again and again, so each sitting
tests something new.

This page follows the Meteorology Quiz in RPC Meteorology Question Bank. Its first page draws 3
of 6 weather questions, and its second draws 2 of 4 METARs, each with its two questions. In part
2, the learner Ayanda Dube sits it twice.

Part 1 of 2. Next: [How to take a quiz with a question pool](../learner/take-a-quiz-with-a-question-pool.md).

## Who this is for

Course author.

## Settings

Drawing works on quizzes only. `draw` is a setting of one quiz page, not of the whole quiz, so
each page draws on its own.

| Name | Type | Description | Required | Examples |
| --- | --- | --- | --- | --- |
| `draw` | Whole number | A quiz page setting. How many of the page's units each attempt gets, the ones the learner has had least, picked at random among equals. A unit is a question, or a group of questions with their text block. Left out, the page serves all its questions | No | `3` |
| `group` | Text | A setting of one question or text block. Items on a page with the same group name are drawn together as one unit. Use it to draw a passage or picture with its questions. Left out, each question is its own unit | No | `metar-faor` |

In the example, the Weather Basics page sets `draw` to `3`. The Reading METARs page sets `draw`
to `2`, and each METAR's text block and its two questions share a group name, such as
`metar-faor` for the O.R. Tambo report.

## What one unit is

| Name | Type | Description |
| --- | --- | --- |
| `draw` | Whole number | How many units of the page each attempt gets |
| `group` | Text | Ties a text block and its questions together into one unit |

| On the page | One unit is | Example |
| --- | --- | --- |
| A question with no group | That question | `draw` of `3` on a page of 6 questions serves 3 of them |
| Questions and a text block that share a group name | The text block and all its questions together | `draw` of `2` on a page of 4 METARs, each with 2 questions, serves 2 METARs and 4 questions |

Every unit on a drawing page must hold the same number of questions, so any draw is worth the
same marks. Every attempt is scored out of the same total.

Put the questions you want drawn from one pool on one page, and use one page for each subject you
want a fixed share of. In the example, every attempt gets 3 weather questions and 4 METAR
questions, 7 in all.

A draw of 3 from 6 gives a learner 3 new questions on their first re-sit. A pool only slightly
larger than the draw soon runs out of new questions and starts repeating them.

## How the draw works with shuffling

| Name | Type | Description |
| --- | --- | --- |
| `draw` | Whole number | How many units of the page each attempt gets |
| `shuffle_questions` | `true` or `false` | A quiz setting. Puts the questions on each page in a new order |

The draw comes first, then any shuffle. See [How to shuffle a quiz](shuffle-a-quiz.md).

- Without `shuffle_questions`, the drawn questions keep the order you wrote them in. With it,
  only the drawn questions are shuffled. The Meteorology Quiz sets it to `true`.
- `shuffle_pages` and `shuffle_options` work as they do on any quiz.
- A group drawn from the pool keeps its text block first and its questions in the order you
  wrote them.

## When the draw is made

- The draw is made when the learner starts the attempt and is kept with it. A learner who
  leaves and comes back gets the same questions.
- A re-sit gets a new draw, made from the units the learner has been given least on the pages
  they reached in earlier attempts. Units they have never had come first, and a question repeats
  only once they have had every unit on the page.
- Each attempt keeps a record of the questions it was served. See
  [About quiz attempt records](../reference/about-quiz-attempt-records.md).

## What is checked

| Name | Accepted values |
| --- | --- |
| `draw` | A whole number of 1 or more, no larger than the number of units on the page, on a page of a quiz only |
| `group` | A name of up to 100 characters. It can't be empty or start or end with a space |

A drawing page is also refused when:

- its units hold different numbers of questions. Move the odd-sized groups to a page of their
  own;
- it has a text block that is not in a group with questions. A text block on its own has no
  question to travel with.

## What learners see

The question count on the quiz page counts only what one attempt is served. A learner never sees
how many questions the pool holds.

![The Meteorology Quiz page reading 7 questions and 2 pages, with the Start Form button outlined.](../images/learner-take-a-quiz-with-a-question-pool-02.png){ .screenshot loading=lazy }

*As Learner: Ayanda sees 7 questions, the number in one attempt, not the size of the pool.*

Each METAR drawn comes with its own questions.

![Page 2 of 2, Reading METARs, with the O.R. Tambo METAR and its two questions outlined together.](../images/learner-take-a-quiz-with-a-question-pool-04.png){ .screenshot loading=lazy }

*As Learner: each METAR comes with its own two questions.*

A re-sit can ask questions the first attempt did not.

![Page 1 of 2 of Ayanda's second attempt, with three weather questions outlined, none of which the first attempt asked.](../images/learner-take-a-quiz-with-a-question-pool-08.png){ .screenshot loading=lazy }

*As Learner: Ayanda's re-sit asks the three weather questions the first attempt left out.*

## What educators see

Educators who can preview quizzes see every question in the pool when they preview the quiz
from the course's **Content** tab. Previewing a quiz needs the **Question bank viewer** or
**Mark moderator** role. Under each drawing page's heading, a line says what one attempt gets,
such as "Draws 3 of 6 questions per attempt" or "Draws 2 of 4 groups (4 questions) per attempt".

![Quiz preview on Page 1 of 2, Weather Basics, with the line Draws 3 of 6 questions per attempt outlined above the questions.](../images/author-draw-quiz-questions-from-a-pool-01.png){ .screenshot loading=lazy }

*As Educator: Pieter van der Merwe, a mark moderator, sees the whole pool and how many questions one attempt draws.*

## Result

The next attempt any learner starts gets the number of questions or groups you set from each
drawing page, favouring the ones that learner has had least. To stop drawing, remove the `draw` setting.

## What happens next

Learners take the quiz as usual. See
[How to take a quiz with a question pool](../learner/take-a-quiz-with-a-question-pool.md).

## Related pages

- [How to take a quiz with a question pool](../learner/take-a-quiz-with-a-question-pool.md)
- [How to shuffle a quiz](shuffle-a-quiz.md)
- [About quiz attempt records](../reference/about-quiz-attempt-records.md)
- [About loading course content](../reference/about-loading-course-content.md)
- [Course author pages](index.md)
