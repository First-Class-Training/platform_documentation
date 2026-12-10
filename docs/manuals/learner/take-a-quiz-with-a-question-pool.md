---
flow: draw-quiz-questions
audience: learner
part: 2 of 2
url_paths:
  - /
  - /courses/<slug>/<id>/
  - /courses/<slug>/<id>/start_form
  - /courses/<slug>/<id>/fill_form/<id>
  - /courses/<slug>/<id>/complete
source_files:
  - templates/partials/header_bar.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/urls.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/views.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/dashboard.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/partials/course_card.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/_course_base.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/course_form.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/_exam_runner_base.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/course_form_page.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/course_form_complete.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/partials/exam_score_ring.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/partials/attempt_decision.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/cotton/player-footer.html
  - submodules/Freedom-LS/freedom_ls/form_engine/templates/form_engine/partials/form_facts.html
  - submodules/Freedom-LS/freedom_ls/form_engine/templates/form_engine/partials/page_children.html
  - submodules/Freedom-LS/freedom_ls/form_engine/templates/form_engine/question.html
  - submodules/Freedom-LS/freedom_ls/form_engine/served_paper.py
  - submodules/Freedom-LS/freedom_ls/form_engine/queries.py
  - submodules/Freedom-LS/freedom_ls/form_engine/models.py
captured: ce0c8d29
upstream_flow: draw-quiz-questions
---

# How to take a quiz with a question pool

Take a quiz that picks its questions from a larger set, so each attempt can ask different
questions. At the end of each attempt you see your score, and a re-sit gives you a new set.

This page follows Ayanda Dube through two sittings of the Meteorology Quiz in RPC Meteorology
Question Bank: a first attempt that does not pass, and a re-sit that does.

Part 2 of 2. Previous: [How to draw quiz questions from a pool](../author/draw-quiz-questions-from-a-pool.md).

## Who this is for

Learner.

## What changes when a quiz draws its questions

The course author decides whether a quiz draws its questions from a pool. You take it the same
way as any other quiz.

- The quiz page shows how many questions your attempt has. That is all you answer. You are not
  marked on questions you were never asked.
- Every attempt has the same number of questions and is scored out of the same total.
- Another learner may get different questions from yours.
- If you leave and come back, your attempt keeps the same questions. A new attempt gets a new
  set, made from the questions you have had least. Questions repeat only once you have had them
  all.
- A passage, such as a weather report, always comes with the questions about it.

## Steps

1. Open your course at its **course page** (see [How to open a course](open-a-course.md)).

2. On the quiz page, check how many questions your attempt has, then select **Start Form**. The
   logo above the course outline is your organisation's, here **Your Brand**.

   ![The Meteorology Quiz page reading 7 questions and 2 pages, with the Start Form button outlined.](../images/learner-take-a-quiz-with-a-question-pool-02.png){ .screenshot loading=lazy }

   *As Learner: the question count is the number in Ayanda's attempt, not the size of the pool.*

3. On the first page, answer each question, then select **Next**. The count at the top right
   shows how many questions you have answered.

   ![Page 1 of 2, Weather Basics, with its three questions outlined and answered. The count reads 3 of 7 answered.](../images/learner-take-a-quiz-with-a-question-pool-03.png){ .screenshot loading=lazy }

   *As Learner: this attempt asks Ayanda three weather questions.*

4. On each page after it, answer the questions, then select **Next**.

   ![Page 2 of 2, Reading METARs, with the O.R. Tambo METAR and its two questions outlined together.](../images/learner-take-a-quiz-with-a-question-pool-04.png){ .screenshot loading=lazy }

   *As Learner: each METAR comes with its own two questions.*

5. On the last page, select **Next**. In the **Ready to submit?** dialog, check that every
   question is answered, then select **Submit**. To change an answer first, select **Go back and
   review**.

   ![Ready to submit dialog showing 7 answered of 7 total questions, with the Submit button outlined.](../images/learner-take-a-quiz-with-a-question-pool-05.png){ .screenshot loading=lazy }

   *As Learner: the total counts only the questions in Ayanda's attempt.*

6. On the result page, read your score. Below it, **Review incorrect answers** lists each
   question you got wrong, with your answer and the correct one.

   ![Result page reading Quiz not passed, You need 50% to pass, with a score of 29% and 2 of 7 correct, above the incorrect answers.](../images/learner-take-a-quiz-with-a-question-pool-06.png){ .screenshot loading=lazy }

   *As Learner: Ayanda's first attempt scores 29%, short of the 50% pass mark.*

## Take the quiz again

You can take the quiz again when you didn't pass, unless the quiz has closed or you have used
all your attempts. A quiz you passed can't be taken again.

7. At the bottom of the result page, select **Retry quiz**. The new attempt opens on its first
   page.

   ![The end of the incorrect answers list, with the Retry quiz button outlined.](../images/learner-take-a-quiz-with-a-question-pool-07.png){ .screenshot loading=lazy }

   *As Learner: Retry quiz starts a new attempt.*

8. Answer the questions on each page, then submit as before. The new attempt draws its own
   questions.

   ![Page 1 of 2 of the new attempt, with three weather questions outlined, none of which the first attempt asked.](../images/learner-take-a-quiz-with-a-question-pool-08.png){ .screenshot loading=lazy }

   *As Learner: the re-sit asks Ayanda the three weather questions the first attempt did not.*

9. On the result page, read your score, then select **Continue** to carry on with the course.

   ![Result page reading Quiz passed! with a score of 100% and 7 of 7 correct, and the Continue button outlined.](../images/learner-take-a-quiz-with-a-question-pool-09.png){ .screenshot loading=lazy }

   *As Learner: the re-sit is scored out of 7, the same as the first attempt.*

## Result

Your answers are marked and the quiz shows as completed in the **Course outline**. Each attempt
is scored out of the same total, whichever questions it drew.

## What happens next

Nothing more is needed from you. The course author's part is
[How to draw quiz questions from a pool](../author/draw-quiz-questions-from-a-pool.md).

## Related pages

- [How to take a shuffled quiz](take-a-shuffled-quiz.md)
- [How to open a course](open-a-course.md)
- [How to continue a course](continue-a-course.md)
- [How to resume a form](resume-a-form.md)
- [Learner pages](index.md)
