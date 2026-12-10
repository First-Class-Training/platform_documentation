---
flow: restart-a-learners-course
audience: educator
url_paths:
  - /educator/organisations/<id>/dashboard
  - /educator/organisations/<id>/learners
  - /educator/organisations/<id>/learners/<id>
  - /educator/organisations/<id>/learners/<id>/__tabs/courses
source_files:
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/dashboard/panels.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/config.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/data_tables.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/panels.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/actions.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/data_table_panels.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/learner_course.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/quiz_attempt.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/extra_attempts_actions.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/common/registration_actions.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/common/actions.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/common/request.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/panels/learner_courses.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/panels/learner_course_figures.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/modal/restart_course_confirmation.html
  - submodules/Freedom-LS/freedom_ls/learner_management/learner_actions.py
  - submodules/Freedom-LS/freedom_ls/learner_progress/extra_attempts.py
  - submodules/Freedom-LS/freedom_ls/deadlines/signals.py
  - submodules/Freedom-LS/freedom_ls/role_based_permissions/roles.py
  - submodules/Freedom-LS/freedom_ls/learner_management/capabilities.py
  - submodules/Freedom-LS/freedom_ls/learner_management/queries.py
captured: ca1c97fc
upstream_flow: restart-a-learners-course
ends_on: Courses
---

# How to restart a learner's course

Start a learner on a course again from the beginning, with a reason, and keep the run they had on
record. Use it when a learner has been away so long that their earlier work no longer counts, or
when they need to go through the course again before an exam.

This page follows Riaan Botha, an organisation admin at Your Brand. Lwazi Mkhize is 70% through
**Remote Pilot Certificate (RPC) Multirotor Theory**, but has not worked on it since October.
He wants to go through the theory again before his exam, so Riaan restarts the course for him.

## Who this is for

Educator.

## Who can do this

| Role | Can do this |
| --- | --- |
| Site admin | Yes |
| Organisation admin | Yes |
| Cohort admin | Yes, for learners in cohorts they hold |
| Cohort viewer | No |
| Organisation staff viewer | No |
| Organisation staff and roles viewer | No |
| Question bank viewer | No |
| Mark moderator | No |

The table shows the standard roles. Without one of the roles marked **Yes**, you see no
**Restart course** button. Ask someone who can [give a staff role](give-a-staff-role.md) for one.
[About educator roles](../reference/about-educator-roles.md) says what each role covers.

## What a restart does

A restart closes the learner's current run of the course and opens a new one. A run is one pass
through a course, from registration or restart until it is closed. The learner's page numbers
the runs, such as **Run 1** and **Run 2**.

| | The earlier run | The new run |
| --- | --- | --- |
| Progress | Kept as it was, such as 70% with 7 of 10 items done. | Starts at 0%. The learner must complete every item and pass every quiz again. Nothing from the earlier run counts. |
| Quiz attempts | Every attempt, with its answers and score, stays readable. | Attempt counts start again. |
| Extra quiz attempts | The ones you gave stay on record. You can't give or revoke more there. | Starts with none. Give them again if the learner still needs them. |
| Learning time | Kept. | Starts again. |
| Deadlines | Pauses, extensions and the learner's own deadline changes stay with it. | Deadlines that count days from the start count from the restart. A fixed date stays the same. |

