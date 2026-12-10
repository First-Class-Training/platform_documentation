---
flow: continue-a-course
audience: learner
url_paths:
  - /
  - /courses/<slug>/<id>/
source_files:
  - templates/partials/header_bar.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/urls.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/views.py
  - submodules/Freedom-LS/freedom_ls/learner_progress/queries.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/dashboard_sections.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/dashboard.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/partials/course_list.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/partials/course_card.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/partials/course_status_eyebrow.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/course_topic.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/_course_base.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/partials/course_toc_header.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/partials/course_minimal_toc.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/partials/player_breadcrumbs.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/partials/deadline_labels.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/cotton/player-footer.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/cotton/deadline-label.html
captured: 75ed44df
upstream_flow: continue-a-course
---

# How to continue a course

Work through a course's items in order, and read the **Course outline** to see where you are. At
the end you know which items you have finished, which one comes next and which are still locked.
Your dashboard keeps your place, so you can stop at any time.

This page follows Musa Khoza as he starts UAS Operations Induction.

## Who this is for

Learner.

## Before you start

You need to be signed in and registered on the course (see [How to open a course](open-a-course.md)).

## What the Course outline shows

The **Course outline** on the left of the course page lists every part and item in order. Each
item has an icon whose colour shows where you are with it. Each course part has a folder icon
coloured the same way, for the part as a whole.

| Colour | The item or part is |
| --- | --- |
| Green | Completed: you have finished it, or every item in the part |
| Blue | Open: you have started it, or it is the next one to start |
| Red | Needs retry: you failed a quiz in it. See [How to retake a quiz](retake-a-quiz.md) |
| Grey | Closed or paused: a deadline has closed it, or your course is paused |
| Faded grey | Locked: it opens when you finish the item or part before it |

Items unlock in order. Each one opens when you finish the item before it. A locked item's title
is grey and isn't a link.

Under the progress bar, the outline shows your next deadline: the item it applies to and its date.
An item with a deadline shows the date beside its title. A deadline that has passed shows as
**Missed deadline**, in red.

## Steps

1. Open your course at its **course page** (see [How to open a course](open-a-course.md)).

2. On the course page, read the topic, then select **Next**. **Next** marks the topic as
   finished and opens the next item.

   ![The topic Welcome to the Operator in UAS Operations Induction, with the Course outline on the left and the Next button outlined below the text.](../images/learner-continue-a-course-02.png){ .screenshot loading=lazy }

   *As Learner: Musa's course opens at its first topic, Welcome to the Operator.*

3. In the **Course outline**, check which items you can open. Locked items are grey and aren't
   links.

   ![The Course outline at 0% complete. The locked item Your Operations Manual, shown in grey with its deadline, is outlined.](../images/learner-continue-a-course-03.png){ .screenshot loading=lazy }

   *As Learner: before Musa finishes the first topic, Your Operations Manual is still locked.*

4. Check your progress in the **Course outline**. A completed item turns green. To reread one,
   select its title. If the outline hasn't changed after you select **Next**, reload the page.

   ![The Course outline at 14% complete, with the next deadline for Your Operations Manual. The completed topic Welcome to the Operator is outlined, with a green icon.](../images/learner-continue-a-course-04.png){ .screenshot loading=lazy }

   *As Learner: the outline shows Musa's progress, his next deadline and every course part.*

5. Select a course part's row in the **Course outline** to show or hide its items. The colour of
   its folder icon shows where you are in the part.

   ![The Course outline at 29% complete. The rows for Before You Fly, with a green folder, Standard Operating Procedures, with a blue folder, and Sign-off, with a faded folder, are outlined.](../images/learner-continue-a-course-05.png){ .screenshot loading=lazy }

   *As Learner: Before You Fly is finished, Standard Operating Procedures is open and Sign-off is locked.*

6. When you want to stop, select the **First Class** logo at the top left to return to your
   dashboard.

   ![The In progress section of Musa's dashboard. The course card for UAS Operations Induction, marked In progress at 29%, with the deadline for Pre-flight Inspection, is outlined.](../images/learner-continue-a-course-06.png){ .screenshot loading=lazy }

   *As Learner: the course card shows In progress, Musa's percentage and his next deadline.*

## Result

The items you finished are marked as completed in the **Course outline**, and the next item is
open. Your course card on the dashboard shows **In progress**, your percentage and the next item.
Select the course card again at any time to return to the item you reached.

## Related pages

- [How to open a course](open-a-course.md)
- [How to read a course's details page](read-a-course-details-page.md)
- [How to retake a quiz](retake-a-quiz.md)
- [How to resume a form](resume-a-form.md)
