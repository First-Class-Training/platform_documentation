---
flow: retire-content
audience: educator
part: 2 of 2
url_paths:
  - /educator/organisations/<id>/dashboard
  - /educator/organisations/<id>/cohorts
  - /educator/organisations/<id>/cohorts/<id>
  - /educator/organisations/<id>/cohorts/<id>/__tabs/report
  - /educator/organisations/<id>/learners
  - /educator/organisations/<id>/learners/<id>
source_files:
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/cohort/instance_view.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/cohort/report_panels.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/panels/cohort_report_body_region.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/common/badges.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/common/question_detail.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/templatetags/educator_tags.py
  - submodules/Freedom-LS/freedom_ls/reports/gather.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/data_tables.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/data-table-cells/learner_courses.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/panels.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/panels/learner_registrations.html
  - submodules/Freedom-LS/freedom_ls/learner_progress/signals.py
  - submodules/Freedom-LS/freedom_ls/role_based_permissions/roles.py
  - submodules/Freedom-LS/freedom_ls/learner_management/capabilities.py
  - submodules/Freedom-LS/freedom_ls/learner_management/queries.py
  - templates/panel_framework/partials/scope_switcher.html
  - apps/project_setup/templatetags/scope_logos.py
captured: f8b96eb9
upstream_flow: retire-content
---

# How to spot retired content

Find the content a course author has retired, in a cohort's report and on a learner's page, and
read what your learners did with it before it went. Use this when a learner or a client asks
about a topic, question or course that is no longer in the course.

The example follows Riaan Botha, an organisation admin at Your Brand. The course author has
retired the **Night Operations Briefing** topic and one question from the **Refresher Quiz** in
**Commercial UAS Operations Refresher**, and the whole **UASOC Operations Manual Workshop 2025**
course. Riaan checks how this shows for the cohort **Commercial Refresher Group 2026**.

Part 2 of 2. Previous: [How to retire course content](../author/retire-course-content.md).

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
| Question bank viewer | Yes, with another role that opens the cohort report |
| Mark moderator | Yes |

The table shows the standard roles. [About educator roles](../reference/about-educator-roles.md)
says what each role covers. Only a Question bank viewer or a Mark moderator sees a retired
question in the report's quiz confusions.

## What Retired means

A course author retires content by taking it out of the course. Learners no longer see it. Every
record your learners made on it stays, and you can still read it. A grey **Retired** badge marks
it wherever it appears.

Retiring changes the numbers in two ways:

- **Completion counts only live content.** A retired topic or quiz drops out of the item count.
  A learner's percentage can rise when the author retires something they had not done.
- **A retired course has no live items.** Every learner shows **0 of 0 items** and **Not
  started** on it, whatever they did. Their last item completed and quiz scores still show.

Registrations stay active. A learner registered on a retired course keeps the registration, but
can't open the course.

The badge also appears on the **Courses** page and on a quiz attempt's paper. See
[How to view course content](view-course-content.md) and
[How to review a quiz attempt](review-a-quiz-attempt.md).

## Check the cohort report

1. Open the cohort's **Report** tab (see [How to open a cohort report](open-a-cohort-report.md)).

2. Under **Summary of learner progress**, find the course's table. Read **Last item completed**
   for a **Retired** badge. The table lists each learner in the cohort with how far they got.

   ![The Commercial UAS Operations Refresher table. Lebo Phiri's last item completed, Night Operations Briefing, is outlined with its Retired badge.](../images/educator-spot-retired-content-02.png){ .screenshot loading=lazy }

   *As Riaan Botha (Educator): Lebo Phiri's last item was the retired topic. Lebo's completion now counts 2 of 4 items, so the topic no longer counts.*

3. Scroll to the next course's table, and look at its heading. A retired course has a
   **Retired** badge after its name, and so does each of its quiz columns.

   ![The UASOC Operations Manual Workshop 2025 table. Its heading, with a Retired badge, is outlined. Every learner shows 0 of 0 items.](../images/educator-spot-retired-content-03.png){ .screenshot loading=lazy }

   *As Riaan Botha (Educator): Kyle Govender still shows 100% Passed on the Workshop Check quiz, though the course counts 0 of 0 items.*

4. Scroll to **Quiz confusions across the cohort**. For each question learners got wrong, it
   shows the answers they chose. A retired question has a **Retired** badge after its wording.

   ![The Quiz confusions across the cohort heading. The line Question detail is hidden: you do not have permission to view questions is outlined.](../images/educator-spot-retired-content-04.png){ .screenshot loading=lazy }

   *As Riaan Botha (Educator): as an organisation admin, Riaan sees that question detail is hidden.*

   Without the Question bank viewer role you see this line instead of the questions. An
   organisation admin can give the role (see
   [How to give access to quiz questions](give-access-to-quiz-questions.md)).

## Check a learner's page

5. In the sidebar, select **Learners**. The **Learners** page lists every learner you can see.

   ![The cohort's Report tab. The Your Brand logo and name sit under Organisation in the sidebar, and Learners is outlined.](../images/educator-spot-retired-content-05.png){ .screenshot loading=lazy }

   *As Riaan Botha (Educator): the box under **Organisation** shows your organisation's logo and name, here Your Brand.*

6. On the **Learners** page, search for the learner, then select their name. This example
   searches for **Kyle** and selects **Kyle Govender**. In the **Courses** column, a retired
   course has a **Retired** badge beside its name. The eye icon beside the name opens a quick
   view instead, and the cohort's name opens the cohort's page.

   ![The Learners page searched for Kyle. Kyle Govender's name is outlined. UASOC Operations Manual Workshop 2025 has a Retired badge and 0%.](../images/educator-spot-retired-content-06.png){ .screenshot loading=lazy }

   *As Riaan Botha (Educator): the retired course shows 0%, because it has no live items left.*

7. On the learner's **Overview** tab, read the **Registrations** panel. A retired course has a
   **Retired** badge beside its **Active** status.

   ![Kyle Govender's Registrations panel listing two courses via Commercial Refresher Group 2026. The Retired badge on the workshop is outlined.](../images/educator-spot-retired-content-07.png){ .screenshot loading=lazy }

   *As Riaan Botha (Educator): the registration stays active, but Kyle can't open the course.*

## Result

Riaan knows which of the cohort's content is retired, and how far each learner got with it
before it went. The records stay as they were, so Riaan can still answer questions about what a
learner did.

To bring retired content back, ask the course author. When it returns, the badge goes. See
[How to retire course content](../author/retire-course-content.md).

## Related pages

- [How to open a cohort report](open-a-cohort-report.md)
- [How to retire course content](../author/retire-course-content.md)
- [How to review a quiz attempt](review-a-quiz-attempt.md)
- [How to give access to quiz questions](give-access-to-quiz-questions.md)
- [About quiz attempt records](../reference/about-quiz-attempt-records.md)
