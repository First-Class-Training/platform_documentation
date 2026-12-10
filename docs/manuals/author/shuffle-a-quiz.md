---
flow: shuffle-a-quiz
audience: author
part: 1 of 2
url_paths: []
source_files:
  - submodules/Freedom-LS/claude_plugins/fls-content/skills/content-types/resources/form-files.md
  - submodules/Freedom-LS/claude_plugins/fls-content/validate/schema.py
  - submodules/Freedom-LS/docs/product/content-editing-workflow.md
  - submodules/Freedom-LS/freedom_ls/form_engine/models.py
  - submodules/Freedom-LS/freedom_ls/form_engine/served_paper.py
  - submodules/Freedom-LS/freedom_ls/content_engine/validate.py
  - apps/qa_helpers/demo_courses_c.py
captured: f6e30159
upstream_flow: shuffle-a-quiz
---

# How to shuffle a quiz

Give each learner, and each re-sit, the quiz's pages, questions and answer options in a new order.
Use it for a practice exam learners sit more than once, so they learn the answers and not their
order.

This page follows the Air Law Practice Exam in RPC Air Law Practice Exam. It shuffles its pages,
questions and options, keeps **All of the above** last, and keeps a NOTAM with the two questions
about it. In part 2, the learner Ruan Swanepoel takes it.

Part 1 of 2. Next: [How to take a shuffled quiz](../learner/take-a-shuffled-quiz.md).

## Who this is for

Course author.

## Settings

Shuffling works on quizzes only. The three shuffle settings are quiz settings. Each is off
unless you set it to `true`, and each works on its own, so you can use any mix. `locked` and
`group` keep a shuffled quiz correct.

| Name | Type | Description | Required | Examples |
| --- | --- | --- | --- | --- |
| `shuffle_pages` | `true` or `false` | A quiz setting. Puts the quiz's pages in a new order. Use it when any page can come first. Left out, pages keep the order you wrote | No | `true` |
| `shuffle_questions` | `true` or `false` | A quiz setting. Puts the questions and text blocks on each page in a new order. A question never moves to another page. Left out, they keep the order you wrote | No | `true` |
| `shuffle_options` | `true` or `false` | A quiz setting. Puts the answer options of each question in a new order. Left out, options keep the order you wrote | No | `true` |
| `locked` | `true` or `false` | A setting of one answer option. Keeps that option where you wrote it while the others move. Use it for "All of the above" and "None of these". Left out, the option moves | No | `true` |
| `group` | Text | A setting of one question or text block. Items on a page with the same group name stay in the order you wrote them and move as one block. Use it to keep a passage or picture with the questions about it. Left out, the item moves on its own | No | `notam` |

The Air Law Practice Exam sets all three shuffle settings to `true`. Its option **All of the
above** sets `locked` to `true`. The NOTAM text block and its two questions each set `group` to
`notam`.

## How the order is decided

| Name | Type | Description |
| --- | --- | --- |
| `shuffle_pages` | `true` or `false` | Puts the quiz's pages in a new order |
| `shuffle_questions` | `true` or `false` | Puts the questions and text blocks on each page in a new order |
| `shuffle_options` | `true` or `false` | Puts the answer options of each question in a new order |

- The order is fixed when the learner starts the attempt. A learner who leaves and comes back
  sees the same order. A re-sit gets a new one.
- Every learner gets the same questions, and each answer is marked the same way. Only the order
  changes.
- With `shuffle_pages` on, any page can come first. Put instructions in the quiz's introduction
  text, which shows on the quiz page before the learner starts, and not on a quiz page.
- An attempt already under way keeps its order when you change these settings. The change
  reaches attempts started after it.
- Each attempt keeps a record of the order it was served. See
  [About quiz attempt records](../reference/about-quiz-attempt-records.md).
- Shuffling makes copying from a neighbour harder. It does not stop it, and it is not
  proctoring.

## Keeping options in place

| Name | Type | Description |
| --- | --- | --- |
| `locked` | `true` or `false` | Keeps one answer option where you wrote it while the others move |

A lock works only when the quiz sets `shuffle_options` to `true`. A lock keeps a position, not a
meaning. Reword options such as "Both A and B" or "the first two", because the letters and
positions change for every learner.

## Keeping a passage with its questions

| Name | Type | Description |
| --- | --- | --- |
| `group` | Text | Ties items on one page together, so they stay in order and move as one block |

Give the text block that holds the passage or picture, and each question about it, the same
group name. Write them one after another on the same page. In the example, the NOTAM's text
block says "Read this NOTAM, then answer the next two questions", which stays true because the
two questions always follow it.

Remove words that point at a position, such as "see question 3", "the diagram above" or
"option (b)". The order changes for every learner.

## What is checked

| Name | Accepted values |
| --- | --- |
| `shuffle_pages`, `shuffle_questions`, `shuffle_options` | `true` or `false`, on a quiz only |
| `locked` | `true` or `false`, on an option of a quiz that sets `shuffle_options` to `true` |
| `group` | A name of up to 100 characters, on a quiz only. It can't be empty or start or end with a space |

A group is also refused when:

- the same group name is used on two pages;
- another item sits between members of a group.

## What learners see

The quiz page shows the introduction text before the learner starts.

![The Air Law Practice Exam page, with a note that the order changes every sitting, 9 questions, 3 pages and the Start Form button outlined.](../images/learner-take-a-shuffled-quiz-02.png){ .screenshot loading=lazy }

*As Learner: the introduction tells Ruan the order changes every time.*

The learner's first page can be any page of the quiz. Options are shuffled, but a locked option
stays where you wrote it.

![Page 1 of 3, Certificates and Registration, with question 1 outlined. Its options are shuffled and All of the above, chosen, is last.](../images/learner-take-a-shuffled-quiz-03.png){ .screenshot loading=lazy }

*As Learner: Ruan's first page is Certificates and Registration, and All of the above stays last.*

Questions in a group come straight after their passage or picture.

![Page 2 of 3, Reading a NOTAM, with the NOTAM and its two questions outlined together, both answered.](../images/learner-take-a-shuffled-quiz-05.png){ .screenshot loading=lazy }

*As Learner: the NOTAM and its two questions come first on the page, as one block.*

## Result

The next attempt any learner starts serves the pages, the questions on each page and the answer
options in a new order, as your settings ask. Locked options stay where you wrote them, and
grouped items stay together.

## What happens next

Learners take the quiz as usual. See [How to take a shuffled quiz](../learner/take-a-shuffled-quiz.md).

## Related pages

- [How to take a shuffled quiz](../learner/take-a-shuffled-quiz.md)
- [How to draw quiz questions from a pool](draw-quiz-questions-from-a-pool.md)
- [About quiz attempt records](../reference/about-quiz-attempt-records.md)
- [About loading course content](../reference/about-loading-course-content.md)
- [Course author pages](index.md)
