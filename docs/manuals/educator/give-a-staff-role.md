---
flow: give-a-staff-role
audience: educator
url_paths:
  - /educator/organisations/<id>/dashboard
  - /educator/organisations/<id>/staff
source_files:
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/staff/config.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/staff/data_tables.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/staff/actions.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/cohort/instance_view.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/cohort/panels.py
  - submodules/Freedom-LS/freedom_ls/learner_management/role_assignment.py
  - submodules/Freedom-LS/freedom_ls/role_based_permissions/roles.py
  - submodules/Freedom-LS/freedom_ls/learner_management/capabilities.py
  - submodules/Freedom-LS/freedom_ls/learner_management/queries.py
  - submodules/Freedom-LS/freedom_ls/audit_log/actions.py
captured: 91c22209
upstream_flow: give-a-staff-role
---

# How to give a staff role

Give someone already on your staff one more role, so they can see or do more in the educator
interface. Use it when a staff member takes on new work, such as running a cohort they used to
only follow.

This page follows Riaan Botha, an organisation admin at Your Brand. Bianca Smit instructs the
**RPC (MR) Intake March 2027** cohort and can only view it. Riaan makes her **Cohort admin** of
that cohort, so she can manage its learners and course registrations.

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

The table shows the standard roles. A **Cohort admin** can give the two cohort roles on their own
cohorts, from that cohort's **Settings** tab, but cannot open the **Staff** page.

[About educator roles](../reference/about-educator-roles.md) says what each role covers.

## What the roles mean

The **Add a role** dialog lists the standard staff roles you are allowed to give. A role you
cannot give does not appear. A role the person already holds on the whole organisation shows
**Already held**, and you cannot choose it.

| Role | Covers | What it allows |
| --- | --- | --- |
| **Organisation admin** | The whole organisation | Manage the organisation's learners, cohorts and staff. |
| **Organisation staff viewer** | The whole organisation | See who is on the organisation's staff, and change nothing. |
| **Organisation staff and roles viewer** | The whole organisation | See who is on the staff and the roles they hold, and change nothing. |
| **Mark moderator** | The whole organisation | Award or remove the mark for one question in a quiz attempt, and see every learner and cohort. |
| **Cohort admin** | The cohorts you choose | Manage the learners and course registrations in those cohorts. |
| **Cohort viewer** | The cohorts you choose | See the learners and progress in those cohorts, and change nothing. |

- **Covers.** A role on the whole organisation also covers cohorts created later. For **Cohort
  admin** and **Cohort viewer** you tick the cohorts, and the role covers only those, never
  cohorts added later.
- **Question bank viewer** is in the list too. Giving it is its own task: see
  [How to give access to quiz questions](give-access-to-quiz-questions.md).
- **Site admin** is never in the list. It covers the whole site, not one organisation.
- **Only standard roles.** The dialog never lists a role your site has added. See
  [About custom roles](../reference/about-custom-roles.md).
- **Only existing staff.** To give a role to someone not on the **Staff** page yet, select **Add
  staff member** at the top of the page instead.

## Steps

1. Open the educator **Dashboard** (see [How to navigate to the educator interface](navigate-to-the-educator-interface.md)).

2. In the sidebar, under **Administration**, select **Staff**. The sidebar's **Organisation** box
   shows the logo and name of the organisation you are working in, here Your Brand.

   ![The educator Dashboard for Your Brand. Staff in the sidebar under Administration is outlined.](../images/educator-give-a-staff-role-02.png){ .screenshot loading=lazy }

   *As Educator: Riaan's Dashboard, with Staff and Audit log under Administration.*

3. On the **Staff** page, type the person's name in **Search**. This example types **Bianca**.
   The **Staff** page lists each staff member, the roles they hold and where each role applies.
   The search leaves only the matching rows.

   ![The Staff page with Bianca in the search box, outlined. One row is left: Bianca Smit, Cohort viewer on RPC (MR) Intake March 2027.](../images/educator-give-a-staff-role-03.png){ .screenshot loading=lazy }

   *As Educator: Bianca Smit's row shows she is a Cohort viewer on RPC (MR) Intake March 2027.*

4. On the staff member's row, under **Staff member actions**, select **Add role**. The eye icon
   beside their name opens a quick view instead. The **Add a role** dialog opens.

   ![Bianca Smit's row on the Staff page. Add role under Staff member actions is outlined.](../images/educator-give-a-staff-role-04.png){ .screenshot loading=lazy }

   *As Educator: Add role sits under Staff member actions, beside Deactivate staff member.*

5. In the dialog, under **Role**, choose a role. This example chooses **Cohort admin**, which
   lets Bianca manage the learners and course registrations in the cohorts Riaan ticks next. The
   **Now** list above the roles shows what she holds already.

   ![The Add a role for Bianca Smit dialog. Cohort admin, with its description, is chosen and outlined.](../images/educator-give-a-staff-role-05.png){ .screenshot loading=lazy }

   *As Educator: each role has a one-line description under its name.*

6. Under **Cohorts**, tick each cohort the role covers, then select **Next**. This example ticks
   **RPC (MR) Intake March 2027**. The count beside the search box shows how many you ticked.

   ![The Cohorts list in the dialog. RPC (MR) Intake March 2027 is ticked and outlined, and 1 selected shows beside the search box.](../images/educator-give-a-staff-role-06.png){ .screenshot loading=lazy }

   *As Educator: the note under the list says the role covers only the ticked cohorts.*

7. Check the **Now** and **After** lists, then select **Confirm**. **After** shows every role the
   person will hold once you confirm.

   ![The Add Bianca Smit as Cohort admin dialog. After lists Cohort admin and Cohort viewer, both on RPC (MR) Intake March 2027. Confirm is outlined.](../images/educator-give-a-staff-role-07.png){ .screenshot loading=lazy }

   *As Educator: the dialog repeats the role's description and its scope.*

8. On the **Staff** page, look at the staff member's row again. It now lists the role you gave,
   with its own **Deactivate role** and **Change cohorts** buttons.

   ![Bianca Smit's row, outlined, lists Cohort admin and Cohort viewer, each on RPC (MR) Intake March 2027.](../images/educator-give-a-staff-role-08.png){ .screenshot loading=lazy }

   *As Educator: Bianca now holds Cohort admin and Cohort viewer on the March 2027 intake.*

## Result

Bianca Smit is a **Cohort admin** of **RPC (MR) Intake March 2027**, and can manage its learners
and course registrations. The **Audit log** records the change as **Role
assigned**, with your name.

## Related pages

- [How to navigate to the educator interface](navigate-to-the-educator-interface.md)
- [How to give access to quiz questions](give-access-to-quiz-questions.md)
- [About educator roles](../reference/about-educator-roles.md)
- [About custom roles](../reference/about-custom-roles.md)
