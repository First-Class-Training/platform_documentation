---
flow: resume-a-form
audience: learner
url_paths:
  - /
  - /courses/<slug>/<id>/
  - /courses/<slug>/<id>/start_form
  - /courses/<slug>/<id>/fill_form/<id>
source_files:
  - submodules/Freedom-LS/freedom_ls/learner_interface/views.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/utils.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/course_form.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/course_form_page.html
  - submodules/Freedom-LS/freedom_ls/form_engine/page_flow.py
  - submodules/Freedom-LS/freedom_ls/form_engine/paging.py
  - submodules/Freedom-LS/freedom_ls/form_engine/models.py
captured: 7c1e9129
upstream_flow: resume-a-form
---

# How to resume a form

Leave a form or quiz part-way through, and come back later to the answers you saved. Use it when
a quiz runs longer than the time you have, so you don't have to answer it all in one go.

This page follows Zinhle Buthelezi, who has read the briefing in Practical Flight Preparation
(Multirotor). She answers the first page of the Flight Preparation Quiz, leaves, and comes back
to finish it.

## Who this is for

Learner.

## When your answers are saved

Your answers on a page are saved when you select **Next**. Select **Next** before you leave, so
the page you are on is saved too. **Previous** and leaving the form both take you away without
saving the page you are on.

A saved form waits for you. You can come back the same day or weeks later, from any device you
sign in on.

Some quizzes run differently while you are away:

- **A quiz with a time limit.** The clock keeps running while you are away. The quiz's page says
  so before you start. See [How to take a timed quiz](take-a-timed-quiz.md).
- **A quiz that ends when you leave.** Leaving submits your answers and marks the attempt, or gives
  you a set time to come back. The quiz's page tells you before you start. See
  [How to leave a timed quiz](leave-a-timed-quiz.md).

## Steps

1. Open the **course page** at the form (see [How to open a course](open-a-course.md)).

2. On the form's page, select **Start Form**. The page says how many questions and pages the
   form has. The logo above the course outline is your organisation's, here **Your Brand**.

   ![The Flight Preparation Quiz page, saying 9 questions and 3 pages, with the Start Form button outlined.](../images/learner-resume-a-form-02.png){ .screenshot loading=lazy }

   *As Learner: the Flight Preparation Quiz before Zinhle starts it.*

3. Answer the questions on the first page, and select **Next**. The count at the top right shows
   how many questions you have answered.

   ![Page 1 of 3, Pre-flight Inspection, with three questions answered and the Next button outlined. The count reads 3 of 9 answered.](../images/learner-resume-a-form-03.png){ .screenshot loading=lazy }

   *As Learner: Next saves Zinhle's three answers and opens the next page.*

4. To stop, select **Exit test**, the cross at the top left.

   ![Page 2 of 3, Radio and the Phonetic Alphabet, with the Exit test cross outlined at the top left. The count reads 3 of 9 answered.](../images/learner-resume-a-form-04.png){ .screenshot loading=lazy }

   *As Learner: page 2, after the first page was saved.*

5. In **Leave the test?**, select **Leave and save**. You go back to the form's page. **Keep going**
   returns you to the page you were on.

   ![The Leave the test? dialog saying Your progress is saved, you can resume later, with Leave and save outlined.](../images/learner-resume-a-form-05.png){ .screenshot loading=lazy }

   *As Learner: the dialog for a form with no time limit.*

6. When you come back, open the **course page** again, which opens at the form (see
   [How to open a course](open-a-course.md)).

7. On the form's page, select **Continue Form**. It takes the place of **Start Form** while you
   have saved answers.

   ![The Flight Preparation Quiz page with the Continue Form button outlined.](../images/learner-resume-a-form-07.png){ .screenshot loading=lazy }

   *As Learner: Continue Form takes the place of Start Form.*

8. The form opens at the furthest page you reached. The count shows the answers you saved.

   ![Page 2 of 3 with 3 of 9 answered outlined at the top right.](../images/learner-resume-a-form-08.png){ .screenshot loading=lazy }

   *As Learner: the quiz reopened on page 2, with Zinhle's 3 answers saved.*

9. To check an earlier page, select **Previous**. Your saved answers are selected.

   ![Page 1 of 3 with Chips and cracks and That it is fitted firmly ticked, and Retire it and dispose of it safely chosen.](../images/learner-resume-a-form-09.png){ .screenshot loading=lazy }

   *As Learner: page 1 keeps the answers Zinhle saved before leaving.*

## Result

You carry on from where you stopped, with your saved answers in place. Finish the last page to
submit the form.

## Related pages

- [How to open a course](open-a-course.md)
- [How to continue a course](continue-a-course.md)
- [How to take a timed quiz](take-a-timed-quiz.md)
- [How to leave a timed quiz](leave-a-timed-quiz.md)
