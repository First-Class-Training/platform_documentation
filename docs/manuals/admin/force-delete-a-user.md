---
flow: force-delete-a-user
audience: admin
url_paths:
  - /admin/
  - /admin/freedom_ls_accounts/user/
  - /admin/freedom_ls_accounts/user/<id>/change/
  - /admin/freedom_ls_accounts/user/<id>/force-delete-one/
  - /admin/freedom_ls_accounts/user/force-delete/
  - /admin/freedom_ls_audit_log/auditlogentry/
  - /admin/freedom_ls_audit_log/auditlogentry/<id>/change/
  - /admin/freedom_ls_learner_management/learner/
  - /admin/freedom_ls_learner_management/learner/<id>/change/
  - /admin/freedom_ls_learner_management/learner/force-delete/
source_files:
  - config/urls.py
  - templates/admin/index.html
  - apps/admin_dashboard/admin.py
  - apps/lead_forms/admin.py
  - apps/lead_forms/erasure.py
  - apps/lead_forms/receivers.py
  - submodules/Freedom-LS/freedom_ls/learner_progress/admin.py
  - submodules/Freedom-LS/freedom_ls/learner_progress/force_delete_admin.py
  - submodules/Freedom-LS/freedom_ls/learner_progress/force_delete.py
  - submodules/Freedom-LS/freedom_ls/learner_progress/models.py
  - submodules/Freedom-LS/freedom_ls/learner_progress/templates/admin/learner_progress/force_delete_confirm.html
  - submodules/Freedom-LS/freedom_ls/accounts/admin.py
  - submodules/Freedom-LS/freedom_ls/accounts/config.py
  - submodules/Freedom-LS/freedom_ls/course_applications/admin.py
  - submodules/Freedom-LS/freedom_ls/audit_log/admin.py
  - submodules/Freedom-LS/freedom_ls/audit_log/actions.py
  - submodules/Freedom-LS/freedom_ls/audit_log/models.py
  - submodules/Freedom-LS/freedom_ls/site_aware_models/admin.py
  - submodules/Freedom-LS/freedom_ls/form_engine/models.py
  - apps/qa_helpers/management/commands/qa_manual_force_delete_a_user.py
captured: 33506c09
upstream_flow: force-delete-a-user
---

# How to force delete a user

Erase a person's account and every record that hangs off it, with a reason the audit log keeps.
In the example, Kobus Erasmus, the platform administrator, handles three erasure requests. He
erases Sandile Ndlovu, who is a learner at both Your Brand and Highveld Drone Academy, then Megan
Fraser and Themba Khanye together. Then, after Sandile's account is back, he erases only
Sandile's records at Highveld Drone Academy.

## Who this is for

Administrator. You need to be a superuser. Other staff see no **Force delete** button and no
force delete action.

## Deactivate or force delete

The admin has no ordinary **Delete** for users, for anyone. Records must be kept, so the usual
way to stop someone using the site is to deactivate them. Force delete is for the rare case
where the records themselves must go, such as a person's request to erase their data.

| Choice | What it does | Pick it when |
| --- | --- | --- |
| Deactivate the user | Clear **Is active** on the user's page. They can no longer sign in. Everything they did stays | The person has left, or must lose access |
| Deactivate a learner | On the learner's page in the educator interface. They can no longer use that organisation, but their account can still sign in | They should leave one organisation only |
| Force delete a user | Erases the account and all of its records, in every organisation | The person's records must be erased |
| Force delete a learner | Erases the person's records in one organisation. The account and their other organisations stay | Only one organisation's records must be erased |

Force delete can't be undone.

### What force delete erases

A user force delete erases the account and everything that points at it. That covers each
learner record in every organisation, with its cohort memberships, course registrations and
course progress. It also covers topic progress, quiz attempts with their answers and mark
moderations, extra attempts staff gave them, uploaded files, email addresses and legal consents.

It also erases records that match only the person's email address. The confirmation page lists
these under **Also erased, found by email address**. Two kinds can appear there:

