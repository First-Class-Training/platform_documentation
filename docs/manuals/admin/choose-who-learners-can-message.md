---
flow: configure-messaging
audience: admin
part: 1 of 2
url_paths:
  - /admin/
  - /admin/freedom_ls_messaging_policy/
  - /admin/freedom_ls_messaging_policy/sitemessagingconfig/
  - /admin/freedom_ls_messaging_policy/sitemessagingconfig/add/
  - /admin/freedom_ls_messaging_policy/cohortmessagingconfig/add/
  - /admin/freedom_ls_messaging_policy/learnermessagingconfig/add/
source_files:
  - config/urls.py
  - config/settings_base.py
  - templates/admin/index.html
  - apps/admin_dashboard/templates/admin_dashboard/dashboard.html
  - submodules/Freedom-LS/freedom_ls/messaging_policy/admin.py
  - submodules/Freedom-LS/freedom_ls/messaging_policy/forms.py
  - submodules/Freedom-LS/freedom_ls/messaging_policy/models.py
  - submodules/Freedom-LS/freedom_ls/messaging_policy/config.py
  - submodules/Freedom-LS/freedom_ls/messaging_policy/resolver.py
  - submodules/Freedom-LS/freedom_ls/messaging_policy/policy.py
  - submodules/Freedom-LS/freedom_ls/learner_management/admin_forms.py
  - submodules/Freedom-LS/freedom_ls/site_aware_models/admin.py
captured: 4b1217dc
upstream_flow: configure-messaging
---

# How to choose who learners can message

Decide who learners can start a conversation with: their educators, the other learners in their
cohort, or the other learners on their course. You can set this for the whole site, then give one
cohort or one learner a different setting. The example follows Lindiwe Khumalo, the site's
administrator. She stops learners across the site from writing to educators, opens it again for
the cohort **RPC (MR) Intake March 2027**, and closes it for one learner in that cohort.

Part 1 of 2. Next: [How to start a conversation](../learner/start-a-conversation.md).

## Who this is for

Administrator

## What the settings mean

These settings decide one thing: who a learner can start a conversation with. They never stop an
educator from messaging a learner, and a learner can always reply to a message they get.

| Setting | When it is **Open**, a learner can start a conversation with |
| --- | --- |
| **Learner to educator** | Their educators who hold one of the **Offered educator roles** |
| **Learner to cohort peer** | Other learners in the same cohort |
| **Learner to course peer** | Other learners registered for the same course |

Each setting takes one of three values:

- **Open** allows it.
- **Closed** stops it. The learner can still reply to people who message them.
- **Inherit** makes no decision here. The next level up decides.

A learner's own setting beats their cohort's, and a cohort's beats the site's. When every level says
**Inherit**, **Learner to educator** is **Open** and both peer settings are **Closed**.
[About messaging settings](../reference/about-messaging-settings.md) explains every level and how
they combine.

**Offered educator roles** is set for the site only. It decides which educators learners see as
people to write to, when **Learner to educator** is open.

| Choice | Effect |
| --- | --- |
| **Use the settings default** | Learners are offered their **Cohort admin** only |
| One or more roles ticked | Learners are offered their educators who hold any ticked role |
| Nothing ticked | Learners are offered no educators, even where **Learner to educator** is open |

Tick a role when the people who hold it should take questions from learners. You cannot tick
**Use the settings default** together with a role.
[About educator roles](../reference/about-educator-roles.md) says what each role is.

## Set it for the whole site

1. Open the **Site administration** page (see [How to open the Admin Panel](open-the-admin-panel.md)).

2. On the **Site administration** page, scroll down to **Messaging policy** and select **Site
   messaging configs**. The **Site messaging configs** page lists the site's own messaging
   settings.

   ![The Messaging policy group on the Site administration page. Site messaging configs is outlined.](../images/admin-choose-who-learners-can-message-02.png){ .screenshot loading=lazy }

   *As Administrator: Messaging policy lists one page for each level you can set, each with a plus icon that adds a row.*

3. On the **Site messaging configs** page, select **Add site messaging config**.

   ![The empty Site messaging configs page. The Add site messaging config button is outlined.](../images/admin-choose-who-learners-can-message-03.png){ .screenshot loading=lazy }

   *As Administrator: the list stays empty until the site has its own messaging settings.*