**The earlier run stays readable and can't be changed.**
[How to read a learner's earlier course run](read-an-earlier-course-run.md) says what it keeps.

**A quiz the learner has open is closed.** It is marked with the answers saved so far, and stays
with the earlier run. Its **Completion reason** reads **Course restarted**
([About quiz attempt records](../reference/about-quiz-attempt-records.md)).

**The reason is required.** Only staff can see it. It shows under the new run on the learner's
**Courses** tab, and in the learner's history
([About audit log entries](../reference/about-audit-log-entries.md)).

**A restart can't be undone.** The learner can't return to the earlier run.

The learner is told their course was restarted. When the course comes through a cohort, only
that learner restarts. The cohort and its other learners don't change, and the learner's new run
is their own registration. You can't restart a course for a deactivated learner, or on a
registration that is deactivated.

## Steps

1. Open the educator **Dashboard** (see [How to navigate to the educator interface](navigate-to-the-educator-interface.md)).

2. In the sidebar, select **Learners**. The **Organisation** box at the top of the sidebar shows
   your organisation's logo and name, here Your Brand.

   ![The Your Brand Dashboard. Learners in the sidebar is outlined.](../images/educator-restart-a-learners-course-02.png){ .screenshot loading=lazy }

   *As Educator: the sidebar lists the organisation's sections, under Your Brand's logo.*

3. On the **Learners** page, type the learner's name in **Search**, then select their name. This
   example searches for **Lwazi**. The eye icon beside the name opens the learner's quick view
   instead. The **Learners** page lists each learner with their status, cohorts and courses.

   ![The Learners page searched for Lwazi. Lwazi Mkhize's name is outlined. His row shows a course at 70%.](../images/educator-restart-a-learners-course-03.png){ .screenshot loading=lazy }

   *As Educator: Lwazi Mkhize's row shows he is 70% through his course, with no activity recently.*

4. On the learner's page, select the **Courses** tab. The learner's page opens on its
   **Overview** tab, with the tabs under their name.

   ![Lwazi Mkhize's page on the Overview tab. The Courses tab is outlined.](../images/educator-restart-a-learners-course-04.png){ .screenshot loading=lazy }

   *As Educator: the tabs sit under the learner's name.*

5. On the **Courses** tab, find the course and select **Restart course**. The **Courses** tab
   lists each course the learner is registered for, with its status and progress.

   ![The Courses tab. Remote Pilot Certificate (RPC) Multirotor Theory is In progress at 70%, 7 of 10 items. Restart course is outlined.](../images/educator-restart-a-learners-course-05.png){ .screenshot loading=lazy }

   *As Educator: Restart course sits under the course's current run.*

6. In the dialog, type a **Reason**, then select **Restart course**. This example types **Back
   after three months away. Starting again before the exam.** The dialog says how far through the
   course the learner is, and what the restart changes. With no reason, the dialog shows **This
   field is required.** and nothing changes.

   ![The restart dialog. Lwazi Mkhize is 70% through. The reason is typed in. Restart course is outlined.](../images/educator-restart-a-learners-course-06.png){ .screenshot loading=lazy }

   *As Educator: the dialog says the run stays readable and the restart can't be undone.*

7. Read the **Courses** tab. The new run comes first, marked **Run 2** and **Staff restart**, with
   your reason, at 0%. The earlier run follows it, marked **Run 1** and **Earlier run**, with the
   dates it started and closed.

   ![The Courses tab after the restart. Run 2, Staff restart, with the reason, at 0%. Run 1, Earlier run, closed 9 Dec 2026, at 70%.](../images/educator-restart-a-learners-course-07.png){ .screenshot loading=lazy }

   *As Educator: both runs of the course sit on the Courses tab, the new run first.*

## Result

Lwazi Mkhize starts **Remote Pilot Certificate (RPC) Multirotor Theory** again from 0%, with no
attempts used and no extra attempts. His earlier run stays on his **Courses** tab, read only, at
70%. The reason shows under the new run.

## What happens next

[How to read a learner's earlier course run](read-an-earlier-course-run.md) shows what the earlier
run still holds, and how to open its quiz attempts.

## Related pages

- [How to read a learner's earlier course run](read-an-earlier-course-run.md)
- [How to follow a learner's progress](follow-a-learners-progress.md)
- [How to give a learner extra quiz attempts](give-extra-quiz-attempts.md)
- [About quiz attempt records](../reference/about-quiz-attempt-records.md)
- [About audit log entries](../reference/about-audit-log-entries.md)
