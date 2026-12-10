---
flow: inactivity-auto-exit
audience: learner
part: 2 of 3
url_paths:
  - /
  - /courses/<slug>/
  - /courses/<slug>/<id>/
  - /accounts/login/
source_files:
  - templates/partials/header_bar.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/urls.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/views.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/presence.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/middleware.py
  - submodules/Freedom-LS/freedom_ls/learner_progress/disturbance.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/dashboard.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/_course_base.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/partials/course_minimal_toc.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/course_topic.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/course_form.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/course_form_page.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/partials/presence_notice.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/partials/presence_clock.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/static/learner_interface/js/alpine-components.js
  - submodules/Freedom-LS/freedom_ls/base/templates/account/login.html
  - submodules/Freedom-LS/freedom_ls/base/templates/partials/auto_exit_callout.html
captured: 981a74ad
upstream_flow: inactivity-auto-exit
---

# How to stay active on a timed page

Keep working on a page that needs your activity, and know what happens if you step away. In the
example, Ayanda Khoza works through **RPC Theory Exam Revision**. She steps away from **Before You
Begin** and is signed out, then steps away from **Air Law Revision** and is brought back to her
dashboard.

Part 2 of 3. Previous: [How to set an inactivity rule](../author/set-an-inactivity-rule.md).
Next: [How to review automatic exits](../admin/review-automatic-exits.md).

## Who this is for

Learner

## How the rule works

The course author decides which topics and quizzes need your activity, and how often.

- A page with the rule shows one line under its title, such as "This page needs some activity at
  least every 45 seconds." Quiz pages with questions don't show the line, but the rule still
  applies there.
- Clicking, typing, scrolling, touching the screen and moving the pointer all count as activity.
  Clicking into a video or PDF on the page counts once.
- Watching a video or reading a PDF does not count. Move the pointer or scroll now and then.
- Some time before the end, an **Are you still there?** window opens with a countdown. The author
  sets how long before the end it opens.
- Any activity closes the window and starts the time again: select **I'm still here**, press a
  key such as Escape, or move the pointer.
- If the countdown reaches 0:00, you are taken to your dashboard or signed out. The author
  chooses which.
- Going to another page of the course, or signing out, stops the page's clock. Your activity in
  another tab of the course also counts.
- If you close the tab, the clock keeps running. If you come back after the time is up, you are
  taken to your dashboard or signed out at that point.

On most quizzes, your attempt stays open, and you carry on where you left off. Answers you have
chosen on the page but not yet saved with **Next** are lost. A time limit on the quiz keeps
running. Some quizzes end your attempt when you are taken off them: it is marked as a fail, or
marked on the answers you saved. See [How to leave a timed quiz](leave-a-timed-quiz.md).

## Steps

1. Open your course at its **course page** (see [How to open a course](open-a-course.md)).

2. The course opens at the page you left off, in this example **Before You Begin**. To work on
   another page, select it in the **Course outline** on the left. Select a course part, such as
   **Supervised Revision**, to show the pages inside it. The outline lists every page of the course,
   and the page you are on is highlighted.

   ![The Course outline with Supervised Revision opened and Air Law Revision outlined. Before You Begin, the current page, is highlighted.](../images/learner-stay-active-on-a-timed-page-02.png){ .screenshot loading=lazy }

   *As Learner: the outline lists every page of the course. The Your Brand logo above it is where the organisation appears.*

3. Under the page title, read how often the page needs your activity. Then work through the page.

   ![The Before You Begin topic. The line This page needs some activity at least every 45 seconds is outlined under the title.](../images/learner-stay-active-on-a-timed-page-03.png){ .screenshot loading=lazy }

   *As Learner: Before You Begin needs activity at least every 45 seconds.*

4. If the **Are you still there?** window opens, select **I'm still here**, or move the pointer or
   press a key. The window closes and the time starts again.

   ![The Are you still there? window over the course outline, reading We'll sign you out in 0:12 unless you carry on, with I'm still here outlined.](../images/learner-stay-active-on-a-timed-page-04.png){ .screenshot loading=lazy }

   *As Learner: Ayanda has 12 seconds left to carry on.*

5. If you were signed out, the **Log in** page says why. Sign in to go back to the course.

   ![Log in page with the outlined notice: You were signed out because there was no activity on Before You Begin for 45 seconds. Sign in to carry on.](../images/learner-stay-active-on-a-timed-page-05.png){ .screenshot loading=lazy }

   *As Learner: the notice names the page and the time.*

6. If you were taken to your dashboard, a notice at the top says why. Select **Go back to**
   followed by the course name to return to the course.

   ![Ayanda's dashboard with the outlined notice: There was no activity on Air Law Revision for 2 minutes 30 seconds, so we brought you back here. Go back to RPC Theory Exam Revision.](../images/learner-stay-active-on-a-timed-page-06.png){ .screenshot loading=lazy }

   *As Learner: the notice links back to your course.*

## Result

You carry on with the course. Signing in again takes you back to it. Your progress on the page
is kept. A quiz attempt is still open with the answers you saved, unless the quiz ended it.

## What happens next

Nothing more is needed from you. Your site's administrators can see each time the rule took you
off a page. The administrator's part is
[How to review automatic exits](../admin/review-automatic-exits.md).

## Related pages

- [How to open a course](open-a-course.md)
- [How to continue a course](continue-a-course.md)
- [How to take a timed quiz](take-a-timed-quiz.md)
- [How to leave a timed quiz](leave-a-timed-quiz.md)
- [Learner pages](index.md)
