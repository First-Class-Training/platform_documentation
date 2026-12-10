---
flow: set-a-deadline-policy
audience: admin
url_paths:
  - /admin/
  - /admin/freedom_ls_deadlines/coursedeadlineconfig/
  - /admin/freedom_ls_deadlines/coursedeadlineconfig/add/
  - /admin/freedom_ls_learner_progress/courseprogress/
  - /admin/freedom_ls_learner_progress/courseprogress/<id>/change/
source_files:
  - templates/admin/index.html
  - apps/admin_dashboard/templates/admin_dashboard/dashboard.html
  - config/urls.py
  - config/settings_base.py
  - apps/qa_helpers/management/commands/qa_manual_set_a_deadline_policy.py
  - submodules/Freedom-LS/freedom_ls/deadlines/models.py
  - submodules/Freedom-LS/freedom_ls/deadlines/admin.py
  - submodules/Freedom-LS/freedom_ls/deadlines/config.py
  - submodules/Freedom-LS/freedom_ls/deadlines/policy.py
  - submodules/Freedom-LS/freedom_ls/deadlines/consequences.py
  - submodules/Freedom-LS/freedom_ls/learner_progress/admin.py
  - submodules/Freedom-LS/docs/product/admin-interface.md
  - submodules/Freedom-LS/docs/product/learner-experience.md
captured: 690d071b
upstream_flow: set-a-deadline-policy
---

# How to set a deadline policy

Decide what happens when learners miss a deadline: whether items close, whether course access ends
and how much time they get first. In the example, Lindiwe Khumalo makes items in the course
**UASOC Operations Manual Workshop** close three days after their deadline. She then checks the
policy that Nokuthula Mabena, a learner on that course, now gets.

## Who this is for

Administrator. You need staff access to the Admin Panel, with permission to change deadline
configs.

## Before you start

- [How to open the Admin Panel](open-the-admin-panel.md)

## What a deadline policy does

Course authors set due dates and course time limits in the course content. The deadline policy
decides what a missed deadline leads to. Courses are self-paced: **until you switch something on,
a passed deadline locks nothing and blocks nothing.**

The policy can't be set in the educator interface. It is set here, in the Admin Panel, only.

## What the settings mean

Each switch takes **Inherit**, **On** or **Off**. **Inherit** takes the value from the next level
up (see "Where a policy applies" below).

| Setting | What it does | When nobody sets it |
| --- | --- | --- |
| **Mark overdue** | Shows the **Missed deadline** mark on an item past its deadline. Off, the date still shows, without the mark. | On |
| **Close items** | Closes an incomplete topic or quiz once its deadline and the grace window have passed. | Off |
| **End course access** | Ends the learner's access to the course once its time limit and the grace window have passed. | Off |
| **Grace window** | The time after a deadline before items close or access ends, written as days then hours, minutes and seconds, such as `3 00:00:00` for three days. Empty inherits; `0` means no grace. | No grace |
| **After access ended** | What a learner can still open once their access has ended: **Outline and results** (the outline, their completed items and their results) or **Nothing**. | Outline and results |

**Mark overdue** is the only setting that is on when nobody has set anything. This page leaves out
the form's other settings.

### Progress is never removed

Closing items and ending access keep everything the learner did:

- A completed item never closes, and a completed course never ends.
- A closed quiz with an attempt in progress lets the learner submit the answers they saved. A
  submitted attempt still shows its results, with no retry.
- A closed item doesn't unlock the items after it.
- Progress, attempts and the registration are kept. Nothing in the product restores access once
  it has ended.

## Where a policy applies

You can set a policy at six levels. Each has its own list under **Deadlines** in the Admin Panel:

| Level | List | Applies to |
| --- | --- | --- |
| One learner's course registration | **Learner course registration deadline configs** | One learner, on one course they are registered on by themselves |
| A cohort's course registration | **Cohort course registration deadline configs** | Every learner in a cohort, on one course the cohort is registered on |
| Cohort | **Cohort deadline configs** | Every course a cohort is registered on |
| Organisation | **Organisation deadline configs** | Every learner in the organisation |
| Course | **Course deadline configs** | Everyone on the course |
| Site | **Site deadline configs** | The whole site |

