---
flow: restart-a-learners-course
audience: educator
url_paths:
  - /educator/organisations/<id>/learners/<id>/__tabs/courses
  - /educator/organisations/<id>/learner-courses/<id>
  - /educator/organisations/<id>/quiz-attempts/<id>
source_files:
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/panels.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/quick_view.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/learner_course.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/quiz_attempt.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/extra_attempts_actions.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/panels/learner_courses.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/panels/learner_course_figures.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/quick_views/quiz_attempt.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/views.py
  - submodules/Freedom-LS/freedom_ls/learner_progress/signals.py
  - submodules/Freedom-LS/freedom_ls/learner_progress/mark_moderation.py
  - submodules/Freedom-LS/freedom_ls/form_engine/enums.py
  - submodules/Freedom-LS/freedom_ls/role_based_permissions/roles.py
  - submodules/Freedom-LS/freedom_ls/learner_management/capabilities.py
  - submodules/Freedom-LS/freedom_ls/learner_management/queries.py
captured: ca1c97fc
upstream_flow: restart-a-learners-course
---

# How to read a learner's earlier course run

Open the run a learner had before their course was restarted, and read its progress, quiz results
and how each quiz attempt ended. Use it when you need to know what a learner had done before the
restart, such as which quizzes they had passed.

This page follows Riaan Botha, an organisation admin at Your Brand, straight after he restarted
**Remote Pilot Certificate (RPC) Multirotor Theory** for Lwazi Mkhize. Riaan opens Lwazi's earlier
run and reads the quiz Lwazi had open when the course was restarted.

## Who this is for

Educator.

## Who can do this

| Role | Can do this |
| --- | --- |
| Site admin | Yes |
| Organisation admin | Yes |
| Cohort admin | Yes, for learners in cohorts they hold |
| Cohort viewer | Yes, for learners in cohorts they hold |
| Organisation staff viewer | No |
| Organisation staff and roles viewer | No |
| Question bank viewer | Yes, with another role that opens the learner's page |
| Mark moderator | Yes |

The table shows the standard roles.
[About educator roles](../reference/about-educator-roles.md) says what each role covers.

## What an earlier run keeps

When a course is restarted, the run the learner had becomes an **earlier run**. It keeps:

| Kept | What you can read |
| --- | --- |
| Progress | The percentage, items completed, quizzes passed and the last item completed, as they stood at the restart. |
| Topic completion | Each completed item and the day it was completed. |
| Quiz attempts | Every attempt, with the score and the result. |
| How a quiz ended | An attempt that was open at the restart shows **Course restarted** as its completion reason. |

An earlier run can't be changed. It offers no extra attempts and no restart, and the learner can't
add to it. The one exception is a mark moderator, who can still
[moderate a mark](moderate-a-quiz-mark.md) on one of its attempts. The moderated mark sits beside
the original score, which stays visible.

Learners can't see their earlier runs. Only staff read them.

## Steps

1. Open the learner's **Courses** tab (see [How to restart a learner's course](restart-a-learners-course.md)).

2. On the **Courses** tab, find the run marked **Earlier run** and select its course name. The
   eye icon beside the name opens the run in a quick view instead. The **Courses** tab lists each
   run of a course on its own, the current run first.

   ![Run 1 of Remote Pilot Certificate (RPC) Multirotor Theory, marked Earlier run, closed 9 Dec 2026, at 70%. The course name is outlined.](../images/educator-read-an-earlier-course-run-02.png){ .screenshot loading=lazy }

   *As Educator: the earlier run carries the dates it started and closed.*

3. Read the **Progress** panel. It shows the **Earlier run** badge, the run number and how the
   run started, then the run's progress, items completed, quizzes passed and last completed item.
   The run's page shows its progress, quiz results and completed items. The **Organisation** box
   in the sidebar shows your organisation's logo and name, here Your Brand.

   ![The earlier run's page. Earlier run, Run 1, 70%, 7 of 10 items, 2 of 4 quizzes passed, with the Quiz results table below.](../images/educator-read-an-earlier-course-run-03.png){ .screenshot loading=lazy }

   *As Educator: Lwazi's figures stay as they were at the restart.*

4. Under **Quiz results**, select the arrow beside a quiz's name to list its attempts. This
   example opens **Flight Planning and Human Factors Quiz**, the quiz Lwazi had open.

   ![The Quiz results table. The arrow beside Flight Planning and Human Factors Quiz, 1 attempt, 25%, Failed, is outlined.](../images/educator-read-an-earlier-course-run-04.png){ .screenshot loading=lazy }

   *As Educator: each quiz row shows its attempts, best and latest scores, and the pass mark.*

5. Select the attempt you want to read, here **Attempt 1**.

   ![Flight Planning and Human Factors Quiz expanded. Attempt 1, 25% (1/4), Failed, is outlined.](../images/educator-read-an-earlier-course-run-05.png){ .screenshot loading=lazy }

   *As Educator: every attempt from the run is listed under its quiz.*

6. In the quick view, select the **Open full page** icon, an arrow leaving a box, beside
   **Close**. The quick view gives the attempt's result, score, percentage, pass mark and start
   and finish times.

   ![The attempt's quick view: Failed, 1/4, 25%, pass mark 70%. The Open full page icon is outlined.](../images/educator-read-an-earlier-course-run-06.png){ .screenshot loading=lazy }

   *As Educator: the quick view sums up the attempt.*

7. Read the **Summary**. It gives the start and finish times and the **Completion reason**. This
   attempt reads **Course restarted**: Lwazi had it open when Riaan restarted the course, so it
   was marked with the answers he had saved. Below, the **Paper** shows each question with the
   learner's answer and the correct one. Without the **Question bank viewer** role, it says
   question detail is hidden; [How to give access to quiz questions](give-access-to-quiz-questions.md)
   says who can give it. [How to review a quiz attempt](review-a-quiz-attempt.md) says what each
   part of the page shows.

   ![Flight Planning and Human Factors Quiz, attempt 1: 1/4, Failed. The Completion reason, Course restarted, is outlined.](../images/educator-read-an-earlier-course-run-07.png){ .screenshot loading=lazy }

   *As Educator: this attempt was open at the restart, so it ended with Course restarted.*

## Result

You have read Lwazi Mkhize's earlier run as it stood at the restart: 70%, with two quizzes passed
and an open quiz closed with **Course restarted**. Its figures and attempts stay readable and
can't be changed.

## Related pages

- [How to restart a learner's course](restart-a-learners-course.md)
- [How to follow a learner's progress](follow-a-learners-progress.md)
- [How to review a quiz attempt](review-a-quiz-attempt.md)
- [About quiz attempt records](../reference/about-quiz-attempt-records.md)
- [About learner progress and at-risk flags](../reference/about-learner-progress-and-at-risk-flags.md)
