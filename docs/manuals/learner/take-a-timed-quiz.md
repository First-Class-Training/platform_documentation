---
flow: quiz-time-limit
audience: learner
part: 2 of 2
url_paths:
  - /
  - /courses/<slug>/<id>/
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
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/cotton/player-footer.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/static/learner_interface/js/alpine-components.js
  - submodules/Freedom-LS/freedom_ls/form_engine/templates/form_engine/partials/form_facts.html
  - submodules/Freedom-LS/freedom_ls/form_engine/templates/form_engine/partials/page_children.html
  - submodules/Freedom-LS/freedom_ls/form_engine/templates/form_engine/question.html
  - submodules/Freedom-LS/freedom_ls/form_engine/models.py
captured: 087430a5
upstream_flow: quiz-time-limit
---

# How to take a timed quiz

Take a quiz that has a time limit, and know what happens when the time runs out. By the end you
have a marked result, whether you submit the quiz yourself or the clock submits it for you. The
example follows Sipho Ndlovu through the 10-minute **Flight Planning Mock Exam** in the course
**RPC Flight Planning Mock Exam**, where the time runs out before he finishes.

Part 2 of 2. Previous: [How to set a quiz time limit](../author/set-a-quiz-time-limit.md).

## Who this is for

Learner

## How the time limit works

The course author decides whether a quiz has a time limit, and how long it is.

- The quiz page shows the limit before you start. The clock starts when you select **Start Form**.
- The clock keeps running if you leave the quiz, close the tab or sign out. It does not pause.
- A countdown at the top of each quiz page shows the time left.
- On a quiz longer than 5 minutes, a warning appears with 5 minutes left and again with 1 minute
  left. A screen reader announces each warning once.
- At 0:00 the quiz submits itself. The answers on the page you have open are saved and marked,
  along with the pages you finished earlier.
- If you are away when time runs out, your quiz is still submitted at the limit. Next time you
  open it, you see your result.
- You cannot ask for more time.

Answers count once they are saved. Selecting **Next** saves the page. An answer you have chosen on
the open page is saved when time runs out, but not if you leave the quiz first.

## Steps

1. Open **RPC Flight Planning Mock Exam** from your dashboard. Its course page opens at the next
   item, the **Flight Planning Mock Exam** (see [How to open a course](open-a-course.md)).

2. On the quiz page, read how long you have, then select **Start Form** when you are ready. The
   quiz page shows how many questions and pages the quiz has, and its time limit.

   ![The Flight Planning Mock Exam's quiz page, showing 4 questions, 2 pages, 10 minutes and the time limit note. Start Form is outlined.](../images/learner-take-a-timed-quiz-02.png){ .screenshot loading=lazy }

   *As Learner: the quiz page shows the time limit before you start. The Your Brand logo above the course outline is where your organisation appears.*

3. On each page, answer the questions, then select **Next**. The countdown at the top right shows
   the time left.

   ![The first page of the quiz, Airspace and NOTAMs, with both questions answered. The countdown at 9:52 is outlined.](../images/learner-take-a-timed-quiz-03.png){ .screenshot loading=lazy }

   *As Learner: the countdown sits beside the number of questions you have answered.*

4. When 5 minutes are left, a warning appears under the top bar. Keep working.

   ![The second page of the quiz, On Site, under the outlined warning: 5 minutes left. When time runs out, your quiz is submitted with your saved answers.](../images/learner-take-a-timed-quiz-04.png){ .screenshot loading=lazy }

   *As Learner: the 5-minute warning reminds you that saved answers are submitted.*

5. When 1 minute is left, a second warning appears. Answer what you can on the page. In the
   example, Sipho has answered question 3 but not question 4.

   ![The second page of the quiz under the outlined warning: 1 minute left. This page is saved and submitted when time runs out.](../images/learner-take-a-timed-quiz-05.png){ .screenshot loading=lazy }

   *As Learner: the 1-minute warning says the open page will be saved.*

6. If you finish in time, select **Next** on the last page, then **Submit**. If time runs out
   first, the quiz submits itself and opens the result page. Read your score, then select
   **Continue** to carry on with the course.

   ![The result page reading Quiz passed!, with the outlined line Time ran out. Your quiz was submitted with the answers you had saved. The score is 75%, 3 of 4 correct.](../images/learner-take-a-timed-quiz-06.png){ .screenshot loading=lazy }

   *As Learner: Sipho's answer to question 3 was saved from the open page. Question 4, unanswered, counts as wrong.*

## Result

Your answers are marked and the quiz shows as completed in the **Course outline**. When the clock
ended the quiz, the result page reads **Time ran out. Your quiz was submitted with the answers you
had saved.** Questions you did not answer count as wrong.

## What happens next

Nothing more is needed from you. Your educators can see whether you submitted the quiz or the time
ran out. The course author's part is
[How to set a quiz time limit](../author/set-a-quiz-time-limit.md).

## Related pages

- [How to open a course](open-a-course.md)
- [How to continue a course](continue-a-course.md)
- [How to sign a quiz declaration](sign-a-quiz-declaration.md)