For each setting, the first level in this order that sets a value wins: the registration, then the
cohort, then the organisation, then the course, then the site. A setting left at **Inherit**, or
empty, at every level takes the value in the last column of the table above.

## Steps

1. Open the **Site administration** page (see [How to open the Admin Panel](open-the-admin-panel.md)).

2. Scroll down to **Deadlines** and select the list for the level you want. Lindiwe wants a policy
   for one course, so she selects **Course deadline configs**. The plus icon at the end of a row
   opens that level's add form straight away.

   ![The Deadlines group on Site administration. The Course deadline configs row is outlined.](../images/admin-set-a-deadline-policy-02.png){ .screenshot loading=lazy }

   *As Administrator: each level has its own list.*

3. On the **Course deadline configs** page, select the plus icon at the top right. The list shows
   every course that has a policy of its own. Lindiwe's list has one, for **RPC Annual Refresher:
   Air Law Updates**.

   ![The Course deadline configs list with one row, for RPC Annual Refresher: Air Law Updates. The plus icon at the top right is outlined.](../images/admin-set-a-deadline-policy-03.png){ .screenshot loading=lazy }

   *As Administrator: a course with no config inherits from the site.*

4. Choose the value for each setting, choose the **Course** at the bottom of the form, then select
   **Save**. Lindiwe chooses **On** for **Close items**, types `3 00:00:00` in **Grace window** and
   chooses the course **UASOC Operations Manual Workshop**. She leaves the rest at **Inherit** or
   empty.

   ![The add form. Close items is On, Grace window is 3 00:00:00 and Course is UASOC Operations Manual Workshop, each outlined, with Save outlined at the bottom right.](../images/admin-set-a-deadline-policy-04.png){ .screenshot loading=lazy }

   *As Administrator: each setting carries its own help text.*

5. Check the list. A message confirms the config was added, and the new row shows each setting's
   value.

   ![The Course deadline configs list. The message that the config for UASOC Operations Manual Workshop was added is outlined, and so is its row: Close items On, Grace window 3 days.](../images/admin-set-a-deadline-policy-05.png){ .screenshot loading=lazy }

   *As Administrator: Inherit means the next level up decides.*

6. To see the policy a learner gets, open the sidebar with the panel icon at the top left. Under
   **Learner progress**, select **Course progress records**.

   ![The Admin Panel sidebar open. Course progress records under Learner progress is outlined.](../images/admin-set-a-deadline-policy-06.png){ .screenshot loading=lazy }

   *As Administrator: course progress records are read-only.*

7. Search for the learner's email, then select the learner in their record's row for the course.
   Lindiwe searches for `nokuthula` and selects Nokuthula's record for **UASOC Operations Manual
   Workshop**.

   ![Course progress records searched for nokuthula. The search box and Nokuthula Mabena's row for UASOC Operations Manual Workshop, In progress at 25 percent, are outlined.](../images/admin-set-a-deadline-policy-07.png){ .screenshot loading=lazy }

   *As Administrator: each of the learner's courses has its own record.*

8. Scroll down to **Deadlines** and read **Effective deadline policy**. It gives each setting's
   value and, in brackets, the level that set it: **registration**, **cohort**, **organisation**,
   **course**, **site**, or **settings** when no level did. Each setting appears under its code
   name, such as `close_items` for **Close items** and `grace_window` for **Grace window**.

   ![Effective deadline policy, outlined: Close items On and Grace window 3 days, both set by the course; Mark overdue On and the rest Off or No limit, all from settings.](../images/admin-set-a-deadline-policy-08.png){ .screenshot loading=lazy }

   *As Administrator: Nokuthula's items close three days after their deadline, set by the course.*

## Result

The policy applies at once to every learner it reaches. Their screens show the **Missed deadline**
mark, closed items and ended access as the policy says.

## Related pages

- [How to open the Admin Panel](open-the-admin-panel.md)
- [How to review automatic exits](review-automatic-exits.md)
- [About learner progress and at-risk flags](../reference/about-learner-progress-and-at-risk-flags.md)
- [Administrator pages](index.md)
- [Manual home](../index.md)
