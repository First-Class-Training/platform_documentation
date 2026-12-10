---
flow: configure-messaging
audience: learner
part: 2 of 2
url_paths:
  - /
  - /messages/new/
  - /messages/<id>/
source_files:
  - config/urls.py
  - config/settings_base.py
  - templates/partials/header_bar.html
  - submodules/Freedom-LS/freedom_ls/comms/messaging_urls.py
  - submodules/Freedom-LS/freedom_ls/comms/messaging_views.py
  - submodules/Freedom-LS/freedom_ls/comms/messaging.py
  - submodules/Freedom-LS/freedom_ls/messaging_policy/policy.py
  - submodules/Freedom-LS/freedom_ls/comms/templates/comms/start.html
  - submodules/Freedom-LS/freedom_ls/comms/templates/comms/thread.html
  - submodules/Freedom-LS/freedom_ls/comms/templates/comms/partials/messages_button.html
  - submodules/Freedom-LS/freedom_ls/comms/templates/comms/partials/messages_panel.html
  - submodules/Freedom-LS/freedom_ls/comms/templates/comms/partials/messages_panel_row.html
  - submodules/Freedom-LS/freedom_ls/comms/templates/comms/partials/recipient_picker.html
  - submodules/Freedom-LS/freedom_ls/comms/templates/comms/partials/conversation_list.html
  - submodules/Freedom-LS/freedom_ls/comms/templates/comms/partials/conversation_row.html
  - submodules/Freedom-LS/freedom_ls/comms/templates/comms/partials/new_message_button.html
  - submodules/Freedom-LS/freedom_ls/comms/templates/comms/partials/thread.html
  - submodules/Freedom-LS/freedom_ls/comms/templates/comms/partials/message_entry.html
  - submodules/Freedom-LS/freedom_ls/comms/templates/comms/partials/composer.html
captured: 4b1217dc
upstream_flow: configure-messaging
---

# How to start a conversation

Send a first message to one of your educators, for example to ask for help before a quiz. At the
end, your message sits in a new conversation that your educator can answer. The example follows
Bongani Mabaso, a learner in the cohort **RPC (MR) Intake March 2027**, who writes to his cohort
admin, Naledi Dlamini.

Part 2 of 2. Previous: [How to choose who learners can message](../admin/choose-who-learners-can-message.md).

## Who this is for

Learner

## Steps

1. On any page, select the speech bubble at the top right of the header. The **Messages** panel
   opens.

   ![Bongani's dashboard. The speech bubble in the header, beside his initials BM, is outlined.](../images/learner-start-a-conversation-01.png){ .screenshot loading=lazy }

   *As Learner: the speech bubble shows a number when you have unread messages. The Your Brand logo on the course card is where your organisation appears.*

2. In the **Messages** panel, select **New message**. The **New message** page lists the people
   you can write to.

   ![The Messages panel with Bongani's conversations with Ayesha Patel and Pieter van der Merwe. New message at the top of the panel is outlined.](../images/learner-start-a-conversation-02.png){ .screenshot loading=lazy }

   *As Learner: the panel lists your latest conversations. See all messages opens the full Messages page.*

3. On the **New message** page, select the person you want to write to. To find someone, type
   their name in **To**. This example selects **Naledi Dlamini**.

   ![The New message page listing Naledi Dlamini under Cohort admin and Ayesha Patel under Cohort viewer. Naledi Dlamini's row is outlined.](../images/learner-start-a-conversation-03.png){ .screenshot loading=lazy }

   *As Learner: the list holds only the people your site and cohort let you write to, grouped by their role.*

   Bongani wrote to Pieter van der Merwe before, but Pieter is not listed. Pieter holds a role
   that learners are not offered, so Bongani can reply to him but not start a new conversation.

4. If you have written to this person before, your conversation with them opens. Otherwise the
   page shows their name above an empty message box. Type your message in the box, then select
   **Send**.

   ![The New message page addressed to Naledi Dlamini, with Bongani's question typed in the box. The Send button is outlined.](../images/learner-start-a-conversation-04.png){ .screenshot loading=lazy }

   *As Learner: select Change beside the name to pick someone else. Ctrl+Enter also sends the message.*

## Result

The **Messages** page opens on your new conversation. Your message sits on the right, marked **You
· Just now**, and the conversation is first in your list.

![Bongani's conversation with Naledi Dlamini. His message about the airspace classes is outlined at the top of the conversation.](../images/learner-start-a-conversation-05.png){ .screenshot loading=lazy }

*As Learner: the conversation with Naledi Dlamini moves to the top of the list, marked Just now.*

If **New message** is missing, or the person is not in the list, your site or cohort does not let
you start a conversation with them. You can still reply to anyone who writes to you.

## What happens next

Naledi reads Bongani's message in her own messages and answers it: [How to message a learner](../educator/message-a-learner.md).
When the answer arrives, see [How to reply to a message](reply-to-a-message.md).

## Related pages

- [How to choose who learners can message](../admin/choose-who-learners-can-message.md)
- [How to reply to a message](reply-to-a-message.md)
- [How to open a course](open-a-course.md)
