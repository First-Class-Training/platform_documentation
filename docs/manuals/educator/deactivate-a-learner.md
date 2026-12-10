---
flow: deactivate-a-learner
audience: educator
url_paths:
  - /educator/organisations/<id>/dashboard
  - /educator/organisations/<id>/learners
  - /educator/organisations/<id>/learners/<id>
  - /educator/organisations/<id>/learners/<id>/__tabs/settings
source_files:
  - submodules/Freedom-LS/freedom_ls/educator_interface/scoping.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/config.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/data_tables.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/instance_view.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/panels.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/actions.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/bulk_actions.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/common/actions.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/forms.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/panels/learner_account.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/modal/deactivate_learner_confirmation.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/modal/reactivate_learner_confirmation.html
  - submodules/Freedom-LS/freedom_ls/learner_management/learner_actions.py
  - submodules/Freedom-LS/freedom_ls/role_based_permissions/roles.py
  - submodules/Freedom-LS/freedom_ls/learner_management/capabilities.py
  - submodules/Freedom-LS/freedom_ls/learner_management/queries.py
captured: 355c42e8
upstream_flow: deactivate-a-learner
---

# How to deactivate a learner

Stop a learner's access to your organisation's courses without losing anything they have done,
and give the access back when they return. Use it when a learner pauses their training, or when
several learners leave a cohort at once.

This page follows Riaan Botha, an organisation admin at Your Brand. Gert Steyn, in the
**RPC (MR) Intake November 2026** cohort, is taking a break until March 2027. Riaan deactivates
him, then reactivates him when he returns. Last, Riaan deactivates Craig Williams and Thabo
Mahlangu, who have both left the same cohort, in one go.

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

The table shows the standard roles. Without one of the roles marked **Yes**, you see no
**Deactivate** or **Reactivate**. Ask someone who can [give a staff role](give-a-staff-role.md)
for one. [About educator roles](../reference/about-educator-roles.md) says what each role covers.

## What deactivating does

A deactivated learner loses access to every course they reach through your organisation. That
covers courses they reach through a cohort and courses they are registered on by themselves. The
learner's status shows as **Inactive** across the educator interface.

Deactivating changes the learner's status and nothing else. Everything they had stays in place:

| Kept | What happens to it |
| --- | --- |
| Cohorts | The learner stays a member of each cohort. Their cohorts still show on their page and on the **Learners** page. |
| Course registrations | Each registration, through a cohort or on its own, stays as it was. |
| Progress | Every topic and quiz they completed stays completed. |
| Quiz attempts | Every quiz attempt, with its answers and score, stays on record. |

When you reactivate the learner, their access returns through those same cohorts and
registrations. They pick up where they stopped. You don't need to add them to cohorts or register
them again.

Deactivating affects your organisation only. The learner can still sign in, and keeps any courses
they take through another organisation.

The single-learner dialog asks for an optional **Reason**. Only staff can see it, and it is shown
in the learner's **History** tab. Deactivating several learners at once asks for no reason.
[About record retention](../reference/about-record-retention.md) says how long each kind of record
is kept.

## Deactivate one learner

1. Open the educator **Dashboard** (see [How to navigate to the educator interface](navigate-to-the-educator-interface.md)).

2. On the **Dashboard**, select **Learners** in the sidebar. The sidebar's **Organisation** box
   shows your organisation's logo and name: this is where your organisation appears in the
   educator interface.

   ![The educator Dashboard for Your Brand. Learners in the sidebar is outlined.](../images/educator-deactivate-a-learner-02.png){ .screenshot loading=lazy }

   *As Educator: Riaan sees the Your Brand Dashboard, with Learners under Teaching.*

