---
flow: minimum-learning-time
audience: educator
part: 3 of 3
url_paths:
  - /educator/organisations/<id>/learner-courses/<id>
source_files:
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/config.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/panels.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/learner_course.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/panels/learner_course_figures.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/panels/learner_course_learning_time.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/partials/learning_time_against_minimum.html
  - submodules/Freedom-LS/freedom_ls/reports/gather.py
  - submodules/Freedom-LS/freedom_ls/learner_progress/learning_time.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/presence.py
  - submodules/Freedom-LS/freedom_ls/role_based_permissions/roles.py
  - submodules/Freedom-LS/freedom_ls/learner_management/capabilities.py
  - submodules/Freedom-LS/freedom_ls/learner_management/queries.py
captured: 527effd7
upstream_flow: minimum-learning-time
---

# How to see a learner's learning time

Check how much learning time a learner has spent on a course, topic by topic, against the
minimums the course sets. Use it when a learner asks why a page or quiz has not opened, or to see
whether they spent real time on the material. This example follows Riaan Botha, an organisation
admin at Your Brand, as he reads Annelie Pienaar's learning time on UAS Battery and Maintenance
Essentials.

Part 3 of 3. Previous: [How to meet a minimum learning time](../learner/meet-a-minimum-learning-time.md).

## Who this is for

Educator.

## Who can do this

| Role | Can do this |
| --- | --- |
| Site admin | Yes |
| Organisation admin | Yes |
| Cohort admin | Yes, on cohorts they hold |
| Cohort viewer | Yes, on cohorts they hold |
| Organisation staff viewer | No |
| Organisation staff and roles viewer | No |
| Question bank viewer | Yes, with another role that opens the **Learners** page |
| Mark moderator | Yes |

The table shows the standard roles. [About educator roles](../reference/about-educator-roles.md)
says what each role covers.

## What the figures mean

**Learning time** is the time the learner has spent active on the course's topics. It leaves out
idle time, time while the course was paused and time on quizzes.
[How to set a minimum learning time](../author/set-a-minimum-learning-time.md) explains how it is
counted.

| Shown as | What it means |
| --- | --- |
| **Learning time** on the **Progress** card, such as 5 minutes 39 seconds | The learner's learning time across the course. |
| **Quiz minimum** under it, such as 4 minutes | A quiz's course minimum. Of the course's quizzes, it is the lowest minimum the learner has not reached yet. Once every one is reached, it is the highest. |
| **Learning time** in the topic table | The time spent on that topic. **Not recorded** means none was counted, such as a topic completed for the learner rather than by them. |
| **Minimum** | The minimum the topic itself asks for, or **None**. A minimum on a course part is not listed here. |

Learning time is only recorded on a course that sets a minimum somewhere. A course without one
shows no learning time.

## Steps

1. Open the learner's page for the course, the **learner's course page** (see [How to follow a learner's progress](follow-a-learners-progress.md)).

2. On Annelie Pienaar's page for UAS Battery and Maintenance Essentials, on the **Progress** card, read the **Learning time** figure and the **Quiz minimum** under it.

   ![Annelie Pienaar's course page. On the Progress card, Learning time 5 minutes 39 seconds with Quiz minimum 4 minutes is outlined.](../images/educator-see-a-learners-learning-time-02.png){ .screenshot loading=lazy }

   *As Educator: Annelie has 5 minutes 39 seconds of learning time, past the quiz's 4-minute minimum.*

   The learner's course page shows the learner's progress, learning time, quiz results and
   completed items. The organisation at the top of the sidebar, here Your Brand with its logo, is
   where your organisation appears.

   Annelie's time is past the quiz minimum, so she can start the Battery and Maintenance Quiz.

3. Scroll down to the **Learning time** panel, and read each topic's time beside its minimum.

   ![The Learning time panel: LiPo Battery Safety 1 minute 16 seconds against 1 minute, Storing and Transporting Batteries 1 minute 31 seconds against 1 minute 11 seconds, and three topics with no minimum.](../images/educator-see-a-learners-learning-time-03.png){ .screenshot loading=lazy }

   *As Educator: Annelie spent longer than each topic's minimum.*

   The panel lists each topic the learner has worked on, with the time spent there and the
   topic's own minimum. Airframe and Propellers and Flight Controller and Sensors show **None**,
   because their minimum sits on the part Pre-flight Inspection, not on either topic.

## Result

You know how much learning time the learner has spent on the course and on each topic, and how
that compares with the minimums the course sets. Annelie Pienaar has met every minimum on UAS
Battery and Maintenance Essentials, and the quiz is open to her.

## Related pages

- [How to follow a learner's progress](follow-a-learners-progress.md)
- [How to set a minimum learning time](../author/set-a-minimum-learning-time.md)
- [How to meet a minimum learning time](../learner/meet-a-minimum-learning-time.md)
- [About learner progress and at-risk flags](../reference/about-learner-progress-and-at-risk-flags.md)
- [About educator roles](../reference/about-educator-roles.md)
