---
flow: open-a-quiz-attempt
audience: educator
url_paths:
  - /educator/organisations/<id>/dashboard
  - /educator/organisations/<id>/learners
  - /educator/organisations/<id>/learners/<id>
  - /educator/organisations/<id>/learners/<id>/__tabs/courses
  - /educator/organisations/<id>/learner-courses/<id>
  - /educator/organisations/<id>/quiz-attempts/<id>/__quick-view
source_files:
  - submodules/Freedom-LS/freedom_ls/educator_interface/urls.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/scoping.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/config.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/data_tables.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/instance_view.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/panels.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/learner_course.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/quiz_attempt.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/panels/learner_courses.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/partials/learner_course_quiz_title.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/partials/learner_course_quiz_attempts.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/partials/learner_course_quiz_actions.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/quick_views/quiz_attempt.html
  - submodules/Freedom-LS/freedom_ls/role_based_permissions/roles.py
  - submodules/Freedom-LS/freedom_ls/learner_management/capabilities.py
  - submodules/Freedom-LS/freedom_ls/learner_management/queries.py
captured: e78073b1
upstream_flow: open-a-quiz-attempt
ends_on: attempt's quick view
---

# How to open a learner's quiz attempt

Open one of a learner's completed quiz attempts in a quick view, beside the learner's course. You
see at a glance whether the attempt passed, its score and when the learner sat it. This example
follows Riaan Botha, an organisation admin at Your Brand, as he opens Thabo Mahlangu's first
attempt at the Air Law Mock Exam.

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

## Steps

1. Open the educator **Dashboard** (see [How to navigate to the educator interface](navigate-to-the-educator-interface.md)).

2. In the sidebar, under **Teaching**, select **Learners**.

   ![The Your Brand educator Dashboard. Learners in the sidebar under Teaching is outlined.](../images/educator-open-a-quiz-attempt-02.png){ .screenshot loading=lazy }

   *As Educator: Riaan's Dashboard, with Learners between Cohorts and Courses.*

   The **Learners** page lists every learner you can see, with their status, cohorts, courses
   and progress.

3. On the **Learners** page, type the learner's name in **Search**, then select their name. This
   example searches for **Thabo**. The eye icon beside the name opens the learner's quick view
   instead.

   ![The Learners page searched for Thabo, with one row. Thabo Mahlangu's name and email are outlined.](../images/educator-open-a-quiz-attempt-03.png){ .screenshot loading=lazy }

   *As Educator: one learner matches, Thabo Mahlangu, on two courses.*

   The learner's page opens, with tabs under their name.

4. On the learner's page, select the **Courses** tab.

   ![Thabo Mahlangu's page on the Overview tab. The Courses tab under his name is outlined.](../images/educator-open-a-quiz-attempt-04.png){ .screenshot loading=lazy }

   *As Educator: Thabo's page opens on Overview.*

   The **Courses** tab lists each course the learner is registered for, with its status,
   progress, items completed and the last item completed.

5. On the **Courses** tab, select the course name. This example selects **RPC (MR) Theory Mock
   Exams**. The eye icon beside it opens a quick view of the course instead.

   ![The Courses tab with two courses. The name RPC (MR) Theory Mock Exams is outlined.](../images/educator-open-a-quiz-attempt-05.png){ .screenshot loading=lazy }

   *As Educator: Thabo has completed RPC (MR) Theory Mock Exams and not started the multirotor theory course.*

   The learner's course page shows their progress and, under **Quiz results**, one row for each
   quiz they have attempted.

6. Under **Quiz results**, select the arrow beside the quiz's name. This example opens **Air Law
   Mock Exam**.

   ![The Quiz results table with three quizzes, each passed. The arrow beside Air Law Mock Exam is outlined.](../images/educator-open-a-quiz-attempt-06.png){ .screenshot loading=lazy }

   *As Educator: Thabo has used 2 of his 3 attempts at Air Law Mock Exam.*

   The quiz's attempts open beneath it, one row for each completed attempt, with its score, date
   and result.

7. Select the attempt you want. This example selects **Attempt 1**, which Thabo failed with 60%.

   ![Air Law Mock Exam opened to show Attempt 1, failed at 60%, and Attempt 2, passed at 100%. Attempt 1 is outlined.](../images/educator-open-a-quiz-attempt-07.png){ .screenshot loading=lazy }

   *As Educator: the best and latest scores on the quiz's row come from Attempt 2.*

An attempt the learner has not finished has no row, so you cannot open it.

## Result

The attempt's quick view opens beside the learner's course. It shows the attempt's **Result**,
**Score**, **Percentage**, the pass mark and when it was **Started** and **Completed**.

![The quick view for Air Law Mock Exam, attempt 1: Failed, 3/5, 60%, pass mark 75%, started and completed 27 Nov 2026.](../images/educator-open-a-quiz-attempt-08.png){ .screenshot loading=lazy }

*As Educator: Thabo's first Air Law attempt scored 3 out of 5, under the 75% pass mark.*

The pass mark is labelled **Pass mark (current setting)**: it is the quiz's setting today, which
can differ from the pass mark when the learner sat the quiz. The icon at the top right of the quick
view opens the attempt on its own page (see
[How to review a quiz attempt](review-a-quiz-attempt.md)), and the cross closes it.

## Related pages

- [How to navigate to the educator interface](navigate-to-the-educator-interface.md)
- [How to review a quiz attempt](review-a-quiz-attempt.md)
- [How to follow a learner's progress](follow-a-learners-progress.md)
- [About quiz attempt records](../reference/about-quiz-attempt-records.md)
- [About educator roles](../reference/about-educator-roles.md)
