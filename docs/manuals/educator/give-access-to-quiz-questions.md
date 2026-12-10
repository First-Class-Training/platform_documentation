---
flow: question-bank-access
audience: educator
part: 1 of 2
url_paths:
  - /educator/organisations/<id>/dashboard
  - /educator/organisations/<id>/staff
source_files:
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/staff/config.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/staff/data_tables.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/staff/actions.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/modal/add_staff_member.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/course/content_preview.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/common/question_detail.py
  - submodules/Freedom-LS/freedom_ls/learner_management/role_assignment.py
  - submodules/Freedom-LS/freedom_ls/learner_management/capabilities.py
  - submodules/Freedom-LS/freedom_ls/learner_management/queries.py
  - submodules/Freedom-LS/freedom_ls/role_based_permissions/roles.py
  - submodules/Freedom-LS/freedom_ls/audit_log/actions.py
  - submodules/Freedom-LS/docs/product/security-and-data-handling.md
  - templates/panel_framework/partials/scope_switcher.html
  - apps/project_setup/templatetags/scope_logos.py
captured: 0f007ae6
upstream_flow: question-bank-access
---

# How to give access to quiz questions

Give a staff member the **Question bank viewer** role, so they can read quiz questions, options
and correct answers in the educator interface. Do this when someone needs to see why learners
are getting questions wrong, such as an instructor running a revision class before an exam.

This page follows Riaan Botha, an organisation admin at Your Brand. Ayesha Patel follows the
**RPC (MR) Exam Revision November 2026** cohort as a **Cohort viewer**. She wants to go over the
mock exam questions the cohort got wrong, so Riaan gives her **Question bank viewer**.

Part 1 of 2. Next: [How to view quiz questions](view-quiz-questions.md).

## Who this is for

Educator.

## Who can do this

| Role | Can do this |
| --- | --- |
| Site admin | Yes |
| Organisation admin | Yes |
| Cohort admin | No |
| Cohort viewer | No |
| Organisation staff viewer | No |
| Organisation staff and roles viewer | No |
| Question bank viewer | No |
| Mark moderator | No |

The table shows the standard roles. [About educator roles](../reference/about-educator-roles.md)
says what each role covers.

Holding **Organisation admin** does not show you the questions. You see them only if someone
gives you **Question bank viewer** too.

## What the Question bank viewer role allows

Quiz questions, options and correct answers decide whether an assessment is fair. Staff without
**Question bank viewer** still see scores and results, but not the questions behind them. In a
course's content each quiz row shows a greyed-out **Needs permission** button in place of
**Preview**, and a cohort's quiz confusions read "Question detail is hidden: you do not have
permission to view questions."

| What the role does | Detail |
| --- | --- |
| Shows question detail | In course content previews, the quiz confusions on a cohort's **Report** tab, and a learner's quiz attempts. |
| Covers the whole organisation | The dialog shows **Scope: Whole organisation.** There is no cohort to pick. |
| Adds to other roles | It opens no cohorts, learners or courses on its own. The person sees questions only on pages their other roles already let them open. |
| Logs every view | Each time the person opens question detail, the **Audit log** records who, which quizzes and where. |

Whatever you choose, cohort report PDFs never include questions or answers. **Mark moderator**
also shows question detail, alongside changing marks. To give any other role, see
[How to give a staff role](give-a-staff-role.md).

## Steps

1. Open the educator **Dashboard** (see [How to navigate to the educator interface](navigate-to-the-educator-interface.md)).

2. In the sidebar, under **Administration**, select **Staff**. The sidebar's **Organisation** box
   shows the logo and name of the organisation you are working in, here Your Brand.

   ![Riaan's educator Dashboard for Your Brand. Staff in the sidebar under Administration is outlined.](../images/educator-give-access-to-quiz-questions-02.png){ .screenshot loading=lazy }

   *As Educator: Riaan's Dashboard, with Staff and Audit log under Administration.*

3. On the **Staff** page, type the person's name in **Search**. This example types **Ayesha**.
   The **Staff** page lists each staff member, the roles they hold and where each role applies.
   The search leaves only the matching rows.

   ![The Staff page with Ayesha in the search box, outlined. One row is left: Cohort viewer on RPC (A) Intake January 2027, RPC (MR) Exam Revision November 2026 and 2 more.](../images/educator-give-access-to-quiz-questions-03.png){ .screenshot loading=lazy }

   *As Educator: Ayesha's row shows she is a Cohort viewer on four cohorts.*

4. Scroll the table sideways to **Staff member actions**, then select **Add role** on the staff
   member's row. The **Add a role** dialog opens.

   ![Ayesha Patel's row scrolled to the right. Add role under Staff member actions is outlined.](../images/educator-give-access-to-quiz-questions-04.png){ .screenshot loading=lazy }

   *As Educator: Add role sits under Staff member actions, beside Deactivate staff member.*

5. In the dialog, under **Role**, choose **Question bank viewer**. Then select **Next**. The
   **Now** list above the roles shows what the person holds already.

   ![The Add a role for Ayesha Patel dialog. Question bank viewer, with its description, is chosen and outlined.](../images/educator-give-access-to-quiz-questions-05.png){ .screenshot loading=lazy }

   *As Educator: the description says each view of the questions is logged.*

6. Check the **Now** and **After** lists, then select **Confirm**. **After** shows every role the
   person will hold once you confirm.

   ![The Add Ayesha Patel as Question bank viewer dialog. Scope is Whole organisation, and After lists Question bank viewer and Cohort viewer. Confirm is outlined.](../images/educator-give-access-to-quiz-questions-06.png){ .screenshot loading=lazy }

   *As Educator: the dialog repeats the role's description and its scope.*

7. On the **Staff** page, look at the staff member's row again. It now lists **Question bank
   viewer** on the **Whole organisation**, with its own **Deactivate role** button.

   ![Ayesha Patel's row, outlined, lists Question bank viewer on the whole organisation above Cohort viewer.](../images/educator-give-access-to-quiz-questions-07.png){ .screenshot loading=lazy }

   *As Educator: Ayesha now holds Question bank viewer and Cohort viewer.*

## Result

Ayesha Patel can now read quiz questions, options and correct answers on the pages her
**Cohort viewer** role opens. The **Audit log** records the change as **Role assigned**, with
your name.

To take the access away, select **Deactivate role** beside **Question bank viewer** on their
row.

What happens next: Ayesha reads the questions. See
[How to view quiz questions](view-quiz-questions.md).

## Related pages

- [How to view quiz questions](view-quiz-questions.md)
- [How to give a staff role](give-a-staff-role.md)
- [How to view course content](view-course-content.md)
- [About educator roles](../reference/about-educator-roles.md)
