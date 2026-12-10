---
flow: read-a-learners-history
audience: educator
url_paths:
  - /educator/organisations/<id>/dashboard
  - /educator/organisations/<id>/learners
  - /educator/organisations/<id>/learners/<id>
  - /educator/organisations/<id>/learners/<id>/__tabs/history
source_files:
  - submodules/Freedom-LS/freedom_ls/educator_interface/urls.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/config.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/data_tables.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/instance_view.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/data_table_panels.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/audit_log/data_table_panels.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/audit_log/data_tables.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/common/request.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/partials/audit_row_detail.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/partials/audit_person.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/data-table-cells/audit_who.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/data-table-cells/audit_what.html
  - submodules/Freedom-LS/freedom_ls/audit_log/actions.py
  - submodules/Freedom-LS/freedom_ls/audit_log/models.py
  - submodules/Freedom-LS/freedom_ls/role_based_permissions/roles.py
  - submodules/Freedom-LS/freedom_ls/learner_management/capabilities.py
  - submodules/Freedom-LS/freedom_ls/learner_management/queries.py
captured: cd00696c
---

# How to read a learner's history

Find out who changed what about one learner, when they did it and why. You open the learner's
**History** tab, which lists every change staff or the system made to them, and open an entry to
read the reason. This example follows Riaan Botha, an organisation admin at Your Brand. He looks
up why Sipho Ndlovu's access was paused last week, and whether it is back on.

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

The table shows the standard roles. A learner's history covers every cohort they belong to, so
only someone who can read the whole organisation's audit log sees the tab.
[About educator roles](../reference/about-educator-roles.md) says what each role covers.

## What a row shows

| Column or part | What it means |
| --- | --- |
| **When** | The date and time of the change. The newest entry comes first. |
| **Who** | The person who made the change. **System** means First Class made the change itself, with no person behind it. |
| **What** | The kind of change, then a short grey summary when the entry has one. |
| The arrow at the start of a row | Opens the row's details. A row with no arrow has nothing more to show. |
| **Description** | The whole summary, which the **What** column cuts short. |
| **Reason** | The reason the staff member typed, when the action asked for one. |

The tab has no **Target** column, because every row is about this learner.
[About audit log entries](../reference/about-audit-log-entries.md) lists every kind of entry and
what its row says.

## Steps

1. Open the educator **Dashboard** (see [How to navigate to the educator interface](navigate-to-the-educator-interface.md)).

2. In the sidebar, under **Teaching**, select **Learners**. Your organisation's logo and name sit
   under **Organisation** at the top of the sidebar: this is where your organisation appears.

   ![Riaan's Dashboard for Your Brand, with the Your Brand logo and name at the top of the sidebar. Learners under Teaching is outlined.](../images/educator-read-a-learners-history-02.png){ .screenshot loading=lazy }

   *As Educator: Riaan's Dashboard for Your Brand, with Learners under Teaching.*

3. On the **Learners** page, type the learner's name or email address in **Search**. The
   **Learners** page lists every learner in your organisation. The list narrows as you type. This
   example types **Sipho**, which also finds Nosipho Cele.

   ![The Learners page with Sipho typed in the outlined Search box. Two rows are left: Nosipho Cele and Sipho Ndlovu.](../images/educator-read-a-learners-history-03.png){ .screenshot loading=lazy }

   *As Educator: the search matches first names, last names, full names and email addresses.*

4. Select the learner's name. The eye icon beside the name opens a quick view instead, so select
   the name itself.

   ![The Learners table searched for Sipho. Sipho Ndlovu's name and email address are outlined.](../images/educator-read-a-learners-history-04.png){ .screenshot loading=lazy }

   *As Educator: Riaan selects Sipho Ndlovu.*

5. On the learner's page, select the **History** tab. The learner's page opens on **Overview**,
   with tabs for **Courses**, **Messages**, **Settings** and **History**. If you see no **History**
   tab, you need the Organisation admin role (see [How to give a staff role](give-a-staff-role.md)).

   ![Sipho Ndlovu's page on the Overview tab, with Courses, Messages, Settings and History tabs. History is outlined.](../images/educator-read-a-learners-history-05.png){ .screenshot loading=lazy }

   *As Educator: History is the last tab.*

6. Select the arrow at the start of the row you want to read. The **History** tab lists every
   entry about Sipho, newest first. Read from the bottom up for his story: Riaan added him to the
   November intake, resent his setup email, Naledi Dlamini moved him to the March intake, then
   Riaan deactivated and reactivated him. This example opens **Learner deactivated**.

   ![Sipho's History table with five rows, newest first. The arrow at the start of the Learner deactivated row of 3 Dec 2026 is outlined.](../images/educator-read-a-learners-history-06.png){ .screenshot loading=lazy }

   *As Educator: Setup email resent has no arrow, because it has no details.*

7. Read the row's details. The **Reason** is what Riaan typed when he deactivated Sipho.

   ![The Learner deactivated row opened, with the Reason: Invoice INV-2026-0418 is unpaid after two reminders. Access paused until it is settled.](../images/educator-read-a-learners-history-07.png){ .screenshot loading=lazy }

   *As Educator: Sipho's access was paused over an unpaid invoice.*

8. Select the arrow on the **Learner reactivated** row at the top, and read its **Reason**. Each
   row you open stays open, so you can read entries side by side.

   ![The Learner reactivated row of 9 Dec 2026 opened above the deactivated one, with the Reason: Invoice INV-2026-0418 paid in full. Access restored.](../images/educator-read-a-learners-history-08.png){ .screenshot loading=lazy }

   *As Educator: the invoice was paid and Riaan restored Sipho's access.*

The **History** tab has the same **Add filter** and **Export CSV** controls as the organisation's
**Audit log**. [How to read the audit log](read-the-audit-log.md) explains them.

## Result

You know who changed what about the learner, when, and why. In this example, Riaan sees that he
paused Sipho Ndlovu's access on 3 Dec 2026 over an unpaid invoice, and restored it on 9 Dec 2026
once the invoice was paid.

## Related pages

- [About audit log entries](../reference/about-audit-log-entries.md)
- [How to read the audit log](read-the-audit-log.md)
- [How to deactivate a learner](deactivate-a-learner.md)
- [How to give a staff role](give-a-staff-role.md)
- [About educator roles](../reference/about-educator-roles.md)
