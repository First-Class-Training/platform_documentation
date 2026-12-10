---
flow: moderate-a-quiz-mark
audience: educator
url_paths:
  - /educator/organisations/<id>/learner-courses/<id>
  - /educator/organisations/<id>/quiz-attempts/<id>
source_files:
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/learner_course.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/quiz_attempt.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/mark_moderation_action.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/common/actions.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/quick_views/quiz_attempt.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/quick_views/quiz_attempt_question.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/modal/moderate_mark_confirmation.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/panels/quiz_attempt_paper_region.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/partials/quiz_attempt_verdict.html
  - submodules/Freedom-LS/freedom_ls/learner_progress/mark_moderation.py
  - submodules/Freedom-LS/freedom_ls/form_engine/scoring.py
  - submodules/Freedom-LS/freedom_ls/form_engine/models.py
  - submodules/Freedom-LS/freedom_ls/audit_log/actions.py
  - submodules/Freedom-LS/freedom_ls/role_based_permissions/roles.py
  - submodules/Freedom-LS/freedom_ls/learner_management/capabilities.py
  - submodules/Freedom-LS/freedom_ls/learner_management/queries.py
  - submodules/Freedom-LS/freedom_ls/learner_management/role_assignment.py
captured: f86217e5
upstream_flow: moderate-a-quiz-mark
---

# How to moderate a quiz mark

Award the mark for one question in a learner's completed quiz attempt, reverse that change, and
read the question's mark history. You would do this when a question was marked wrongly, for
example because the course notes taught a different answer. The learning system keeps its own
mark beside yours, and every change keeps its reason.

This example follows Pieter van der Merwe, a mark moderator at Your Brand. Chantelle Fourie failed
her first attempt at the Air Law Mock Exam with 3 out of 5, one question short of the 75% pass
mark. Pieter awards her the mark for question 4, then finds the award was a mistake and reverses
it.

## Who this is for

Educator. You need the **Mark moderator** role, which covers every learner and cohort in its
organisation and shows each question's correct answer.

## Who can do this

| Role | Can do this |
| --- | --- |
| Site admin | No |
| Organisation admin | No |
| Cohort admin | No |
| Cohort viewer | No |
| Organisation staff viewer | No |
| Organisation staff and roles viewer | No |
| Question bank viewer | No |
| Mark moderator | Yes |

The table shows the standard roles. An organisation admin can open the attempt but not change a
mark, so an admin who moderates marks needs **Mark moderator** too.
[About educator roles](../reference/about-educator-roles.md) says what each role covers.

## What you can change

You change one question's mark at a time. The system mark (the mark the learning system gave
when the attempt was marked) is never overwritten. Your change becomes the moderated mark, and
it counts wherever the attempt's score or result shows, for the learner and for staff.

| Button | When it shows | What it does |
| --- | --- | --- |
| **Award mark** | The question's mark is now **Marked incorrect**, including a question the learner left blank | Counts the question as correct. The score goes up by one. |
| **Remove mark** | The question's mark is now **Marked correct** | Counts the question as incorrect. The score goes down by one. |

Before you confirm, the dialog shows the learner, the current mark, the current and next quiz
score, and the current and next quiz status (**Passed** or **Failed** against the pass mark). On
a question changed before, it also shows who changed it last and when.

What stays the same, whichever button you choose:

- **Reason.** Every change needs a reason, up to 500 characters. Only staff see it. It shows in
  the question's history and in the **Audit log**.
- **The learner.** The learner is notified only when your change turns a pass into a fail or a
  fail into a pass. They see the new score and a **Moderated** label, but not who changed the
  mark or why. A pass unlocks the course content after the quiz; a fail locks it again.
- **What can't be changed.** A question with no correct answer, such as a written answer, reads
  **Not marked** and has no button. You can't change a mark on your own attempt, or on an
  attempt that is not finished.
- **Undoing a change.** Nothing is deleted. To reverse a change, make the opposite change with a
  reason. The history keeps both, and the attempt keeps its **Moderated** label.

## Open the attempt

1. Open the **attempt's quick view** (see [How to open a learner's quiz attempt](open-a-quiz-attempt.md)).

2. In the quick view, select the **Open full page** icon at the top, the square with an arrow
   beside the cross. This example has opened Chantelle Fourie's **Attempt 1** at the **Air Law
   Mock Exam**.

   ![The quick view of Air Law Mock Exam, attempt 1 for Chantelle Fourie: Failed, 3/5, 60%, pass mark 75%. The Open full page icon is outlined.](../images/educator-moderate-a-quiz-mark-02.png){ .screenshot loading=lazy }

   *As Pieter van der Merwe (Educator): the quick view shows the result and times, but not the paper.*

