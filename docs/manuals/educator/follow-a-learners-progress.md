---
flow: follow-a-learners-progress
audience: educator
url_paths:
  - /educator/organisations/<id>/dashboard
  - /educator/organisations/<id>/learners
  - /educator/organisations/<id>/learners/<id>
  - /educator/organisations/<id>/learners/<id>/__tabs/courses
  - /educator/organisations/<id>/learner-courses/<id>
source_files:
  - submodules/Freedom-LS/freedom_ls/educator_interface/scoping.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/config.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/data_tables.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/instance_view.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/panels.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/learner_course.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/common/report.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/panels/learner_courses.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/panels/learner_course_figures.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/partials/learner_badges.html
  - submodules/Freedom-LS/freedom_ls/reports/at_risk.py
  - submodules/Freedom-LS/freedom_ls/reports/gather.py
  - submodules/Freedom-LS/freedom_ls/reports/statuses.py
  - submodules/Freedom-LS/freedom_ls/role_based_permissions/roles.py
  - submodules/Freedom-LS/freedom_ls/learner_management/capabilities.py
  - submodules/Freedom-LS/freedom_ls/learner_management/queries.py
captured: d4731144
upstream_flow: follow-a-learners-progress
ends_on: learner's course page
---

# How to follow a learner's progress

Find a learner and open their page for one course. At the end you can see how far they are
through the course, how each quiz went and the day they completed each topic and quiz. Use it
before you contact a learner about their work, or when you want to know whether they need help.
This example follows Riaan Botha, an organisation admin at Your Brand, as he checks Priya
Naidoo's progress on Remote Pilot Certificate (RPC) Multirotor Theory.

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

| Shown as | What it means |
| --- | --- |
| **In progress**, **Not started** or **Complete** | The learner's status on the course, read from their progress. |
| **Progress** | The share of the course's topics and quizzes the learner has completed, as a whole percentage. |
| **Items completed** | How many of the course's topics and quizzes the learner has completed, out of the total. |
| **Quizzes passed** | How many of the course's quizzes the learner has passed, out of all its quizzes. |
| **Last completed** | The most recent item the learner finished, and the date. A quiz attempt counts here even when it failed. |
| A red or amber badge, such as **Failed most recent quiz** | An at-risk flag: a sign the learner may need your help. |

A quiz counts as completed once the learner's latest attempt passes. Dates show the day, not the
time.
[About learner progress and at-risk flags](../reference/about-learner-progress-and-at-risk-flags.md)
explains how each figure and each flag is worked out.

## Steps

1. Open the educator **Dashboard** (see [How to navigate to the educator interface](navigate-to-the-educator-interface.md)).

2. In the sidebar, under **Teaching**, select **Learners**. The organisation at the top of the
   sidebar, here Your Brand with its logo, is where your organisation appears.

   ![The Your Brand educator Dashboard. Learners in the sidebar under Teaching is outlined.](../images/educator-follow-a-learners-progress-02.png){ .screenshot loading=lazy }

   *As Educator: Riaan's Dashboard, with Learners between Cohorts and Courses.*

   The **Learners** page lists every learner you can see, with their status, cohorts and a
   progress bar for each course.