3. On the **Learners** page, type part of the learner's name in **Search**, then select the
   learner's name. This example searches for **Gert**. The **Learners** page lists each learner
   with their status, cohorts and courses. The eye icon beside a name opens a quick view instead
   of the learner's page.

   ![The Learners page searched for Gert. Gert Steyn's name is outlined in the one row left, which shows Active.](../images/educator-deactivate-a-learner-03.png){ .screenshot loading=lazy }

   *As Educator: Gert Steyn is Active, in RPC (MR) Intake November 2026 and RPC (MR) Exam Revision November 2026.*

4. On the learner's page, select the **Settings** tab. The learner's page opens on its
   **Overview** tab, with the tabs under their name.

   ![Gert Steyn's page on the Overview tab, with his details and cohorts. The Settings tab is outlined.](../images/educator-deactivate-a-learner-04.png){ .screenshot loading=lazy }

   *As Educator: the Details card shows Gert's status as Active.*

5. On the **Settings** tab, in the **Account** card, select **Deactivate**. The **Account** card
   says what deactivating does.

   ![The Settings tab. The Account card says deactivating stops access and keeps progress. Its Deactivate button is outlined.](../images/educator-deactivate-a-learner-05.png){ .screenshot loading=lazy }

   *As Educator: deactivating Gert stops his access to Your Brand's courses.*

6. In the dialog, type a reason if you want one, then select **Deactivate**. This example types
   **Taking a break from training until March 2027.**

   ![The Deactivate Gert Steyn dialog, with a reason typed. The Deactivate button is outlined.](../images/educator-deactivate-a-learner-06.png){ .screenshot loading=lazy }

   *As Educator: the dialog says Gert's cohorts, registrations and progress are kept.*

The learner's page now shows an **Inactive** badge beside their name. The **Account** card offers
**Reactivate** in place of **Deactivate**.

## Reactivate a learner

The **Learners** page hides inactive learners until you add them to the **Status** filter.

7. In the sidebar, select **Learners**. Select the **Status** filter, then choose **Inactive**.
   The **Status** filter shows **Active** and **Pending** learners until you change it.

   ![The Learners page with the Status filter open. Active and Pending are ticked. Inactive is outlined.](../images/educator-deactivate-a-learner-07.png){ .screenshot loading=lazy }

   *As Educator: the Status filter starts on Active and Pending.*

8. Type part of the learner's name in **Search**, then select the learner's name. Their row shows
   **Inactive**, with the cohorts and courses they kept. This example searches for **Gert** again.

   ![The Learners page searched for Gert, with inactive learners shown. Gert Steyn's row shows Inactive. His name is outlined.](../images/educator-deactivate-a-learner-08.png){ .screenshot loading=lazy }

   *As Educator: Gert is Inactive, and keeps both cohorts and his course progress.*

9. On the learner's page, select the **Settings** tab. In the **Account** card, select
   **Reactivate**.

   ![Gert Steyn's Settings tab, with an Inactive badge beside his name. The Account card's Reactivate button is outlined.](../images/educator-deactivate-a-learner-09.png){ .screenshot loading=lazy }

   *As Educator: the Account card says reactivating restores Gert's access.*

10. In the dialog, select **Reactivate**.

    ![The Reactivate Gert Steyn dialog. It says access returns through existing cohorts and registrations. Reactivate is outlined.](../images/educator-deactivate-a-learner-10.png){ .screenshot loading=lazy }

    *As Educator: Gert's access returns through his existing cohorts and registrations.*

The **Inactive** badge goes, and the **Account** card offers **Deactivate** again.

## Deactivate several learners at once

11. On the **Learners** page, select **Add filter**, then **Cohort**, then choose the cohort the
    learners are in. This example chooses **RPC (MR) Intake November 2026**. The list then shows
    only that cohort's learners, so the ones you want sit on one page.

    ![The Learners page with Add filter open on Cohort. RPC (MR) Intake November 2026 is outlined.](../images/educator-deactivate-a-learner-11.png){ .screenshot loading=lazy }

    *As Educator: the Cohort list names each of Your Brand's cohorts.*

12. Tick the box at the start of each learner's row. This example ticks **Craig Williams** and
    **Thabo Mahlangu**. A bar above the table counts the learners you have selected and lists
    what you can do to them.

    ![The Learners table for RPC (MR) Intake November 2026, with Craig Williams and Thabo Mahlangu ticked. The bar says 2 selected.](../images/educator-deactivate-a-learner-12.png){ .screenshot loading=lazy }

    *As Educator: the cohort has 10 learners, and the bar counts 2 selected.*

13. In the bar above the table, select **Deactivate**. To reactivate several learners, show
    inactive learners as in step 7, tick them, and select **Reactivate** instead.

    ![The selection bar with 2 selected. Deactivate is outlined, beside Add to cohort, Reactivate and Register for a course.](../images/educator-deactivate-a-learner-13.png){ .screenshot loading=lazy }

    *As Educator: Deactivate and Reactivate sit side by side in the bar.*

14. In the dialog, select **Deactivate**. A learner who is already inactive is skipped.

    ![The Deactivate 2 learners dialog. It says their cohorts, registrations and progress are kept. Deactivate is outlined.](../images/educator-deactivate-a-learner-14.png){ .screenshot loading=lazy }

    *As Educator: the dialog names how many learners change.*

15. The dialog says how many learners changed. Select **Close**.

    ![The Deactivate dialog saying 2 learners changed. Close is outlined.](../images/educator-deactivate-a-learner-15.png){ .screenshot loading=lazy }

    *As Educator: Craig and Thabo are both deactivated.*

The two learners leave the list, because it shows **Active** and **Pending** learners only. The
count under the table drops from 10 to 8.

## Result

Craig Williams and Thabo Mahlangu have no access to Your Brand's courses, and show as
**Inactive**. Gert Steyn is active again, back where he stopped. Each learner's cohorts, course
registrations, progress and quiz attempts are kept through every change.

## Related pages

- [How to follow a learner's progress](follow-a-learners-progress.md)
- [How to give a staff role](give-a-staff-role.md)
- [About educator roles](../reference/about-educator-roles.md)
- [About audit log entries](../reference/about-audit-log-entries.md)
- [About record retention](../reference/about-record-retention.md)