3. On the attempt's page, read the **Score**, **Percentage** and **Result** at the top. The page
   shows the score and result, then the **Summary** and the **Paper**.

   ![The attempt page for Chantelle Fourie. Score 3/5, Percentage 60% and Result Failed are outlined. Your Brand's logo and name sit in the sidebar.](../images/educator-moderate-a-quiz-mark-03.png){ .screenshot loading=lazy }

   *As Pieter van der Merwe (Educator): Chantelle is one question short of the 75% pass mark.*

   The sidebar shows Your Brand's logo and name under **Organisation**. This is where your
   organisation appears.

## Award a mark

4. Scroll to **Paper** and find the question to change. Select the eye icon after its mark.
   This example opens question 4, where Chantelle chose 5 km and the correct answer is 10 km.

   ![Question 4 of the Paper: 10 km is the correct answer, 5 km is the learner's answer, Marked incorrect. The eye icon after the mark is outlined.](../images/educator-moderate-a-quiz-mark-04.png){ .screenshot loading=lazy }

   *As Pieter van der Merwe (Educator): the eye icon opens the question's mark details.*

5. In the question's quick view, select **Award mark**. Without the **Mark moderator** role, the
   quick view shows the mark and no **Award mark** button. Ask an organisation admin to give you
   the role (see [How to give a staff role](give-a-staff-role.md)).

   ![The Question 4 quick view for Chantelle Fourie: the question, Mark Marked incorrect, and the Award mark button outlined.](../images/educator-moderate-a-quiz-mark-05.png){ .screenshot loading=lazy }

   *As Pieter van der Merwe (Educator): a question nobody has changed shows one mark.*

6. In the **Award the mark for question 4?** dialog, check the next quiz score and status. Type
   your reason in **Reason**, then select **Award mark**. This example gives the reason "This
   intake's study notes gave 5 km."

   ![The Award the mark for question 4 dialog: score 3/5 to 4/5, status Failed to Passed, a reason typed in, and Award mark outlined.](../images/educator-moderate-a-quiz-mark-06.png){ .screenshot loading=lazy }

   *As Pieter van der Merwe (Educator): the dialog says Chantelle will be notified, because her result changes.*

   Selecting **Award mark** with an empty **Reason** shows "This field is required." and changes
   nothing.

7. The attempt's page reloads. Read the new **Score** and **Result**, with the **System score**
   beside them. In the **Summary**, read **System result**.

   ![The attempt with a Moderated label: Score 4/5, Percentage 80%, Result Passed and System score 3/5 outlined. The Summary shows System result Failed.](../images/educator-moderate-a-quiz-mark-07.png){ .screenshot loading=lazy }

   *As Pieter van der Merwe (Educator): Chantelle now passes; the system's 3/5 stays beside the moderated score.*

## Remove a mark or reverse a change

Removing a mark works the same way. Here it reverses the award made above.

8. Under **Paper**, find the question. Its mark now has **Moderated** beside it. Select the eye
   icon after the mark.

   ![Question 4, now Marked correct with a Moderated label. The eye icon after the mark is outlined.](../images/educator-moderate-a-quiz-mark-08.png){ .screenshot loading=lazy }

   *As Pieter van der Merwe (Educator): the Moderated label shows the mark was changed.*

9. In the quick view, select **Remove mark**.

   ![The Question 4 quick view: System mark Marked incorrect, Moderated mark Marked correct, Remove mark outlined, and one History entry.](../images/educator-moderate-a-quiz-mark-09.png){ .screenshot loading=lazy }

   *As Pieter van der Merwe (Educator): a changed question shows both marks and its history.*

10. In the **Remove the mark for question 4?** dialog, type your reason in **Reason**, then
    select **Remove mark**. This example gives the reason "Awarded in error: the course notes
    give 10 km."

    ![The Remove the mark for question 4 dialog: score 4/5 to 3/5, status Passed to Failed, Last moderated by Pieter van der Merwe, and Remove mark outlined.](../images/educator-moderate-a-quiz-mark-10.png){ .screenshot loading=lazy }

    *As Pieter van der Merwe (Educator): the dialog names who changed the mark last, and when.*

## Read a question's mark history

11. Open the question's mark details as in step 8. Read the **History**, newest first.

    ![The Question 4 quick view with its History outlined: Current, Set back to the system mark, then Superseded, Marked correct, each with a name, time and reason.](../images/educator-moderate-a-quiz-mark-11.png){ .screenshot loading=lazy }

    *As Pieter van der Merwe (Educator): the reversal is Current; the award is Superseded.*

    Each entry lists the mark, who changed it, when, and their reason. An entry that matches the
    system mark reads **Set back to the system mark**. Question 4 offers **Award mark** again,
    and keeps its **Moderated** label.

If another mark moderator changes the same question while your dialog is open, your change is
refused with "This mark was changed since you opened it. Reload and try again." Reload the page and
check the history before you try again.

## Result

Chantelle's attempt is back at 3 out of 5 and **Failed**, the same as the system score, and
question 4 keeps both changes in its history. Each change is recorded in the **Audit log** as
**Quiz mark moderated**, with your reason. Chantelle was notified each time her result changed
between passed and failed.

## Related pages

- [How to review a quiz attempt](review-a-quiz-attempt.md)
- [About quiz attempt records](../reference/about-quiz-attempt-records.md)
- [About educator roles](../reference/about-educator-roles.md)
- [How to open a learner's quiz attempt](open-a-quiz-attempt.md)
- [How to give a staff role](give-a-staff-role.md)