4. On the **Add site messaging config** page, choose a value for each of the three settings. This
   example chooses **Closed** for **Learner to educator**, so no learner can start a conversation
   with an educator unless a cohort or learner setting opens it. It leaves the two peer settings on
   **Inherit**.

   ![The site messaging form. Learner to educator is set to Closed and outlined. The two peer settings are on Inherit.](../images/admin-choose-who-learners-can-message-04.png){ .screenshot loading=lazy }

   *As Administrator: each setting starts on Inherit. The line under it says Inherit uses the next level up.*

5. Under **Offered educator roles**, choose which educators learners are offered. To pick roles
   yourself, clear **Use the settings default**, then tick each role. This example ticks **Cohort
   admin** and **Cohort viewer**, so learners can write to the tutors who hold either role.

   ![The Offered educator roles checkboxes, outlined. Use the settings default is cleared, and Cohort admin and Cohort viewer are ticked.](../images/admin-choose-who-learners-can-message-05.png){ .screenshot loading=lazy }

   *As Administrator: the list holds every role on the site that can see learners.*

6. Select **Save**. The **Site messaging configs** page shows the new row.

   ![The Site messaging configs list with one outlined row: Messaging config for First Class, Closed, Inherit, Inherit.](../images/admin-choose-who-learners-can-message-06.png){ .screenshot loading=lazy }

   *As Administrator: the row shows the site's value for each of the three settings.*

## Set it for one cohort

7. At the top left of the page, select **Messaging policy**, then select the plus icon at the right
   of **Cohort messaging configs**. The **Messaging policy administration** page lists every level
   you can set.

   ![The Messaging policy administration page. The plus icon beside Cohort messaging configs is outlined.](../images/admin-choose-who-learners-can-message-07.png){ .screenshot loading=lazy }

   *As Administrator: select a level's name to see its rows, or its plus icon to add one.*

8. On the **Add cohort messaging config** page, choose a value for each setting and choose the
   cohort in **Cohort**. Then select **Save**. This example chooses **Open** for **Learner to
   educator** and the cohort **RPC (MR) Intake March 2027**. Its learners can now write to their
   cohort admins and cohort viewers, although the site is closed.

   ![The cohort messaging form, outlined. Learner to educator is Open, the peer settings are on Inherit, and Cohort is RPC (MR) Intake March 2027.](../images/admin-choose-who-learners-can-message-08.png){ .screenshot loading=lazy }

   *As Administrator: a cohort's setting beats the site's for every learner in that cohort.*

## Set it for one learner

9. Select **Messaging policy** at the top left, then the plus icon at the right of **Learner
   messaging configs**. Enter the learner's email in **Learner email**, choose a value for each
   setting, and select **Save**. Choose an **Organisation** only when the email belongs to learners
   in more than one organisation. This example enters Tamryn Jacobs's email and chooses **Closed**
   for **Learner to educator**, which beats her cohort's **Open**.

   ![The learner messaging form, outlined. Learner email holds tamryn.jacobs@yourbrand.test, and Learner to educator is Closed.](../images/admin-choose-who-learners-can-message-09.png){ .screenshot loading=lazy }

   *As Administrator: this one learner cannot start a conversation with an educator, while the rest of her cohort can.*

## Result

Each list under **Messaging policy** shows one row for every site, cohort or learner you set, with
its three values. In the example, learners across the site cannot start a conversation with an
educator. Learners in **RPC (MR) Intake March 2027** can write to their cohort admins and cohort
viewers, except Tamryn Jacobs. She can still reply when an educator writes to her.

To hand a decision back to the level above, set the value to **Inherit** or delete the row.

## What happens next

Bongani Mabaso, a learner in the open cohort, starts a conversation with his cohort admin:
[How to start a conversation](../learner/start-a-conversation.md).

## Related pages

- [About messaging settings](../reference/about-messaging-settings.md)
- [About educator roles](../reference/about-educator-roles.md)
- [How to start a conversation](../learner/start-a-conversation.md)
- [How to open the Admin Panel](open-the-admin-panel.md)
