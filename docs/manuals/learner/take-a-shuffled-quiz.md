---
flow: shuffle-a-quiz
audience: learner
part: 2 of 2
url_paths:
  - /
  - /courses/<slug>/<id>/
  - /courses/<slug>/<id>/start_form
  - /courses/<slug>/<id>/fill_form/<id>
  - /courses/<slug>/<id>/complete
source_files:
  - submodules/Freedom-LS/freedom_ls/learner_interface/urls.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/views.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/_course_base.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/course_form.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/_exam_runner_base.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/course_form_page.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/course_form_complete.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/partials/exam_score_ring.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/partials/attempt_decision.html
  - submodules/Freedom-LS/freedom_ls/form_engine/templates/form_engine/partials/page_children.html
  - submodules/Freedom-LS/freedom_ls/form_engine/templates/form_engine/question.html
  - submodules/Freedom-LS/freedom_ls/form_engine/served_paper.py
  - submodules/Freedom-LS/freedom_ls/form_engine/models.py
  - templates/partials/header_bar.html
captured: f6e30159
upstream_flow: shuffle-a-quiz
---

# How to take a shuffled quiz

Take a quiz whose pages, questions and answer options come in an order of their own for each
attempt. At the end your answers are marked and you see your score, the same as for any quiz.

This page follows Ruan Swanepoel through a first sitting of the Air Law Practice Exam, in the
course RPC Air Law Practice Exam.

Part 2 of 2. Previous: [How to shuffle a quiz](../author/shuffle-a-quiz.md).

## Who this is for

Learner.

## What changes in a shuffled quiz

The course author decides whether a quiz shuffles. You take it the same way as any other quiz.

- The pages, the questions on a page and the answer options can each come in a different order
  from another learner's. Every learner gets the same questions.
- The page count and the question numbers follow your order, so your first page is always
  **Page 1**.
- A passage stays with the questions about it, and options such as **All of the above** can
  stay last.
- If you leave and come back, your attempt keeps the same order. A new attempt gets a new order.

## Steps

1. Open your course at its **course page** (see [How to open a course](open-a-course.md)).

2. On the quiz page, read the author's note, then select **Start Form**. The quiz page says how
   many questions and pages the quiz has. The logo above the course outline is your
   organisation's, here **Your Brand**.

   ![The Air Law Practice Exam page, with a note that the order changes every sitting, 9 questions, 3 pages and the Start Form button outlined.](../images/learner-take-a-shuffled-quiz-02.png){ .screenshot loading=lazy }

   *As Learner: the quiz page before Ruan starts.*

3. On the first page, answer each question. The count at the top right shows how many questions
   you have answered.

   ![Page 1 of 3, Certificates and Registration, with question 1 outlined. Its options are shuffled and All of the above, chosen, is last.](../images/learner-take-a-shuffled-quiz-03.png){ .screenshot loading=lazy }

   *As Learner: Ruan's first page is Certificates and Registration. The options move, but All of the above stays last.*

4. At the bottom of the page, select **Next**.

   ![The first page scrolled to question 3, answered, with the Next button outlined.](../images/learner-take-a-shuffled-quiz-04.png){ .screenshot loading=lazy }

   *As Learner: Next saves the page and opens the next one.*

5. On each page after it, answer the questions, then select **Next**. A passage you need to read
   comes straight before the questions about it.

   ![Page 2 of 3, Reading a NOTAM, with the NOTAM and its two questions outlined together, both answered.](../images/learner-take-a-shuffled-quiz-05.png){ .screenshot loading=lazy }

   *As Learner: on Ruan's second page, the NOTAM and its two questions stay together.*

6. On the last page, answer the questions. A question that says **Select all that apply** takes
   more than one answer.

   ![Page 3 of 3, Operating Limits, with question 8 outlined and two of its options ticked. The count reads 9 of 9 answered.](../images/learner-take-a-shuffled-quiz-06.png){ .screenshot loading=lazy }

   *As Learner: the last page, with every question answered.*

7. Select **Next**. In the **Ready to submit?** dialog, check that every question is answered,
   then select **Submit**. To change an answer first, select **Go back and review**.

   ![Ready to submit dialog showing 9 answered of 9 total questions, with the Submit button outlined.](../images/learner-take-a-shuffled-quiz-07.png){ .screenshot loading=lazy }

   *As Learner: the dialog counts Ruan's answered questions before the quiz is submitted.*

8. On the result page, read your score, then select **Continue** to carry on with the course.

   ![Result page reading Quiz passed! with a score of 100% and 9 of 9 correct, and the Continue button outlined.](../images/learner-take-a-shuffled-quiz-08.png){ .screenshot loading=lazy }

   *As Learner: the result page shows Ruan's score, and that the quiz is passed.*

## Result

Your answers are marked and the quiz shows as completed in the **Course outline**. Your score
counts the same questions as every other learner's, whatever order you saw them in.

## What happens next

Nothing more is needed from you. The course author's part is
[How to shuffle a quiz](../author/shuffle-a-quiz.md).

## Related pages

- [How to open a course](open-a-course.md)
- [How to continue a course](continue-a-course.md)
- [How to resume a form](resume-a-form.md)
- [Learner pages](index.md)
