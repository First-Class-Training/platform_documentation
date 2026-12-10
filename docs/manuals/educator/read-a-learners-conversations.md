---
flow: read-a-learners-conversations
audience: educator
url_paths:
  - /educator/organisations/<id>/dashboard
  - /educator/organisations/<id>/learners
  - /educator/organisations/<id>/learners/<id>
  - /educator/organisations/<id>/learners/<id>/__tabs/messages
source_files:
  - config/urls.py
  - templates/partials/header_bar.html
  - templates/panel_framework/partials/scope_switcher.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/data_tables.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/data_table_panels.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/instance_view.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/messages.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/messaging.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/panels/learner_messages.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/panels/learner_other_conversations.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/modal/conversation_oversight.html
  - submodules/Freedom-LS/freedom_ls/comms/templates/comms/partials/thread.html
  - submodules/Freedom-LS/freedom_ls/comms/templates/comms/partials/thread_older.html
  - submodules/Freedom-LS/freedom_ls/comms/templates/comms/partials/message_entry.html
  - submodules/Freedom-LS/freedom_ls/audit_log/actions.py
  - submodules/Freedom-LS/freedom_ls/role_based_permissions/roles.py
  - submodules/Freedom-LS/freedom_ls/learner_management/capabilities.py
  - submodules/Freedom-LS/freedom_ls/learner_management/queries.py
  - submodules/Freedom-LS/freedom_ls/messaging_policy/policy.py
captured: 8a97f494
upstream_flow: read-a-learners-conversations
---

# How to read a learner's conversations

Read the messages a learner has exchanged with their other educators, from the learner's
**Messages** tab. At the end you have read one whole conversation, and nothing in it has changed.
Use this to check that a learner is getting answers, or to follow up a concern someone raised.

This page follows Riaan Botha, an organisation admin at Your Brand, as he reads the conversation
between the learner Thabo Mahlangu and his instructor Naledi Dlamini.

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

The table shows the standard roles. Staff with other roles see only their own conversation with a
learner. [About educator roles](../reference/about-educator-roles.md) says what each role covers.

## What you can and cannot see

- You see the learner's conversations with the people who are their educators now. A
  conversation with someone who has lost their role over the learner is not listed.
- You read one learner at a time, and you cannot reply in someone else's conversation.
- Each conversation you open is recorded against the learner, with your name and the time.
  [About audit log entries](../reference/about-audit-log-entries.md) says where that record shows.

## Steps

1. Open the educator **Dashboard** (see [How to navigate to the educator interface](navigate-to-the-educator-interface.md)).

2. On the **Dashboard**, select **Learners** in the sidebar. The sidebar's **Organisation** box
   shows your organisation's logo and name: this is where your organisation appears in the
   educator interface.

   ![The educator Dashboard for Your Brand, with Learners in the sidebar outlined.](../images/educator-read-a-learners-conversations-02.png){ .screenshot loading=lazy }

   *As Educator: Riaan sees the Your Brand Dashboard, with Learners under Teaching.*

3. On the **Learners** page, type part of the learner's name in **Search**, then select the
   learner's name. This example searches for **Thabo**. The **Learners** page lists every learner
   in your organisation, with their status, cohorts and course progress. The eye icon beside a
   name opens a quick view instead of the learner's page.

   ![The Learners page searched for Thabo. The name Thabo Mahlangu is outlined in the one row left.](../images/educator-read-a-learners-conversations-03.png){ .screenshot loading=lazy }

   *As Educator: the search leaves one learner, Thabo Mahlangu of RPC (MR) Intake November 2026.*

4. On the learner's page, select the **Messages** tab. The learner's page opens on **Overview**,
   with the tabs **Overview**, **Courses**, **Messages**, **Settings** and **History** under their
   name.

   ![Thabo Mahlangu's learner page on the Overview tab. The Messages tab is outlined.](../images/educator-read-a-learners-conversations-04.png){ .screenshot loading=lazy }

   *As Educator: Riaan opens Thabo Mahlangu's page from the Learners list.*

5. Under **Other educator conversations**, select the conversation you want to read. The
   **Messages** tab shows your own conversation with the learner first. **Other educator
   conversations** sits below it, with one row per educator: their name, the start of the latest
   message and when it was sent. The newest conversation is at the top. The whole row opens the
   conversation. This example selects **Naledi Dlamini**.

   ![The Other educator conversations panel, listing Naledi Dlamini, Ayesha Patel and Pieter van der Merwe. Naledi Dlamini's row is outlined.](../images/educator-read-a-learners-conversations-05.png){ .screenshot loading=lazy }

   *As Educator: Thabo has conversations with three other educators.*

6. Read the conversation. The newest message is at the bottom. To see older messages, select
   **Load earlier messages** at the top. When you have finished, select **Close**. The notice
   above **Close** says you are reading as an organisation admin, and there is no box to write in.

   ![The Conversation with Naledi Dlamini dialog: messages between Thabo Mahlangu and Naledi Dlamini, a Read only notice, and Close outlined.](../images/educator-read-a-learners-conversations-06.png){ .screenshot loading=lazy }

   *As Educator: Thabo asks Naledi to hold 21 January for his skills test.*

## Result

You have read Thabo Mahlangu's conversation with Naledi Dlamini, and nothing in it changed. The
dialog closes, and you are back on Thabo's **Messages** tab.

If **Other educator conversations** is missing, your role does not include reading other
educators' conversations. If it says **No other educator conversations.**, no other current
educator has exchanged messages with this learner.

## Related pages

- [How to message a learner](message-a-learner.md)
- [About educator roles](../reference/about-educator-roles.md)
- [About audit log entries](../reference/about-audit-log-entries.md)
- [How to choose who learners can message](../admin/choose-who-learners-can-message.md)
- [Educator pages](index.md)
