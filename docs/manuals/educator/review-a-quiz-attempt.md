---
flow: review-a-quiz-attempt
audience: educator
url_paths:
  - /educator/organisations/<id>/learner-courses/<id>
  - /educator/organisations/<id>/quiz-attempts/<id>/__quick-view
  - /educator/organisations/<id>/quiz-attempts/<id>
source_files:
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/quiz_attempt.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/common/question_detail.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/common/attempt_status.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/quick_views/quiz_attempt.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/panels/quiz_attempt_paper_region.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/partials/quiz_attempt_verdict.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/partials/quiz_attempt_version.html
  - submodules/Freedom-LS/freedom_ls/form_engine/enums.py
  - submodules/Freedom-LS/freedom_ls/form_engine/models.py
  - submodules/Freedom-LS/freedom_ls/role_based_permissions/roles.py
  - submodules/Freedom-LS/freedom_ls/learner_management/capabilities.py
  - submodules/Freedom-LS/freedom_ls/learner_management/queries.py
captured: 44f0194b
upstream_flow: review-a-quiz-attempt
---

# How to review a quiz attempt

Open a learner's quiz attempt on its own page and read it the way the learner sat it: the
result, why it ended, every question they were served with their answer and its mark, and which
version of each question they answered. You would do this when a learner asks why they failed,
or before you talk to a course author about a question.

This example follows Johan Pretorius, a question bank viewer at Your Brand, as he reviews Thabo
Mahlangu's first attempt at the Air Law Mock Exam, which Thabo failed with 60%.

## Who this is for

Educator. Johan holds two roles: **Cohort viewer** on Thabo's cohort, which lets him open
Thabo's attempts, and **Question bank viewer**, which shows him the questions on the **Paper**.

## Who can do this

| Role | Can do this |
| --- | --- |
| Site admin | Yes, without the Paper's questions unless they also hold Question bank viewer |
| Organisation admin | Yes, without the Paper's questions unless they also hold Question bank viewer |
| Cohort admin | Yes, on cohorts they hold, without the Paper's questions unless they also hold Question bank viewer |
| Cohort viewer | Yes, on cohorts they hold, without the Paper's questions unless they also hold Question bank viewer |
| Organisation staff viewer | No |
| Organisation staff and roles viewer | No |
| Question bank viewer | Yes, with another role that opens the **Learners** page |
| Mark moderator | Yes |

The table shows the standard roles. [About educator roles](../reference/about-educator-roles.md)
says what each role covers.

## What the attempt shows

| Part | What it tells you |
| --- | --- |
| **Score**, **Percentage** | The score recorded when the attempt ended. It is never recalculated. |
| **Result** | **Passed** or **Failed**: the recorded percentage against the quiz's pass mark today. **No pass mark** when the quiz has none. |
| **Started**, **Completed** | When the learner started the attempt and when it ended. |
| **Completion reason** | Why the attempt ended, such as **Learner submitted** when the learner selected **Submit**, or **Time ran out** when the quiz's time limit ended it. |
| **Pass mark (current setting)** | The quiz's pass mark as it is set now, which may differ from when the learner sat it. |
| **Paper** | Every page in the order this learner was served it, with their answers and a mark for each question. |

**Pass mark (current setting)** matters because the result follows it. If a course author raises
the pass mark, an attempt that passed can show **Failed**, while its score stays the same.
[About quiz attempt records](../reference/about-quiz-attempt-records.md) lists every completion
reason and everything else an attempt keeps.

Each question in the **Paper** ends with one of these marks:

- **Marked correct** or **Marked incorrect**: the answer is marked against the question's
  correct answers as they are today.
- **Not marked**: the question has no correct answer, such as a written answer.
- **Did not answer**: the learner left the question blank.

Above each question, a version line says which version of the question the learner answered and
when that version was saved. When the version came from a content commit, the line ends with the
commit's short code. Its label reads:

| Label | What it means |
| --- | --- |
| **Version 1 · Current** | The learner answered the question as it reads now. |
| **Version 1 · Superseded (latest is 2)** | The question has been reworded since. The paper still shows the wording the learner answered. |
| **Version 1 · Retired** | The question has been withdrawn from the course. |
| **Version not recorded** | Nothing records which version the learner was given, such as a question left blank on an attempt made before the learning system kept papers. |

