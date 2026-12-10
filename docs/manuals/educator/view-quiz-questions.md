---
flow: question-bank-access
audience: educator
part: 2 of 2
url_paths:
  - /educator/organisations/<id>/courses/<id>/__tabs/content
  - /educator/organisations/<id>/cohorts/<id>/__tabs/report
source_files:
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/course/data_tables.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/course/instance_view.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/course/content_preview.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/partials/course_outline_actions.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/modal/content_preview.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/cohort/data_tables.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/cohort/instance_view.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/cohort/report_panels.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/panels/cohort_report_body_region.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/common/question_detail.py
  - submodules/Freedom-LS/freedom_ls/audit_log/actions.py
  - submodules/Freedom-LS/freedom_ls/learner_management/capabilities.py
  - submodules/Freedom-LS/freedom_ls/learner_management/queries.py
  - submodules/Freedom-LS/freedom_ls/role_based_permissions/roles.py
  - submodules/Freedom-LS/docs/product/security-and-data-handling.md
captured: 0f007ae6
upstream_flow: question-bank-access
---

# How to view quiz questions

Read a quiz's questions with their correct answers, and see which questions a cohort got wrong
and which wrong answers they chose. Use it to plan a revision session, or to check whether a
question is unclear.

This page follows Ayesha Patel, a cohort viewer at Your Brand who now also holds **Question bank
viewer**. She previews the **Air Law Mock Exam** in **RPC (MR) Theory Mock Exams**, then reads
where the **RPC (MR) Exam Revision November 2026** cohort went wrong.

Part 2 of 2. Previous: [How to give access to quiz questions](give-access-to-quiz-questions.md).

## Who this is for

Educator.

## Who can do this

| Role | Can do this |
| --- | --- |
| Site admin | No |
| Organisation admin | No |
| Cohort admin | No |
| Cohort viewer | No |
| Organisation staff viewer | No |
| Organisation staff and roles viewer | No |
| Question bank viewer | Yes, with another role that opens the course content or the cohort's report |
| Mark moderator | Yes |

The table shows the standard roles. [About educator roles](../reference/about-educator-roles.md)
says what each role covers. A superuser sees question detail without a role.

**Question bank viewer** shows questions only on pages your other roles already open. To read a
cohort's report you also need a role that covers the cohort, such as **Cohort viewer**. Without
either role, a quiz row shows a greyed-out **Needs permission** button. Ask an organisation admin
to follow [How to give access to quiz questions](give-access-to-quiz-questions.md).

Each time you open question detail, the **Audit log** records it with your name, so anyone who
can read the log sees what you looked at. [About audit log entries](../reference/about-audit-log-entries.md)
says what each entry records.

## Preview a quiz

1. Open the course's **Content** tab (see [How to view course content](view-course-content.md)).

2. Under **Course content**, select the arrow beside a quiz to show its pages. This example opens
   **Air Law Mock Exam**. The quiz rows show **Preview**, not **Needs permission**. The
   sidebar's **Organisation** box shows the logo and name of your organisation, here Your Brand.

   ![The Content tab of RPC (MR) Theory Mock Exams. Every row has a Preview button. The arrow beside Air Law Mock Exam is outlined.](../images/educator-view-quiz-questions-02.png){ .screenshot loading=lazy }

   *As Educator: Ayesha sees Preview on every quiz row.*

3. On a quiz page's row, select **Preview**. This example previews page 1.1, **Certification and
   operations**. A quiz's own row opens on its settings, and its pages hold the questions.

   ![Air Law Mock Exam opened to show its pages, 1.1 Certification and operations and 1.2 Airspace and emergencies. Preview on 1.1 is outlined.](../images/educator-view-quiz-questions-03.png){ .screenshot loading=lazy }

   *As Educator: the pages inside a quiz are numbered 1.1, 1.2 and so on.*

4. In the preview dialog, read the questions. Each correct option is marked **Correct answer**.
   **Previous** and **Next** step through the course's other items.

   ![The Certification and operations preview. A UAS Operator Certificate (UASOC), marked Correct answer, is outlined. 400 ft is also marked Correct answer.](../images/educator-view-quiz-questions-04.png){ .screenshot loading=lazy }

   *As Educator: the dialog shows the page as learners see it, with the correct answers marked.*

## See which questions a cohort got wrong

5. Open the **RPC (MR) Exam Revision November 2026** cohort's **Report** tab (see [How to open a cohort report](open-a-cohort-report.md)).

6. Scroll to **Quiz confusions across the cohort**. Each quiz lists the questions learners got
   wrong, most-missed first. The correct answer shows in green under the question, and each
   wrong answer chosen shows in red with ×N, the number of learners who chose it. **Got it
   wrong** counts the learners who missed the question on their first attempt, out of those
   who answered it.

   ![Quiz confusions for the Air Law, Meteorology and Flight Planning mock exams. The Q4 row of Air Law Mock Exam, 10 km correct and 5 km chosen by 4 of 8 learners, is outlined.](../images/educator-view-quiz-questions-06.png){ .screenshot loading=lazy }

   *As Educator: four of eight learners thought an RPA must stay 5 km from a licensed aerodrome.*

The cohort report PDF you download from the **Report** tab never includes questions.

## Result

Ayesha has read the Air Law Mock Exam's questions and correct answers, and knows that the
aerodrome distance and the distress call are the questions to go over with her cohort.

With **Question bank viewer**, a learner's quiz attempt also shows its whole **Paper**: each
question, the learner's answer and the correct answer. See
[How to review a quiz attempt](review-a-quiz-attempt.md).

## Related pages

- [How to give access to quiz questions](give-access-to-quiz-questions.md)
- [How to view course content](view-course-content.md)
- [How to open a cohort report](open-a-cohort-report.md)
- [How to review a quiz attempt](review-a-quiz-attempt.md)
- [About educator roles](../reference/about-educator-roles.md)
