---
flow: inactivity-auto-exit
audience: admin
part: 3 of 3
url_paths:
  - /admin/
  - /admin/freedom_ls_learner_progress/autoexit/
  - /admin/freedom_ls_learner_progress/autoexit/<id>/change/
source_files:
  - templates/admin/index.html
  - apps/admin_dashboard/templates/admin_dashboard/dashboard.html
  - config/urls.py
  - submodules/Freedom-LS/freedom_ls/learner_progress/admin.py
  - submodules/Freedom-LS/freedom_ls/learner_progress/models.py
  - submodules/Freedom-LS/freedom_ls/content_base/enums.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/presence.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/middleware.py
  - submodules/Freedom-LS/freedom_ls/learner_progress/disturbance.py
  - submodules/Freedom-LS/freedom_ls/site_aware_models/admin.py
captured: 981a74ad
upstream_flow: inactivity-auto-exit
---

# How to review automatic exits

Find each time a presence rule took a learner off a page, and read what the record holds. In the
example, Lindiwe Khumalo looks up the exit that brought Ayanda Khoza back to her dashboard from
**Air Law Revision**, in the course **RPC Theory Exam Revision**.

Part 3 of 3. Previous: [How to stay active on a timed page](../learner/stay-active-on-a-timed-page.md).

## Who this is for

Administrator. You need staff access to the Admin Panel.

## What the record shows

A presence rule makes learners keep interacting with a topic or quiz. When a learner stops, the
learning system sends them to their dashboard or signs them out. Each time, it keeps one record.
Nobody can change or delete a record from the admin.

| Field | What it holds |
| --- | --- |
| **Course progress** | The learner and the course |
| **Page** | The page the learner was taken off, after the course or course part that holds it |
| **Last interaction at** | When the learner last clicked, typed, scrolled or moved the pointer on the page |
| **Exited at** | When the rule ran out: the last interaction plus the timeout |
| **Observed at** | When the learning system acted on it |
| **Timeout seconds** | The rule's timeout |
| **Warning seconds** | How long before the end the learner was warned |
| **Exit** | **Dashboard** or **Sign out**: where the rule sent the learner |
| **Trigger** | How the exit was caught. See below |

The trigger tells you whether the learner was there when the time ran out:

- **Page countdown**: the page was still open, and its countdown reached zero.
- **Server check**: the page was closed, or the browser had stopped counting. The server caught
  the exit on the learner's next visit. **Exited at** is still when the rule ran out, and
  **Observed at** is the later visit.

A learner's quiz attempt stays open after an automatic exit, unless the quiz is set to end it. For what the attempt itself keeps,
see [About quiz attempt records](../reference/about-quiz-attempt-records.md).

## Steps

1. Open the **Site administration** page (see [How to open the Admin Panel](open-the-admin-panel.md)).

2. On the **Site administration** page, scroll down to **Learner progress** and select **Auto
   exits**. The **Auto exits** page lists every automatic exit on your site.

   ![The Site administration page scrolled to Learner progress, with Auto exits outlined.](../images/admin-review-automatic-exits-02.png){ .screenshot loading=lazy }

   *As Administrator: Learner progress holds the auto exit records.*

3. On the **Auto exits** page, find the record you need. The newest exits come first. Each row
   shows the learner, the course, the page, when the exit happened, the exit and the trigger.

   ![The Auto exits list of 8 exits. The newest row, Ayanda Khoza's Dashboard exit by Page countdown on Supervised Revision - Air Law Revision, is outlined.](../images/admin-review-automatic-exits-03.png){ .screenshot loading=lazy }

   *As Administrator: each row is one automatic exit. Ayanda's two exits are at the top.*

4. To narrow the list, select **Filters**. Choose an exit, a trigger or a range of dates, then
   select **Apply Filters**. For example, choose **Server check** to see exits caught after the
   learner closed the page.

   ![The Filters panel with By exit, By trigger and By exited at, and the Apply Filters button outlined.](../images/admin-review-automatic-exits-04.png){ .screenshot loading=lazy }

   *As Administrator: filters narrow the list by exit, trigger and date.*

5. Select the learner's email in a row. The record opens, read-only.

   ![Ayanda Khoza's auto exit record, outlined: course progress in Your Brand, page Supervised Revision - Air Law Revision, timeout 150 seconds, warning 60 seconds, exit Dashboard, trigger Page countdown.](../images/admin-review-automatic-exits-05.png){ .screenshot loading=lazy }

   *As Administrator: the record keeps the rule that applied and both times. The course progress names Your Brand, the learner's organisation.*

## Result

You can say when each learner was taken off a page, which rule applied and whether they were
there when it ran out. Select **Close** to go back to the list.

## What happens next

Nothing more is needed. To change a rule, ask the course author. Their part is
[How to set an inactivity rule](../author/set-an-inactivity-rule.md).

## Related pages

- [About quiz attempt records](../reference/about-quiz-attempt-records.md)
- [How to open the Admin Panel](open-the-admin-panel.md)
- [How to choose who learners can message](choose-who-learners-can-message.md)
- [Administrator pages](index.md)
