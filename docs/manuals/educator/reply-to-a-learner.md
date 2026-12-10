---
flow: reply-to-a-learner
audience: educator
url_paths:
  - /educator/organisations/<id>/dashboard
  - /messages/<id>/
source_files:
  - config/urls.py
  - templates/partials/header_bar.html
  - submodules/Freedom-LS/freedom_ls/comms/messaging_urls.py
  - submodules/Freedom-LS/freedom_ls/comms/messaging_views.py
  - submodules/Freedom-LS/freedom_ls/comms/messaging.py
  - submodules/Freedom-LS/freedom_ls/comms/templates/comms/thread.html
  - submodules/Freedom-LS/freedom_ls/comms/templates/comms/partials/messages_button.html
  - submodules/Freedom-LS/freedom_ls/comms/templates/comms/partials/unread_badge.html
  - submodules/Freedom-LS/freedom_ls/comms/templates/comms/partials/messages_panel.html
  - submodules/Freedom-LS/freedom_ls/comms/templates/comms/partials/messages_panel_row.html
  - submodules/Freedom-LS/freedom_ls/comms/templates/comms/partials/conversation_list.html
  - submodules/Freedom-LS/freedom_ls/comms/templates/comms/partials/conversation_row.html
  - submodules/Freedom-LS/freedom_ls/comms/templates/comms/partials/message_entry.html
  - submodules/Freedom-LS/freedom_ls/comms/templates/comms/partials/composer.html
  - submodules/Freedom-LS/freedom_ls/messaging_policy/policy.py
  - submodules/Freedom-LS/freedom_ls/role_based_permissions/roles.py
  - submodules/Freedom-LS/freedom_ls/learner_management/capabilities.py
  - submodules/Freedom-LS/freedom_ls/learner_management/queries.py
captured: da1917af
---

# How to reply to a learner

Open a message a learner has sent you and answer it. At the end, your reply sits in the
conversation under the learner's message, and the conversation no longer counts as unread. Use
this whenever the red number on your speech bubble icon tells you a learner is waiting.

## Who this is for

Educator. You can reply in any conversation a learner has started with you.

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

## Steps

This example follows Naledi Dlamini, a cohort admin at Your Brand. Thabo Mahlangu, a learner in
her cohort, has asked her to hold a skills test date for him.

1. Open the educator **Dashboard** (see [How to navigate to the educator interface](navigate-to-the-educator-interface.md)).

2. At the top right, select the speech bubble icon. The red number on it counts the
   conversations with a message you have not read yet. The **Organisation** box at the top of the
   sidebar shows your organisation's logo and name: this is where your organisation appears in
   the educator interface.

   ![The educator Dashboard for Your Brand. The speech bubble icon with the red number 2 is outlined.](../images/educator-reply-to-a-learner-02.png){ .screenshot loading=lazy }

   *As Educator: Naledi's Dashboard, with Your Brand in the Organisation box and 2 unread conversations.*

3. In the **Messages** panel, select the learner's row. The panel lists your five newest
   conversations, newest first, with the start of the last message in each. A conversation you
   have not read shows its name in bold and the word **Unread**. **See all messages** at the
   bottom opens every conversation.

   ![The Messages panel. Thabo Mahlangu's row, marked Unread and sent 25 minutes ago, is outlined.](../images/educator-reply-to-a-learner-03.png){ .screenshot loading=lazy }

   *As Educator: Thabo's message is the newest, above an unread one from Liezl Coetzee.*

4. On the **Messages** page, read the learner's message at the bottom of the conversation. Type
   your reply in **Message to** the learner, then select **Send**. You can also press Ctrl+Enter
   to send. The **Messages** page lists your conversations on the left and shows the open one on
   the right, oldest message at the top. Opening the conversation marks it as read, so the red
   number drops by one.

   ![The conversation with Thabo Mahlangu. His newest message asks to hold the 21st. A reply is typed and Send is outlined.](../images/educator-reply-to-a-learner-04.png){ .screenshot loading=lazy }

   *As Educator: Naledi's reply to Thabo, typed and ready to send. The red number now reads 1.*

5. Check that your reply shows under the learner's message. Your messages sit on the right,
   under **You** and the time you sent them. The conversation moves to the top of your list.

   ![The conversation with Naledi's reply outlined at the bottom, under the line You, Just now.](../images/educator-reply-to-a-learner-05.png){ .screenshot loading=lazy }

   *As Educator: Naledi's reply is the newest message in her conversation with Thabo.*

## Result

Your reply is in the conversation, and the learner sees a red number on their own speech bubble
icon within a few seconds. Liezl Coetzee's conversation is still marked **Unread**, and the red
number on your icon counts it until you open it too.

To write to a learner who has not written to you, see
[How to message a learner](message-a-learner.md).

## Related pages

- [How to message a learner](message-a-learner.md)
- [How to read a learner's conversations](read-a-learners-conversations.md)
- [About educator roles](../reference/about-educator-roles.md)
- [Educator pages](index.md)