- **Anonymous applicants**: a course application someone made before they had an account.
- **Lead submissions**: an enquiry the person sent through one of the site's forms, such as a
  callback request. A lead linked to the account goes too.

A learner force delete erases that one learner record and its progress, quiz attempts,
answers, mark moderations and extra attempts in that organisation. A quiz answered outside any
course stays with the account, and so do the person's lead submissions.

### What stays

- The audit log. Every entry stays, including the new ones that record the force delete.
- The person's name and email address in those entries, as their label.
- Mark moderations the person made as a mark moderator, on other learners' attempts. Each
  still names them.
- For a learner force delete: the user account and their learner records in other
  organisations.

### When force delete can't run

Some records are kept on purpose and can't be deleted from the admin. When the person has one of
a kind force delete isn't allowed to erase, the page says **Force delete cannot run** and names
it. Nothing is erased. Ask whoever runs your system.

### What the audit log records

Each force delete writes its entries before anything is erased. Each entry holds who did it, when,
the reason and how many of each record went.

- A user force delete writes one **user.deleted** entry, which belongs to no organisation, plus
  one **learner.removed** entry in each organisation the person belonged to.
- A learner force delete writes one **learner.removed** entry in that organisation.

## Force delete one user

1. Open the **Site administration** page (see [How to open the Admin Panel](open-the-admin-panel.md)).

2. On the **Site administration** page, scroll down to the **Accounts** group that lists
   **Users**, and select **Users**. A second **Accounts** group, above it, holds only email
   addresses.

   ![Two Accounts groups on the Site administration page. The lower one lists Legal consents, Site signup policys and Users, and Users is outlined.](../images/admin-force-delete-a-user-02.png){ .screenshot loading=lazy }

   *As Administrator: the lower Accounts group holds the Users page.*

3. On the **Users** page, type part of the person's name or email address in the search box and
   press `Enter`. Kobus searches for `ndlovu` and finds two users.

   ![The Users list filtered to sandile.ndlovu@yourbrand.test and sipho.ndlovu@yourbrand.test. The search box holding ndlovu is outlined.](../images/admin-force-delete-a-user-03.png){ .screenshot loading=lazy }

   *As Administrator: the search matches names and email addresses.*

4. Select the person's email address. Their user page opens. The tick box at the start of the
   row selects the row for an action instead, and **Lead profile** at the end of the row opens
   the person's lead profile.

   ![The filtered Users list with sandile.ndlovu@yourbrand.test outlined.](../images/admin-force-delete-a-user-04.png){ .screenshot loading=lazy }

   *As Administrator: the email address opens the user's page.*

