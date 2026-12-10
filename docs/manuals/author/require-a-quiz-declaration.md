---
flow: quiz-declaration
audience: author
part: 1 of 2
url_paths: []
source_files:
  - submodules/Freedom-LS/claude_plugins/fls-content/skills/content-types/resources/form-files.md
  - submodules/Freedom-LS/claude_plugins/fls-content/validate/schema.py
  - submodules/Freedom-LS/docs/product/content-editing-workflow.md
  - submodules/Freedom-LS/docs/product/learner-experience.md
  - submodules/Freedom-LS/freedom_ls/form_engine/config.py
  - submodules/Freedom-LS/freedom_ls/form_engine/models.py
  - submodules/Freedom-LS/freedom_ls/form_engine/declarations.py
  - submodules/Freedom-LS/freedom_ls/form_engine/admin.py
  - submodules/Freedom-LS/freedom_ls/content_engine/validate.py
  - apps/qa_helpers/demo_courses_c.py
captured: 7aa20cbb
upstream_flow: quiz-declaration
---

# How to require a quiz declaration

Make learners sign a declaration, in their own typed name, before every attempt at a quiz. The
example is the course **RPC (MR) Final Theory Exam**: its **Air Law Final Exam** uses wording of its
own, and its **Human Factors Final Exam** uses the site's default wording.

Part 1 of 2. Next: [How to sign a quiz declaration](../learner/sign-a-quiz-declaration.md).

## Who this is for

Course author.

## Settings

Both are quiz settings. Surveys and other forms cannot ask for a declaration.

| Name | Type | Description | Required | Examples |
| --- | --- | --- | --- | --- |
| `requires_declaration` | `true` or `false` | `true` makes the learner sign before every attempt. Use it on an assessment where you need the learner's statement that they sat the attempt themselves. Left out, there is no declaration | No | `true` |
| `declaration_text` | Text | The words the learner reads and signs. A blank line starts a new paragraph. Left out, the learner sees the site's default declaration | No | `I declare that I am the person named below and that I am writing this exam on my own, without notes, other people or the internet.` |

## Choosing the wording

| Name | Type | Description |
| --- | --- | --- |
| `declaration_text` | Text | The words the learner reads and signs |

Set your own wording when your organisation has its own, or when the quiz has rules of its own. In
the example, the **Air Law Final Exam** adds a second paragraph: sharing the questions breaks the
exam rules, and Your Brand may cancel the result.

When you leave `declaration_text` out, the learner sees the site's default declaration. Unless the
person who configures your learning system has changed it, it reads:

> I declare that I am the person signed in to this account and that I am completing this quiz
> attempt myself, without help from anyone else. I understand that a false declaration may lead
> to my result being withdrawn.

The default is one text for the whole site, and a course author cannot change it. A quiz that sets
its own `declaration_text` keeps its own wording either way.

## When learners sign, and what is kept

| Name | Type | Description |
| --- | --- | --- |
| `requires_declaration` | `true` or `false` | `true` makes the learner sign before every attempt |

- The learner signs before every attempt, a re-sit included. A learner who leaves an attempt and
  comes back to it does not sign again.
- Each signature keeps the text the learner read, the name they typed, the time and their IP
  address. Changing the wording later does not change signatures already made. See
  [About quiz attempt records](../reference/about-quiz-attempt-records.md).
- The typed name is not checked against the learner's account. The signature is the learner's
  statement, not proof of who sat the quiz.
- The questions, the marking and the pass mark do not change.

## What is checked

| Name | Accepted values |
| --- | --- |
| `requires_declaration` | `true` or `false`, on a quiz only |
| `declaration_text` | Any text, on a quiz that sets `requires_declaration` to `true` |

A declaration is also refused on a quiz that a course uses as its application form. Applicants fill
that form before they have an account, so they cannot be asked to sign.

## What learners see

A declaration page comes before the first question. The learner ticks **I make this
declaration.**, types their full name and selects **Sign and start**.

![The Air Law Final Exam's declaration page, with its own two-paragraph wording outlined, a tick box, a Full name box and Sign and start.](../images/learner-sign-a-quiz-declaration-03.png){ .screenshot loading=lazy }

*As Learner: the Air Law Final Exam shows the wording its author set.*

A quiz without its own wording shows the site's default declaration.

![The Human Factors Final Exam's declaration page, with the site's one-paragraph default declaration outlined.](../images/author-require-a-quiz-declaration-01.png){ .screenshot loading=lazy }

*As Learner: the Human Factors Final Exam sets no wording, so it shows the site's default declaration.*

## What administrators see

Administrators can read each signature, read-only, on the attempt's record in the Admin Panel. The
educator interface does not show signatures.

## Result

The next time any learner starts the quiz, a declaration page comes before the first question. To
turn the declaration off, remove both settings.

## What happens next

Learners sign before each attempt: [How to sign a quiz declaration](../learner/sign-a-quiz-declaration.md).

## Related pages

- [How to sign a quiz declaration](../learner/sign-a-quiz-declaration.md)
- [About quiz attempt records](../reference/about-quiz-attempt-records.md)
- [About loading course content](../reference/about-loading-course-content.md)
- [How to set a quiz time limit](set-a-quiz-time-limit.md)
