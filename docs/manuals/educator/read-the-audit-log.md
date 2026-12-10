---
flow: read-the-audit-log
audience: educator
url_paths:
  - /educator/organisations/<id>/dashboard
  - /educator/organisations/<id>/audit-log
source_files:
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/audit_log/config.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/audit_log/data_tables.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/audit_log/filters.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/common/request.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/partials/audit_row_detail.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/partials/audit_person.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/data-table-cells/audit_who.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/data-table-cells/audit_what.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/data-table-cells/audit_target.html
  - submodules/Freedom-LS/freedom_ls/audit_log/actions.py
  - submodules/Freedom-LS/freedom_ls/audit_log/models.py
  - submodules/Freedom-LS/freedom_ls/role_based_permissions/roles.py
  - submodules/Freedom-LS/freedom_ls/learner_management/capabilities.py
  - submodules/Freedom-LS/freedom_ls/learner_management/queries.py
captured: 69b1277a
---

# How to read the audit log

Find out who changed something in your organisation, when they did it and why. You open the
organisation's **Audit log**, narrow it to one kind of change, and open an entry to read its
description and the reason the staff member gave. This example follows Riaan Botha, an
organisation admin at Your Brand. He looks up why Sipho Ndlovu moved from the November intake to
the March intake.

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

## What a row shows

| Column or part | What it means |
| --- | --- |
| **When** | The date and time of the change. The newest entry comes first. |
| **Who** | The person who made the change. **System** means First Class made the change itself, with no person behind it, such as a role given when the organisation was set up. |
| **What** | The kind of change, then a short grey summary when the entry has one. |
| **Target** | The learner, cohort, staff member or quiz the change was made to. |
| The arrow at the start of a row | Opens the row's details. A row with no arrow has nothing more to show. |
| **Description** | The whole summary, which the **What** column cuts short. |
| **Reason** | The reason the staff member typed, when the action asked for one. |

[About audit log entries](../reference/about-audit-log-entries.md) lists every kind of entry and
what its row says.

## What the filters mean

**Add filter** offers three filters. You can combine them, and each one you apply shows as a
chip above the table.

| Filter | What it keeps |
| --- | --- |
| **Who** | Entries made by one person, or by **System**. The list holds the people who have made a change in this organisation. |
| **What** | Entries of the kinds you tick. The kinds are grouped under headings such as **Learners**, **Cohort membership** and **Staff and roles**. Type in the search box to find one. |
| **When** | Entries from **Today**, the **Last 7 days**, **Last 30 days**, **Last 90 days** or **Last 12 months**. |

The **×** on a chip removes that filter, and **Clear all** removes every filter.

## Steps

1. Open the educator **Dashboard** (see [How to navigate to the educator interface](navigate-to-the-educator-interface.md)).

2. In the sidebar, under **Administration**, select **Audit log**. Your organisation's logo and
   name sit under **Organisation** at the top of the sidebar: this is where your organisation
   appears. If the sidebar shows no **Audit log**, you need the Organisation admin role (see
   [How to give a staff role](give-a-staff-role.md)).

   ![Riaan's Dashboard for Your Brand, with the Your Brand logo and name at the top of the sidebar. Audit log under Administration is outlined.](../images/educator-read-the-audit-log-02.png){ .screenshot loading=lazy }

   *As Educator: Riaan's Dashboard for Your Brand, with Audit log below Staff.*

3. On the **Audit log** page, select **Add filter** above the table. The **Audit log** page lists
   every change made in your organisation, newest first, 25 to a page. Today's changes fill the
   first page here, so a filter is the quickest way to an older one.

   ![The Audit log for Your Brand: Add filter, outlined, and Export CSV above a table of When, Who, What and Target. The top rows are extra attempts and quiz marks from today.](../images/educator-read-the-audit-log-03.png){ .screenshot loading=lazy }

   *As Educator: Riaan's Audit log opens on today's entries.*

4. Select **What**, then tick the kind of change you want and select **Apply**. This example
   ticks **Learner moved between cohorts**, which keeps only moves.

   ![The Add filter menu open on What, with checkboxes under Cohort membership. Learner moved between cohorts is ticked and outlined.](../images/educator-read-the-audit-log-04.png){ .screenshot loading=lazy }

   *As Educator: Riaan ticks Learner moved between cohorts.*

5. Select the arrow at the start of the row you want to read. The table now holds only the
   entries that match, and the chip **What: Learner moved between cohorts** shows what the list is
   narrowed to. Here one entry is left: on 27 Nov 2026, Naledi Dlamini moved Sipho Ndlovu.

   ![The Audit log filtered to Learner moved between cohorts, with one row: Naledi Dlamini moved Sipho Ndlovu on 27 Nov 2026. The arrow at the start of the row is outlined.](../images/educator-read-the-audit-log-05.png){ .screenshot loading=lazy }

   *As Educator: one move is left after the filter.*

6. Read the row's details. The **Description** names the cohort the learner left and the one
   they joined. The **Reason** is what Naledi typed when she made the move.

   ![The opened row: Description From RPC (MR) Intake November 2026 to RPC (MR) Intake March 2027, and Reason Deferred to the March intake at his request.](../images/educator-read-the-audit-log-06.png){ .screenshot loading=lazy }

   *As Educator: Sipho moved to the March intake at his own request, because of a work contract.*

## Result

You know who made the change, when, what it changed and why. In this example, Riaan sees that
Naledi Dlamini moved Sipho Ndlovu to RPC (MR) Intake March 2027 on 27 Nov 2026, because Sipho
asked to defer while he works on a contract in Limpopo.

## Related pages

- [About audit log entries](../reference/about-audit-log-entries.md)
- [How to navigate to the educator interface](navigate-to-the-educator-interface.md)
- [How to give a staff role](give-a-staff-role.md)
- [About educator roles](../reference/about-educator-roles.md)
