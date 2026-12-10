---
flow: quiz-declaration
audience: learner
part: 2 of 2
url_paths:
  - /
  - /courses/<slug>/<id>/
  - /courses/<slug>/<id>/declaration
  - /courses/<slug>/<id>/fill_form/<id>
source_files:
  - templates/partials/header_bar.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/urls.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/views.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/forms.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/_course_base.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/course_form.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/form_declaration.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/_exam_runner_base.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/course_form_page.html
  - submodules/Freedom-LS/freedom_ls/base/templates/cotton/back-link.html
  - submodules/Freedom-LS/freedom_ls/form_engine/declarations.py
  - submodules/Freedom-LS/freedom_ls/form_engine/config.py
  - submodules/Freedom-LS/freedom_ls/form_engine/models.py
  - submodules/Freedom-LS/freedom_ls/learner_progress/attempts.py
captured: 7aa20cbb
upstream_flow: quiz-declaration
---

# How to sign a quiz declaration

Some quizzes ask you to sign a declaration before each attempt: a short statement that you are
sitting the quiz yourself. Signing opens the quiz at its first page. The example follows Keabetswe
Moloi, who signs the declaration of the **Air Law Final Exam** in the course **RPC (MR) Final
Theory Exam**.

Part 2 of 2. Previous: [How to require a quiz declaration](../author/require-a-quiz-declaration.md).

## Who this is for

Learner.

## What the declaration asks of you

The course author decides whether a quiz asks for a declaration, and what it says. Some quizzes use
wording of their own. Others use your site's standard wording.

- You sign before every attempt, a re-sit included. If you leave an attempt and come back to it,
  you carry on without signing again.
- To sign, tick **I make this declaration.** and type your full name. You need both.
- The learning system keeps the declaration you read, the name you typed, the time you signed and
  your IP address. Administrators can see that record.
- **Sign and start** opens the first page of questions, so sign only when you are ready to sit the
  quiz.

## Steps

1. Open **RPC (MR) Final Theory Exam** from your dashboard. Its course page opens at the next item,
   the **Air Law Final Exam** (see [How to open a course](open-a-course.md)).

2. On the quiz page, select **Start Form**. The quiz page says how many questions and pages the
   quiz has.

   ![The Air Law Final Exam's quiz page, showing 4 questions and 1 page. The Start Form button is outlined.](../images/learner-sign-a-quiz-declaration-02.png){ .screenshot loading=lazy }

   *As Learner: the Your Brand logo above the course outline is where your organisation appears.*

3. On the declaration page, read the declaration. To go back without signing, select the quiz name
   above the title.

   ![The Air Law Final Exam's declaration page. The two-paragraph declaration is outlined above a tick box, a Full name box and Sign and start.](../images/learner-sign-a-quiz-declaration-03.png){ .screenshot loading=lazy }

   *As Learner: this quiz's declaration says the exam is written alone, without notes, and that sharing the questions can cancel the result.*

4. If you select **Sign and start** without ticking the box or typing your name, the page stays
   open and says what is missing under each field. Nothing is saved.

   ![The declaration form with two red messages: Tick the box to make the declaration, and Type your full name to sign. Sign and start is outlined.](../images/learner-sign-a-quiz-declaration-04.png){ .screenshot loading=lazy }

   *As Learner: each missing part has its own message.*

5. Tick **I make this declaration.**, type your full name in **Full name**, then select **Sign and
   start**. This example types **Keabetswe Moloi**. The red messages stay until you select **Sign
   and start**.

   ![The declaration form with the box ticked and Keabetswe Moloi in Full name. Sign and start is outlined.](../images/learner-sign-a-quiz-declaration-05.png){ .screenshot loading=lazy }

   *As Learner: both parts are filled in, ready to sign.*

If the page says **The declaration has changed. Read it again and sign.**, the author changed the
wording while you had the page open. Read the new wording, then tick the box and type your name
again.

## Result

The quiz opens on its first page of questions, and your signature is kept with this attempt. Your
next attempt asks you to sign again.

![The first page of the Air Law Final Exam, with 0 of 4 answered at the top right.](../images/learner-sign-a-quiz-declaration-06.png){ .screenshot loading=lazy }

*As Learner: the quiz opens as soon as you sign.*

## What happens next

Nothing more is needed from you. The course author's part is
[How to require a quiz declaration](../author/require-a-quiz-declaration.md).

## Related pages

- [How to open a course](open-a-course.md)
- [How to continue a course](continue-a-course.md)
- [How to take a timed quiz](take-a-timed-quiz.md)
