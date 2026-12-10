---
flow: open-a-course-item-from-a-link
audience: learner
url_paths:
  - /courses/<slug>/<id>/
  - /accounts/login/
  - /courses/<slug>/detail/
  - /courses/<slug>/access/
source_files:
  - templates/partials/header_bar.html
  - apps/qa_helpers/demo_courses_a.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/views.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/urls.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/course_detail.html
  - submodules/Freedom-LS/freedom_ls/content_engine/templates/content_engine/partials/course_details_body.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/course_topic.html
captured: 19d515dd
---

# How to open a course item from a link

Open a topic or quiz from a link someone sent you, or from an address you saved, even when you are
signed out and not yet registered on its course.

Every topic and quiz in a course has its own address. An educator might send you one in an email,
or you might bookmark the page you were on. When you open that address, First Class first makes
sure you are signed in and registered on the course, then takes you to the item.

## Who this is for

Learner.

## Before you start

You need an account. If you don't have one yet, see [How to create an account](create-an-account.md).

## Example

Thandiwe Ngubane is a pilot with Your Brand. An educator emails them a link to the first topic of
UAS Operations Induction, Welcome to the Operator. Thandiwe is signed out, and isn't registered on
the course yet.

## Steps

1. Open the link. If you are signed out, the **Log in** page opens first. Enter your email address
   and password, and select **Log in**.

   ![The Log in page. The form is outlined, with Thandiwe Ngubane's email address and a hidden password filled in, above the Log in button.](../images/learner-open-a-course-item-from-a-link-01.png){ .screenshot loading=lazy }

   *As Thandiwe Ngubane: the link was to a topic, but signed out it opens the Log in page.*

   To learn how signing in works and what to do if you can't, see
   [About sign-in and passwords](../reference/about-sign-in-and-passwords.md).

2. If you are not registered on the course, the course's details page opens instead of the item.
   Read what the course covers, then select **Enrol for free**.

   ![The UAS Operations Induction details page, signed in as Thandiwe Ngubane. The Enrol for free button is outlined, under Free · open to everyone.](../images/learner-open-a-course-item-from-a-link-02.png){ .screenshot loading=lazy }

   *As Thandiwe Ngubane: the course is free and open to everyone, so one click registers them.*

   For what each part of the details page means, see
   [How to read a course's details page](read-a-course-details-page.md).

3. The item from the link opens, in the course. Its title is at the top, under the breadcrumb that
   names the course and part. The course outline on the left shows where the item sits in the
   course and your progress.

   ![The topic Welcome to the Operator in UAS Operations Induction. Its title is outlined. The course outline on the left shows 0% complete.](../images/learner-open-a-course-item-from-a-link-03.png){ .screenshot loading=lazy }

   *As Thandiwe Ngubane: the link's topic, Welcome to the Operator, is open, and the course is at 0%.*

## Result

You are registered on the course and on the item the link points to. The course now appears on
your dashboard, so next time you can open it from there (see
[How to open a course](open-a-course.md)).

## Related pages

- [How to open a course](open-a-course.md)
- [How to read a course's details page](read-a-course-details-page.md)
- [How to create an account](create-an-account.md)
- [About sign-in and passwords](../reference/about-sign-in-and-passwords.md)
- [Learner pages](index.md)
- [Manual home](../index.md)