## Steps

1. Open the **attempt's quick view** (see [How to open a learner's quiz attempt](open-a-quiz-attempt.md)).

2. At the top of the quick view, select the **Open full page** icon, the square with an arrow
   beside the cross. This example has opened Thabo Mahlangu's **Attempt 1** at the **Air Law
   Mock Exam**.

   ![The quick view of Air Law Mock Exam, attempt 1: Failed, 3/5, 60%. The Open full page icon is outlined.](../images/educator-review-a-quiz-attempt-02.png){ .screenshot loading=lazy }

   *As Educator: the quick view shows the result and times, but not the paper.*

   The attempt's page opens. It shows the score and result at the top, then the **Summary** and
   the **Paper**.

3. At the top of the attempt's page, read the **Score**, **Percentage** and **Result**.

   ![The attempt page for Thabo Mahlangu. The heading, outlined, shows Score 3/5, Percentage 60% and Result Failed.](../images/educator-review-a-quiz-attempt-03.png){ .screenshot loading=lazy }

   *As Educator: Thabo answered 3 of the 5 questions correctly, which is under the pass mark.*

   The sidebar shows Your Brand's logo and name under **Organisation**. This is where your
   organisation appears.

4. In the **Summary**, read when the attempt started and ended, the **Completion reason** and
   the **Pass mark (current setting)**.

   ![The Summary, outlined: started and completed 27 Nov 2026, Completion reason Learner submitted, Pass mark 75%.](../images/educator-review-a-quiz-attempt-04.png){ .screenshot loading=lazy }

   *As Educator: Thabo submitted the attempt himself after 14 minutes, and the pass mark is 75%.*

   **Attempts (current standing)** shows how many attempts the learner has used. See
   [How to give a learner extra quiz attempts](give-extra-quiz-attempts.md) for what to do when
   they have none left.

5. Scroll to **Paper** and read each question: its wording, the learner's answer, the correct
   answer and the mark.

   ![The Paper's page 1. Question 1 is outlined: the learner's answer is also the correct answer, and it is Marked correct.](../images/educator-review-a-quiz-attempt-05.png){ .screenshot loading=lazy }

   *As Educator: Thabo chose the UAS Operator Certificate, the correct answer.*

   The **Paper** shows the pages in the order Thabo was served them. **Learner's answer** marks
   the option he chose, and **Correct answer** marks the right one. Each question also shows its
   ID in small grey type. Quote the ID when you ask a course author about a question.

   Without the **Question bank viewer** role, the **Paper** reads "Question detail is hidden: you
   do not have permission to view questions." Ask an organisation admin to give you the role (see
   [How to give access to quiz questions](give-access-to-quiz-questions.md)).

6. Read the version line above each question. This example reads question 2, which shows
   **Version 1 · Superseded (latest is 2)**.

   ![Question 2 of the Paper. Its version line, outlined, reads Version 1 · Superseded (latest is 2). The learner chose 500 ft; 400 ft is correct.](../images/educator-review-a-quiz-attempt-06.png){ .screenshot loading=lazy }

   *As Educator: the question was reworded after Thabo sat it, so the paper shows the wording he read.*

   A superseded version tells you the question has changed since the learner answered it. Before
   you discuss a wrong answer, check whether the learner was given the earlier wording. Quote the
   commit code on the line when you ask a course author which edit a version came from.

## Result

You have read Thabo's attempt as he sat it. He failed with 3 out of 5 against a 75% pass mark,
and he submitted it himself. He got questions 2 and 4 wrong, and question 2 has been reworded
since he answered it.

Each time you open the paper, the **Audit log** records that you viewed the questions, and the
learner's **History** tab shows that you reviewed their attempt. To return to the learner's
course, select **Back to** and the course name at the top of the page.

## Related pages

- [How to open a learner's quiz attempt](open-a-quiz-attempt.md)
- [About quiz attempt records](../reference/about-quiz-attempt-records.md)
- [How to moderate a quiz mark](moderate-a-quiz-mark.md)
- [How to give a learner extra quiz attempts](give-extra-quiz-attempts.md)
- [About educator roles](../reference/about-educator-roles.md)
