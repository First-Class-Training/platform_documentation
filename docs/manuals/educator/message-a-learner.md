---
flow: message-a-learner
audience: educator
part: 1 of 2
url_paths:
  - /educator/organisations/<id>/dashboard
  - /educator/organisations/<id>/learners
  - /educator/organisations/<id>/learners/<id>
  - /educator/organisations/<id>/learners/<id>/__tabs/messages
source_files:
  - config/urls.py
  - config/settings_base.py
  - templates/partials/header_bar.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/data_tables.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/instance_view.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/messages.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/quick_view.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/messaging.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/panels/learner_messages.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/quick_views/learner.html
  - submodules/Freedom-LS/freedom_ls/comms/messaging_urls.py
  - submodules/Freedom-LS/freedom_ls/comms/messaging_views.py
  - submodules/Freedom-LS/freedom_ls/comms/templates/comms/partials/messages_panel.html
  - submodules/Freedom-LS/freedom_ls/comms/templates/comms/partials/new_message_button.html
  - submodules/Freedom-LS/freedom_ls/comms/templates/comms/partials/thread.html
  - submodules/Freedom-LS/freedom_ls/comms/templates/comms/partials/message_entry.html
  - submodules/Freedom-LS/freedom_ls/comms/templates/comms/partials/composer.html
  - submodules/Freedom-LS/freedom_ls/messaging_policy/policy.py
  - submodules/Freedom-LS/freedom_ls/role_based_permissions/roles.py
  - submodules/Freedom-LS/freedom_ls/learner_management/capabilities.py
  - submodules/Freedom-LS/freedom_ls/learner_management/queries.py
captured: 159fd5d3
upstream_flow: message-a-learner
---

# How to message a learner

Start a conversation with a learner from their **Messages** tab. At the end, your message sits in
the conversation and the learner has it waiting in their messages. Use this to welcome a new
learner, nudge someone who has stalled, or answer a question you heard about elsewhere.

Part 1 of 2. Next: [How to reply to a message](../learner/reply-to-a-message.md).

## Who this is for

Educator. You can message every learner you can see in the educator interface. The site's
messaging settings do not limit you: they only decide who learners can start a conversation with.

## Who can do this

| Role | Can do this |
| --- | --- |
| Site admin | Yes |
| Organisation admin | Yes |
| Cohort admin | Yes, on cohorts they hold |
| Cohort viewer | Yes, on cohorts they hold |
| Organisation staff viewer | No |
| Organisation staff and roles viewer | No |
| Question bank viewer | No |
| Mark moderator | Yes |

The table shows the standard roles. [About educator roles](../reference/about-educator-roles.md)
says what each role covers.

## Ways in

There are three ways to start a conversation. All of them reach the same conversation, so use
whichever is closest.

- **The learner's Messages tab.** Use it when you are already looking at the learner. The steps
  below use this way.
- **The quick view on the Learners page.** Select the eye icon beside a learner's name. The quick
  view has a **Messages** section with a message box and **Send**. Use it for a short message
  without leaving the list.
- **New message in the Messages panel.** Select the speech bubble icon at the top right, then
  **New message**. Use it when you are already in your messages.

You have one conversation with each person. If you have written to the learner before, each way
opens that conversation, with your earlier messages above the message box.

## Steps

This example follows Naledi Dlamini, a cohort admin at Your Brand, welcoming Kagiso
Sithole, a new learner in RPC (MR) Intake March 2027.

1. Open the educator **Dashboard** (see [How to navigate to the educator interface](navigate-to-the-educator-interface.md)).

2. In the sidebar, select **Learners**. The **Organisation** box at the top of the sidebar shows
   your organisation's logo and name: this is where your organisation appears in the educator
   interface.

   ![The educator Dashboard for Your Brand. Learners in the sidebar under Teaching is outlined.](../images/educator-message-a-learner-02.png){ .screenshot loading=lazy }

   *As Educator: Naledi's Dashboard, with Your Brand in the Organisation box and Learners under Teaching.*

3. On the **Learners** page, type part of the learner's name in **Search**. Then select the
   learner's name. The eye icon beside the name opens the quick view instead. The **Learners**
   page lists the learners in the cohorts and organisations you look after.

   ![The Learners page filtered by the search Kagiso. The name Kagiso Sithole is outlined.](../images/educator-message-a-learner-03.png){ .screenshot loading=lazy }

   *As Educator: the search Kagiso narrows the list to Kagiso Sithole, in RPC (MR) Intake March 2027.*

4. On the learner's page, select the **Messages** tab. The learner's page shows their details
   under the tabs **Overview**, **Courses** and **Messages**.

   ![Kagiso Sithole's page with the tabs Overview, Courses and Messages. The Messages tab is outlined.](../images/educator-message-a-learner-04.png){ .screenshot loading=lazy }

   *As Educator: Kagiso Sithole's page opens on Overview, with Messages as the third tab.*

5. Type your message in **Message to** the learner, then select **Send**. You can also press
   Ctrl+Enter to send. The tab reads **No messages with** the learner **yet** until you send the
   first one.

   ![The Messages tab reading No messages with Kagiso Sithole yet. A welcome message is typed and the Send button is outlined.](../images/educator-message-a-learner-05.png){ .screenshot loading=lazy }

   *As Educator: Naledi's welcome to Kagiso, typed and ready to send.*

6. Check that your message shows above the message box. Your messages sit on the right, under
   **You** and the time you sent them. The message box is empty again.

   ![The Messages tab with Naledi's welcome message outlined under the line You, Just now.](../images/educator-message-a-learner-06.png){ .screenshot loading=lazy }

   *As Educator: the welcome message is now the first message in Naledi's conversation with Kagiso.*

## Result

Your message is in the conversation on the learner's **Messages** tab, and the conversation is at
the top of your **Messages** panel. The learner sees a red number on their speech bubble icon
within a few seconds, and can reply even when their settings stop them from starting a
conversation.

When the learner replies, the red number on your own speech bubble icon tells you. See
[How to reply to a learner](reply-to-a-learner.md).

## What happens next

The learner reads your message and replies: [How to reply to a message](../learner/reply-to-a-message.md).

## Related pages

- [How to reply to a message](../learner/reply-to-a-message.md)
- [How to read a learner's conversations](read-a-learners-conversations.md)
- [About educator roles](../reference/about-educator-roles.md)
- [Educator pages](index.md)