3. On the **Learners** page, type the learner's name in **Search**, then select their name. This
   example searches for **Priya**. The eye icon beside the name opens the learner's quick view
   instead.

   ![The Learners page searched for Priya, with one row. Priya Naidoo's name cell is outlined; her courses show 80% and 100%.](../images/educator-follow-a-learners-progress-03.png){ .screenshot loading=lazy }

   *As Educator: one learner matches, Priya Naidoo, on two courses.*

   The learner's page opens on its **Overview** tab, with the tabs under their name.

4. On the learner's page, select the **Courses** tab.

   ![Priya Naidoo's page on the Overview tab, showing her details and cohorts. The Courses tab under her name is outlined.](../images/educator-follow-a-learners-progress-04.png){ .screenshot loading=lazy }

   *As Educator: Priya's page opens on Overview.*

   The **Courses** tab lists each course the learner is registered for, with the cohort it came
   through, its status, progress, items completed and the last item completed.

5. On the **Courses** tab, select the course name. This example selects **Remote Pilot Certificate
   (RPC) Multirotor Theory**. The eye icon beside it opens a quick view of the course instead.

   ![The Courses tab with two courses. Remote Pilot Certificate (RPC) Multirotor Theory, In progress at 80% with 8 of 10 items, is outlined.](../images/educator-follow-a-learners-progress-05.png){ .screenshot loading=lazy }

   *As Educator: Priya has completed the mock exams and is 80% through the multirotor theory course.*

   The learner's course page opens, with the **Progress** card at the top.

6. Read the **Progress** card. It shows the learner's status and any at-risk flags, then their
   progress, items completed, quizzes passed and the last item completed.

   ![The learner's course page for Priya Naidoo. The Progress card shows In progress, 80%, 8 of 10 items, 3 of 4 quizzes passed and 8 Dec 2026.](../images/educator-follow-a-learners-progress-06.png){ .screenshot loading=lazy }

   *As Educator: Priya has passed 3 of the course's 4 quizzes and last finished an item on 8 Dec 2026.*

   Priya carries no flag, so no badge shows beside **In progress**.

7. Under **Quiz results**, select the arrow beside a quiz's name to see its attempts. This example
   opens **Meteorology Quiz**, which Priya sat twice.

   ![The Quiz results table with three quizzes, each passed. The arrow beside Meteorology Quiz is outlined.](../images/educator-follow-a-learners-progress-07.png){ .screenshot loading=lazy }

   *As Educator: Meteorology Quiz shows 2 attempts, with a best and latest score of 75%.*

   **Quiz results** has one row for each quiz the learner has attempted. A quiz they have not
   attempted has no row, which is why Priya's three rows sit beside **3 of 4** quizzes passed.
   A quiz whose latest attempt failed comes first. **Best** is the learner's highest score,
   **Latest** their most recent score and its date.

8. Read the attempts under the quiz.

   ![Meteorology Quiz opened: Attempt 1, 50% (2/4) on 30 Nov 2026, Failed; Attempt 2, 75% (3/4) on 1 Dec 2026, Passed.](../images/educator-follow-a-learners-progress-08.png){ .screenshot loading=lazy }

   *As Educator: Priya failed her first Meteorology attempt and passed the next day.*

   Each attempt shows its score, the day it was completed and whether it passed. To read an
   attempt itself, see [How to open a learner's quiz attempt](open-a-quiz-attempt.md).

9. Scroll down to **Completed items**.

   ![The Completed items table listing eight topics and quizzes, from Flight Planning and Human Factors Quiz on 8 Dec 2026 to Classification of UA on 15 Nov 2026.](../images/educator-follow-a-learners-progress-09.png){ .screenshot loading=lazy }

   *As Educator: Priya completed eight items between 15 Nov and 8 Dec 2026.*

   **Completed items** lists each topic and quiz the learner has completed, newest first, with
   the day they completed it. Meteorology Quiz shows 1 Dec 2026, the day Priya passed it, not the
   day she first failed it.

## Result

You are on the learner's course page. You can see their status and progress on the course, how
each quiz they attempted went, and the day they completed each topic and quiz. Priya Naidoo is
80% through Remote Pilot Certificate (RPC) Multirotor Theory, with 2 items still to complete.

## Related pages

- [How to open a learner's quiz attempt](open-a-quiz-attempt.md)
- [How to open a cohort report](open-a-cohort-report.md)
- [How to message a learner](message-a-learner.md)
- [About learner progress and at-risk flags](../reference/about-learner-progress-and-at-risk-flags.md)
- [About educator roles](../reference/about-educator-roles.md)
