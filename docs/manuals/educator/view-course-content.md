---
flow: view-course-content
audience: educator
url_paths:
  - /educator/organisations/<id>/dashboard
  - /educator/organisations/<id>/courses
  - /educator/organisations/<id>/courses/<id>
  - /educator/organisations/<id>/courses/<id>/__tabs/content
source_files:
  - submodules/Freedom-LS/freedom_ls/educator_interface/urls.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/course/config.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/course/data_tables.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/course/instance_view.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/course/content_preview.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/partials/course_outline_actions.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/common/request.py
  - submodules/Freedom-LS/freedom_ls/role_based_permissions/roles.py
  - submodules/Freedom-LS/freedom_ls/learner_management/capabilities.py
  - submodules/Freedom-LS/freedom_ls/learner_management/queries.py
  - templates/panel_framework/partials/scope_switcher.html
  - apps/project_setup/templatetags/scope_logos.py
captured: 79e8524a
upstream_flow: view-course-content
ends_on: Content
---

# How to view course content

A course's **Content** tab lists everything in the course, part by part: its topics, quizzes and
surveys, in the order learners meet them. Open it when you want to know what a course covers
before you register a cohort for it, or to see where a learner has got to.

The example follows Naledi Dlamini, a cohort admin at an organisation called Your Brand. She opens
the content of **UAS Operations Induction**, a course Your Brand offers.

## Who this is for

Educator.

## Who can do this

| Role | Can do this |
| --- | --- |
| Site admin | Yes |
| Organisation admin | Yes |
| Cohort admin | Yes, hidden courses only through cohorts they hold |
| Cohort viewer | Yes, hidden courses only through cohorts they hold |
| Organisation staff viewer | No |
| Organisation staff and roles viewer | No |
| Question bank viewer | Yes, with another role that opens the Courses page |
| Mark moderator | Yes |

The table shows the standard roles. [About educator roles](../reference/about-educator-roles.md)
says what each role covers.

## Steps

1. Open the educator **Dashboard** (see [How to navigate to the educator interface](navigate-to-the-educator-interface.md)).

2. In the sidebar, select **Courses**. The **Courses** page lists every course you can open in
   your organisation.

   ![The educator Dashboard. Your Brand's logo and name sit under Organisation in the sidebar, and Courses is outlined.](../images/educator-view-course-content-02.png){ .screenshot loading=lazy }

   *As Naledi Dlamini (Educator): the box under **Organisation** shows the logo and name of the organisation you are working in, here Your Brand.*

3. On the **Courses** page, select the course's title. The course's page opens on its
   **Overview** tab, with a **Content** tab beside it.

   ![The Courses page listing four courses. The title UAS Operations Induction is outlined.](../images/educator-view-course-content-03.png){ .screenshot loading=lazy }

   *As Naledi Dlamini (Educator): only the title in each row opens the course.*

4. On the course's page, select the **Content** tab. The **Course content** table lists the
   course's parts, closed, with a **Reference** table of extra reading below it.

   ![The UAS Operations Induction page on its Overview tab. The Content tab beside Overview is outlined.](../images/educator-view-course-content-04.png){ .screenshot loading=lazy }

   *As Naledi Dlamini (Educator): the tabs sit under the course's title.*

5. Under **Course content**, select the arrow beside a part to open it. This example opens
   **Standard Operating Procedures**, the course's second part.

   ![The Course content table with three closed parts. The arrow beside Standard Operating Procedures is outlined.](../images/educator-view-course-content-05.png){ .screenshot loading=lazy }

   *As Naledi Dlamini (Educator): each part is numbered in the order learners take it.*

6. Read the rows inside the part. Each topic and survey has a **Preview** button that shows it
   as learners see it. A quiz row has a greyed-out **Needs permission** button instead.

   **Type** shows **Form** for both quizzes and surveys. The **Needs permission** button tells
   you which forms are quizzes. To preview a quiz, you need the **Question bank viewer** or
   **Mark moderator** role. Ask an organisation admin to give you one (see
   [How to give a staff role](give-a-staff-role.md)).

   ![Standard Operating Procedures open with two topics and the quiz Procedures Check. The greyed-out Needs permission button on Procedures Check is outlined.](../images/educator-view-course-content-06.png){ .screenshot loading=lazy }

   *As Naledi Dlamini (Educator): Pre-flight Inspection and Emergency Procedures preview, the Procedures Check quiz does not.*

## Result

You are on the course's **Content** tab. Every part, topic and quiz in the course is listed in
order, and you can tell which quizzes you may preview.

## Related pages

- [How to navigate to the educator interface](navigate-to-the-educator-interface.md)
- [How to give a staff role](give-a-staff-role.md)
- [How to view quiz questions](view-quiz-questions.md)
- [About educator roles](../reference/about-educator-roles.md)
