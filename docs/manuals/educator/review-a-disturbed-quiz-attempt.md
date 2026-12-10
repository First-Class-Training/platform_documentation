---
flow: quiz-disturbance
audience: educator
part: 3 of 3
url_paths:
  - /educator/organisations/<id>/learners
  - /educator/organisations/<id>/learners/<id>/__tabs/courses
  - /educator/organisations/<id>/learner-courses/<id>
  - /educator/organisations/<id>/quiz-attempts/<id>/__quick-view
  - /educator/organisations/<id>/quiz-attempts/<id>
source_files:
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/learner_course.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/quiz_attempt.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/common/attempt_status.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/common/question_detail.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/panels/learner_courses.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/partials/learner_course_quiz_attempts.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/partials/attempt_status_lines.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/quick_views/quiz_attempt.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/panels/quiz_attempt_paper_region.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/partials/quiz_attempt_version.html
  - submodules/Freedom-LS/freedom_ls/form_engine/templates/form_engine/answers/question.html
  - submodules/Freedom-LS/freedom_ls/base/templates/cotton/datetime.html
  - submodules/Freedom-LS/freedom_ls/form_engine/enums.py
  - submodules/Freedom-LS/freedom_ls/learner_progress/disturbance.py
  - submodules/Freedom-LS/freedom_ls/role_based_permissions/roles.py
  - submodules/Freedom-LS/freedom_ls/learner_management/capabilities.py
  - submodules/Freedom-LS/freedom_ls/learner_management/queries.py
captured: 1d74014c
upstream_flow: quiz-disturbance
---

# How to review a disturbed quiz attempt

Read why a learner's quiz attempt ended when they left it, what made them leave, and when. You
need this when a learner says their attempt ended without them submitting it, or when an
attempt's score looks wrong for the answers on it. This page follows Pieter van der Merwe, a mark
moderator at Your Brand, as he reads Megan Swart's two attempts on RPC Theory Mock Exams.

Part 3 of 3. Previous: [How to leave a timed quiz](../learner/leave-a-timed-quiz.md).

## Who this is for

Educator.

## Who can do this

| Role | Can do this |
| --- | --- |
| Site admin | Yes |
| Organisation admin | Yes |
| Cohort admin | Yes, on cohorts they hold |
| Cohort viewer | Yes, on cohorts they hold |
| Organisation staff viewer | No |
| Organisation staff and roles viewer | No |
| Question bank viewer | Yes, with another role that opens the **Learners** page |
| Mark moderator | Yes |

The table shows the standard roles. [About educator roles](../reference/about-educator-roles.md)
says what each role covers.

## What a disturbed attempt shows

A course author can set a quiz to end an attempt the learner leaves without submitting. See
[How to end a quiz attempt when the learner leaves](../author/set-quiz-disturbance.md). An attempt
ended that way shows three extra rows in its **Summary**:

| Row | What it tells you |
| --- | --- |
| **Completion reason** | **Disturbance: failed** when the attempt was failed with a score of 0. **Disturbance: marked** when the answers saved by then were marked |
| **Triggered by** | **Signed out** when the learner signed out. **No activity (auto exit)** when the inactivity rule took them off the quiz. **Away from the quiz** when they stayed away for longer than the rule's timeout |
| **Disturbed at** | When the learner left. For **Away from the quiz**, that is when the timeout ran out after their last activity |

On a **Disturbance: failed** attempt, the **Paper** still shows the learner's answers and a mark
for each question, under the note "Failed because of a disturbance. These marks are not counted."
The score is 0, whatever the marks say.

Times in the educator interface are in your site's time zone. The learner sees the same times in
their own time zone, so the two can read differently.

## Read a failed attempt

A disturbed attempt is listed like any other, with its score and result.

1. Open the **attempt's quick view** for an attempt the learner left, here Megan Swart's Final Theory Mock Exam, attempt 1 (see [How to open a learner's quiz attempt](open-a-quiz-attempt.md)).

2. In the quick view, select the **Open full page** icon at the top right. The attempt's page
   opens with its **Summary** and **Paper**.

   ![The quick view for Final Theory Mock Exam, attempt 1: Failed, 0/2, 0%, beside Megan Swart's course page. The Open full page icon is outlined.](../images/educator-review-a-disturbed-quiz-attempt-02.png){ .screenshot loading=lazy }

   *As Educator: the quick view shows the result and times, but not why the attempt ended.*

   The Your Brand logo and name at the top of the sidebar are where your organisation appears.

3. On the attempt's page, read **Completion reason**, **Triggered by** and **Disturbed at** in
   the **Summary**.

   ![The Summary, outlined: Completion reason Disturbance: failed, Triggered by Away from the quiz, Disturbed at 7 Dec 2026, 17:08, and 1 of 2 attempts used.](../images/educator-review-a-disturbed-quiz-attempt-03.png){ .screenshot loading=lazy }

   *As Educator: Megan stayed away from the quiz past the timeout, and the attempt failed.*

   A disturbed attempt uses one of the learner's attempts, like a submitted one. On a quiz with
   an attempt limit (the most attempts a learner can submit), the **Summary** also shows the
   attempts used, here **1 of 2 used, 1 left**.

4. Scroll to **Paper**. On a failed attempt, read the note at the top before the marks.

   ![The Paper section. The note Failed because of a disturbance. These marks are not counted. is outlined, above question 1 marked correct.](../images/educator-review-a-disturbed-quiz-attempt-04.png){ .screenshot loading=lazy }

   *As Educator: question 1 is marked correct, but the score stays 0.*

   The label above each question names the version the learner answered; see
   [How to review a quiz attempt](review-a-quiz-attempt.md).

   The questions and answers on the **Paper** show only to holders of the **Question bank
   viewer** role, and to a mark moderator such as Pieter, whose role includes it. To be given
   it, see [How to give a staff role](give-a-staff-role.md).

## Read a marked attempt

5. Open the **attempt's quick view** for an attempt that was marked, here Megan's Air Law Mock Exam, attempt 1 (see [How to open a learner's quiz attempt](open-a-quiz-attempt.md)).

6. In the quick view, select the **Open full page** icon, and read the **Summary**.

   ![The Summary of Air Law Mock Exam, attempt 1, outlined: Completion reason Disturbance: marked, Triggered by Signed out, and Disturbed at 5 Dec 2026, 16:44.](../images/educator-review-a-disturbed-quiz-attempt-06.png){ .screenshot loading=lazy }

   *As Educator: Megan signed out, and her saved answers were marked: 1 of 2, a pass.*

## Result

You can tell an attempt the learner left from one they submitted, see how they left and when,
and tell a failed attempt's uncounted marks from its score.

## Related pages

- [How to open a learner's quiz attempt](open-a-quiz-attempt.md)
- [How to review a quiz attempt](review-a-quiz-attempt.md)
- [About quiz attempt records](../reference/about-quiz-attempt-records.md)
- [About educator roles](../reference/about-educator-roles.md)
- [How to moderate a quiz mark](moderate-a-quiz-mark.md)