5. On the user's page, select **Force delete** at the top right.

   ![Sandile Ndlovu's user page with History and a red Force delete button at the top right. Force delete is outlined. There is no Delete button.](../images/admin-force-delete-a-user-05.png){ .screenshot loading=lazy }

   *As Administrator: Force delete shows only to superusers.*

6. On the **Force delete users** page, read **What will be deleted**. Each line names a kind of
   record and how many will go. Select a line to list the records.

   ![The Force delete users page for Sandile Ndlovu. What will be deleted is outlined and lists record kinds with counts, such as Learners (2), Course form attempts (2) and Question answers (8).](../images/admin-force-delete-a-user-06.png){ .screenshot loading=lazy }

   *As Administrator: Sandile's two learner records, one in each organisation, go with his account.*

   To keep the records, select **deactivate the user** at the top and clear **Is active**
   instead.

7. In **Reason**, say why the records must go. The reason is kept with every audit entry. Kobus
   enters the reference of Sandile's erasure request.

   ![The Reason box, outlined, holding Erasure request ER-2026-031 from Sandile Ndlovu, received 2 December 2026, above the red Force delete button and Cancel.](../images/admin-force-delete-a-user-07.png){ .screenshot loading=lazy }

   *As Administrator: the reason is required.*

8. Select **Force delete**. The **Users** list opens with the message **Force deleted 1 user.**

   ![The Users list with the message Force deleted 1 user. outlined at the top.](../images/admin-force-delete-a-user-08.png){ .screenshot loading=lazy }

   *As Administrator: Sandile no longer appears in the list.*

## Find the audit entries

9. Open the **Site administration** page again, scroll down to **Audit log** and select **Audit
   log entries**. The newest entries come first. Find the **user.deleted** row for the person,
   and the **learner.removed** row for each of their organisations.

   ![Audit log entries. The top three rows are outlined: learner.removed for Sandile Ndlovu at Highveld Drone Academy, learner.removed at Your Brand, and user.deleted with no organisation, all by Kobus Erasmus.](../images/admin-force-delete-a-user-09.png){ .screenshot loading=lazy }

   *As Administrator: one entry for the account, and one for each organisation.*

10. Select the date in the **user.deleted** row. The entry opens, read-only. It shows the
    **Reason** and, under **Details**, how many of each record went and the person's
    organisations.

    ![The user.deleted entry for Sandile Ndlovu, with the Reason field outlined and Details listing the record counts and the organisations Highveld Drone Academy and Your Brand.](../images/admin-force-delete-a-user-10.png){ .screenshot loading=lazy }

    *As Administrator: the entry keeps the reason and the counts.*

## Force delete several users at once

Use this when one reason covers everyone, such as a batch of erasure requests. You can select up
to 500 users at a time.

11. On the **Users** page, tick the box at the start of each person's row. In the bar at the
    bottom, choose **Force delete selected users**, then select **Run**.

    ![The Users list with Themba Khanye's row ticked and outlined. The bottom bar shows Force delete selected users and Run, outlined, and 2 of 60 selected.](../images/admin-force-delete-a-user-11.png){ .screenshot loading=lazy }

    *As Administrator: Kobus has ticked Megan Fraser, higher up the list, and Themba Khanye.*

12. On the **Force delete users** page, check **What will be deleted** and **Also erased, found
    by email address**. Enter one reason, then select **Force delete**, or select **Cancel** to
    go back.

    ![The confirmation page for two users. Also erased, found by email address, outlined, lists Anonymous applicants (1) and Lead submissions (1).](../images/admin-force-delete-a-user-12.png){ .screenshot loading=lazy }

    *As Administrator: Themba's course application and callback request go too, found by his email address.*

If your own account is among those selected, the page warns you. You are signed out when it goes.

## Force delete a learner in one organisation

13. On the **Site administration** page, scroll down to **Learner management** and select
    **Learners**. Search for the person. They have one row for each organisation. Select the
    email address in the row for the organisation whose records must go.

    ![The Learners list searched for sandile, with two rows for sandile.ndlovu@yourbrand.test, one for Highveld Drone Academy and one for Your Brand. The Highveld Drone Academy email is outlined.](../images/admin-force-delete-a-user-13.png){ .screenshot loading=lazy }

    *As Administrator: each row is one person in one organisation.*

14. On the learner's page, select **Force delete** at the top right.

    ![Sandile Ndlovu's read-only learner page at Highveld Drone Academy, showing email, name, organisation and Is active. The Force delete button is outlined.](../images/admin-force-delete-a-user-14.png){ .screenshot loading=lazy }

    *As Administrator: the learner's page changes nothing else.*

15. On the **Force delete learners** page, read what stays and what goes. Enter a reason and
    select **Force delete**. The **Learners** list opens with the message **Force deleted 1
    learner.**

    ![Force delete learners for Sandile Ndlovu. The line The user account and their learner records in other organisations stay is outlined, above What will be deleted.](../images/admin-force-delete-a-user-15.png){ .screenshot loading=lazy }

    *As Administrator: Sandile's account and his Your Brand records stay.*

## Result

The person's records are gone, and the audit log holds who erased them, when, why and how many of
each. The **Users** or **Learners** list confirms how many were force deleted.

## Related pages

- [About quiz attempt records](../reference/about-quiz-attempt-records.md)
- [About custom roles](../reference/about-custom-roles.md)
- [How to open the Admin Panel](open-the-admin-panel.md)
- [How to review automatic exits](review-automatic-exits.md)
- [How to choose who learners can message](choose-who-learners-can-message.md)
