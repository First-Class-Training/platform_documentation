---
flow: read-a-course-details-page
audience: learner
url_paths:
  - /
  - /courses/<slug>/detail/
source_files:
  - templates/partials/header_bar.html
  - config/settings_base.py
  - apps/qa_helpers/demo_courses_a.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/views.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/urls.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/dashboard.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/partials/course_card.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/course_detail.html
  - submodules/Freedom-LS/freedom_ls/content_engine/templates/content_engine/partials/course_details_hero.html
  - submodules/Freedom-LS/freedom_ls/content_engine/templates/content_engine/partials/course_details_body.html
  - submodules/Freedom-LS/docs/product/learner-experience.md
captured: a8052235
upstream_flow: read-a-course-details-page
ends_on: course details page
---

# How to read a course's details page

Find out what a course covers, how long it takes and what it contains, before or while you take it.

Every course has a details page. It is the course's summary: what you will learn, how the course
is laid out, how long it should take and how long you have to finish it. Read it before you start
a course to decide whether it is the right one, or part-way through to see what is still ahead.

## Who this is for

Learner. You can read the details page of any course you can see on your dashboard. A course run
by one organisation, such as Your Brand, is shown only to that organisation's signed-in learners.
To open the course's topics and quizzes you need to be registered on it (see
[How to open a course](open-a-course.md)).

## Example

Lebogang Phiri is a new pilot with Your Brand. Their dashboard lists UAS Operations Induction under
**In progress**, with a deadline on 17 December. Before starting, Lebogang opens the course's
details page to see how much work it is and how long they have to finish it.

## Steps

1. On your dashboard, find the course's card and select **Details**. Every course card has a
   **Details** link, in every section of the dashboard and on the all courses list. Selecting the
   rest of the card opens the course instead.

   ![The In progress section of Lebogang Phiri's dashboard, with the Practical Flight Preparation (Multirotor) and UAS Operations Induction cards. Both cards show the Your Brand badge. The Details link on the UAS Operations Induction card is outlined.](../images/learner-read-a-course-details-page-01.png){ .screenshot loading=lazy }

   *As Lebogang Phiri: the UAS Operations Induction card shows 0% and a deadline of 17 Dec.*

2. Read the facts at the top of the page. Above the course's title is the name and logo of the
   organisation that runs it, here **Your Brand**. Below the title, the page shows:

   - **Lessons**: how many lessons the course has.
   - **Level**: who the course is pitched at, such as **Beginner**.
   - **Duration**: about how long the whole course takes to work through.
   - **Time limit**: how many days you have to finish, counted from the day you registered. This
     date is your course deadline, and it appears on your dashboard card.
   - **Enrolment**: how you join the course, such as **Free · open**.

   A course shows only the facts its author has set. **Back**, at the top left, returns you to the
   page you came from.

   ![The top of the UAS Operations Induction details page. The Your Brand logo and name sit above the title. The facts are outlined: 5 lessons, Beginner, about 2 hours, a time limit of 60 days, and Free · open.](../images/learner-read-a-course-details-page-02.png){ .screenshot loading=lazy }

   *As Lebogang Phiri: 60 days to finish, so the deadline falls 60 days after they registered.*

3. Scroll down to read the rest of the page:

   - **About this course**: the course's description.
   - **What you'll learn**: what you will be able to do by the end.
   - **Course content**: every part of the course, in order. Select a part to show or hide its
     items. A part you can't open yet, because an earlier part comes first, is marked as locked.
   - A box with the button that starts or continues the course, and what the course includes.
   - A card about the organisation that runs the course.

   If the course has reference material, such as a glossary or rules, it is listed under
   **Reference**, below the course's parts. To read it, see
   [How to read a course's reference material](read-reference-material.md).

   ![The lower part of the UAS Operations Induction details page. Course content is outlined: the parts Before You Fly, Standard Operating Procedures and Sign-off, then Reference with Regulations and Glossary. To the right are the Start course box and the Your Brand card.](../images/learner-read-a-course-details-page-03.png){ .screenshot loading=lazy }

   *As Lebogang Phiri: the course has three parts and two reference parts, and Lebogang has not started it yet.*

## Result

You know what the course covers, who runs it, how long it takes and how long you have to finish
it. Select the button in the box beside the course content, such as **Start course**, to open
the course.

## Related pages

- [How to open a course](open-a-course.md)
- [How to continue a course](continue-a-course.md)
- [How to read a course's reference material](read-reference-material.md)
- [Learner pages](index.md)
- [Manual home](../index.md)
