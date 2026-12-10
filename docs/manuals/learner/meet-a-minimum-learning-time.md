---
flow: minimum-learning-time
audience: learner
part: 2 of 3
url_paths:
  - /
  - /courses/<id>/
  - /courses/<id>/<id>/
source_files:
  - submodules/Freedom-LS/freedom_ls/learner_interface/views.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/course_topic.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/course_form.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/partials/learning_time_shortfall.html
  - submodules/Freedom-LS/freedom_ls/learner_progress/learning_time.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/presence.py
captured: 527effd7
upstream_flow: minimum-learning-time
---

# How to meet a minimum learning time

Work through a course that asks for a minimum amount of learning time, and know when **Next** or
a quiz will open. Some courses ask for this so that you spend real time on the material before
you move on or sit a quiz. This example follows Kabelo Seleka through the course UAS Battery and
Maintenance Essentials.

Part 2 of 3. Previous: [How to set a minimum learning time](../author/set-a-minimum-learning-time.md).
Next: [How to see a learner's learning time](../educator/see-a-learners-learning-time.md).

## Who this is for

Learner.

## Why Next or a quiz is not available yet

A course can ask you to spend a minimum amount of time learning before you move on. The minimum
can sit on one page, on a part of the course, or on the whole course before a quiz. Until you
have spent it:

- **Next** on the page stays greyed out, or **Finish Course** on the last page
- a quiz's **Start Form** stays greyed out

A sentence above the button says how much more time you need, where, and how much you have spent.
On a page, the time counts down as you work. The button opens when the countdown ends.

## What counts as learning time

- **Being active on a page.** Time counts while you move the mouse, scroll, tap or type on a
  course page.
- **Not idle time.** After about two and a half minutes with no activity, the clock stops. The page
  says **Learning time only counts while you're active on the page.** It starts again when you
  interact with the page.
- **Not quiz time.** Time on a quiz never counts as learning time.
- **Not paused time.** While your course is paused, no time counts.

Time you have already spent is kept. You can leave a page or reload it, and the countdown carries
on from where it was. Opening the next page by its address doesn't skip the minimum: you are sent
back until it is met.

## Steps

1. Open your course at its **course page** (see [How to open a course](open-a-course.md)).

2. On a page with a minimum, such as the first topic of UAS Battery and Maintenance Essentials,
   read the sentence above **Next**. It says how much longer you need
   on this page, and how much you have spent so far. **Next** is greyed out until then.

   ![The LiPo Battery Safety topic with Next greyed out and outlined, under the sentence Next opens after 45 seconds more learning time on this page.](../images/learner-meet-a-minimum-learning-time-02.png){ .screenshot loading=lazy }

   *As Learner: Kabelo has spent 15 seconds of the 1 minute LiPo Battery Safety asks for.*

   The course page shows the topic in the middle and the **Course outline** on the left. The logo
   and name above the outline, here Your Brand, is where your organisation appears.

3. Keep working on the page until the countdown ends, then select **Next**. The sentence goes
   away and **Next** turns from grey to solid. A screen reader announces **Next is now
   available.**

   ![The same topic with the sentence gone and Next available, outlined.](../images/learner-meet-a-minimum-learning-time-03.png){ .screenshot loading=lazy }

   *As Learner: after 1 minute on the page, Next opens.*

4. On the last page of a part with a minimum, read the sentence above **Next**. It names the part,
   and counts the time you have spent on all its pages together. Pages before it in the part open
   **Next** straight away.

   ![The Flight Controller and Sensors topic with Next greyed out and outlined, under the sentence Next opens after 1 minute 48 seconds more learning time in Pre-flight Inspection.](../images/learner-meet-a-minimum-learning-time-04.png){ .screenshot loading=lazy }

   *As Learner: Pre-flight Inspection asks for 2 minutes across its two topics, and Kabelo has spent 12 seconds.*

   Stay on the page until the countdown ends, then select **Next**.

5. On a quiz held back by a minimum, read the sentence above **Start Form**. It names where you
   need more time: a part of the course, or the whole course. Go back to the course's pages to
   spend it, then return to the quiz. Time on the quiz page itself doesn't count. When more than
   one minimum is unmet, the sentence names the one with the most time still to go.

   ![The Battery and Maintenance Quiz with Start Form greyed out and outlined, under the sentence This quiz opens after 16 seconds more learning time in Maintenance Records.](../images/learner-meet-a-minimum-learning-time-05.png){ .screenshot loading=lazy }

   *As Learner: the quiz waits until Kabelo has spent 19 seconds in the Maintenance Records part.*

   In this example, Kabelo selects **Previous**, reads Keeping a Maintenance Log for a little
   longer, and comes back to start the quiz.

## Result

You move on once you have spent the minimum learning time. The course keeps your time, so you
never need to spend it twice. Kabelo has reached the Battery and Maintenance Quiz, and can start
it once the Maintenance Records part's minimum is met.

## What happens next

Your educator can see your learning time on each page. See
[How to see a learner's learning time](../educator/see-a-learners-learning-time.md).

## Related pages

- [How to open a course](open-a-course.md)
- [How to continue a course](continue-a-course.md)
- [How to stay active on a timed page](stay-active-on-a-timed-page.md)
