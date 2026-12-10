---
flow: retire-content
audience: author
part: 1 of 2
url_paths: []
source_files:
  - submodules/Freedom-LS/freedom_ls/content_engine/management/commands/content_save.py
  - submodules/Freedom-LS/freedom_ls/content_engine/signals.py
  - submodules/Freedom-LS/freedom_ls/content_base/schema.py
  - submodules/Freedom-LS/freedom_ls/content_base/models.py
  - submodules/Freedom-LS/freedom_ls/form_engine/models.py
  - submodules/Freedom-LS/freedom_ls/learner_progress/signals.py
  - submodules/Freedom-LS/freedom_ls/revision/signals.py
  - submodules/Freedom-LS/freedom_ls/revision/queries.py
  - submodules/Freedom-LS/docs/product/content-editing-workflow.md
  - submodules/Freedom-LS/claude_plugins/fls-content/skills/content-types/resources/file-layout.md
  - submodules/Freedom-LS/demo_content/functionality_demo_course_parts/01. Getting Started/02. what-to-expect/content.md
  - submodules/Freedom-LS/demo_content/functionality_demo_shuffled_quiz/2. quiz/2. the sky.yaml
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/dashboard.html
  - templates/panel_framework/partials/scope_switcher.html
captured: f8b96eb9
upstream_flow: retire-content
---

# How to retire course content

Take a topic, quiz, question, answer option or whole course away from learners, without losing
their records, and bring it back later if you need to.

The example follows a course author at Your Brand who retires the **Night Operations Briefing**
topic and one question from the **Refresher Quiz** in **Commercial UAS Operations Refresher**.
The author also retires the whole **UASOC Operations Manual Workshop 2025** course, which was
run for a single year.

Part 1 of 2. Next: [How to spot retired content](../educator/spot-retired-content.md).

## Who this is for

Course author.

## Settings

| Name | Type | Description | Required | Examples |
| --- | --- | --- | --- | --- |
| `uuid` | An id: a long code of letters, numbers and dashes | The item's id. Learners' progress and answers are tied to it. Remove an item, with its `uuid`, and it is retired. Put it back with the same `uuid`, and it comes back with its records. Left out, the course can't be published until the item has one | Yes, on every course, part, topic, quiz, question and answer option | `bf056825-d56f-4407-a6a2-4442ef4f2938` |

[About content ids](../reference/about-content-ids.md) says more about ids.

## What retiring means

You retire content by removing it from your course and publishing the course again. The
learning system keeps a copy of everything it has ever published, so nothing is deleted:
whatever is no longer in the course is marked **retired**, and learners stop seeing it.

| You remove | What is retired |
| --- | --- |
| A topic | The topic |
| A quiz or form | The form, with its pages, questions and answer options |
| A question | That question and its answer options |
| An answer option | That option. A scored question still needs at least one correct option |
| A course part | The part and everything in it |
| A whole course | The course and everything in it, only when whoever publishes confirms it |
| An image or other file | The file |

Retiring a whole course closes it to every learner at once. The learning system won't do it
unless whoever publishes the course confirms that they mean to.

## What stays the same

- **Learners' records.** Progress, quiz attempts and their answers, and registrations all stay.
  A completed course stays completed.
- **Attempts under way.** A quiz attempt started before the change finishes with the questions
  it was given, and keeps its maximum score.

## Bring content back

| Name | Type | Description |
| --- | --- | --- |
| `uuid` | An id | The item's id, which ties learners' records to it |

Put the content back exactly as it was, with its `uuid`, then publish the course again. Learners
see it straight away, with their earlier progress and answers on it.

Content retyped from scratch gets a new `uuid`. The learning system treats it as new, and the
old copy stays retired.

One case loses something. A question removed on its own, from a quiz that stayed, loses each
learner's revision schedule for it. When the question comes back, its revision starts afresh. A
question that went with its whole quiz, topic or course keeps its schedule.

## What is checked

| Name | Accepted values |
| --- | --- |
| `uuid` | An id. Every new item needs one before the course can be published |

Retiring a whole course is refused until whoever publishes confirms it.

## What learners see

For learners, retired content is gone:

- A retired course leaves the dashboard and the catalogue, and is closed to every learner,
  registered or not.
- A retired topic or quiz drops out of the course outline, the next and previous buttons and
  the progress bar.
- A saved link to retired content shows the same page as a link to something that never existed.
- Progress counts only content that is still live. A learner who has finished everything left
  can complete the course.
- A retired question is left out of every new quiz attempt and out of revision.

![Lebo Phiri's In progress section, with one course card: Commercial UAS Operations Refresher at 50%, under the Your Brand logo.](../images/author-retire-course-content-01.png){ .screenshot loading=lazy }

*As Lebo Phiri (Learner): the retired workshop course is gone from the dashboard. The Your Brand logo and name on the card show where your organisation appears to learners.*

![The Refresher Quiz page. The course outline lists four items, with no Night Operations Briefing, and the quiz shows 3 questions.](../images/author-retire-course-content-02.png){ .screenshot loading=lazy }

*As Lebo Phiri (Learner): the retired topic is gone from the outline, and the quiz has one question fewer.*

## What educators see

Educators still see retired content, marked **Retired**, in cohort reports and on each
learner's page.

![The Commercial UAS Operations Refresher table. Lebo Phiri's last item completed, Night Operations Briefing, is outlined with its Retired badge.](../images/educator-spot-retired-content-02.png){ .screenshot loading=lazy }

*As Riaan Botha (Educator): the retired topic keeps its place in the cohort report, with a Retired badge.*

## Result

Learners no longer see what you removed, and educators see it marked **Retired**. Each publish
reports how much it retired and brought back. A count much larger than you expected usually
means part of the course was left out of the publish. Put it back and publish again, and the
content comes back.

## What happens next

Educators see the retired content marked **Retired**. See
[How to spot retired content](../educator/spot-retired-content.md).

## Related pages

- [How to spot retired content](../educator/spot-retired-content.md)
- [About content ids](../reference/about-content-ids.md)
- [About loading course content](../reference/about-loading-course-content.md)
- [About quiz attempt records](../reference/about-quiz-attempt-records.md)
- [Course author pages](index.md)
