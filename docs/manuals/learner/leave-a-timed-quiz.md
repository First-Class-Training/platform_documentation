---
flow: quiz-disturbance
audience: learner
part: 2 of 3
url_paths:
  - /
  - /courses/<id>/<id>/
  - /courses/<id>/<id>/fill_form/<id>
  - /courses/<id>/<id>/complete
  - /accounts/login/
source_files:
  - templates/partials/header_bar.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/urls.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/views.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/disturbance.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/presence.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/receivers.py
  - submodules/Freedom-LS/freedom_ls/learner_progress/disturbance.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/dashboard.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/_course_base.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/course_form.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/course_form_page.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/course_form_complete.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/partials/disturbance_note.html
  - submodules/Freedom-LS/freedom_ls/base/templates/partials/header_bar_user_menu.html
  - submodules/Freedom-LS/freedom_ls/base/templates/partials/logout_button.html
  - submodules/Freedom-LS/freedom_ls/base/templatetags/time_tags.py
captured: 1d74014c
upstream_flow: quiz-disturbance
---

# How to leave a timed quiz

Know what happens to your quiz attempt when you sign out or step away, and read how it ended. You
need this on a quiz that ends your attempt when you leave, such as a mock exam you must sit in one
go. This page follows Siyabonga Mthiyane, a learner at Your Brand, through the two quizzes on
RPC Theory Mock Exams.

Part 2 of 3. Previous: [How to end a quiz attempt when the learner leaves](../author/set-quiz-disturbance.md).

## Who this is for

Learner.

## Before you start

- [How to stay active on a timed page](stay-active-on-a-timed-page.md)

## What happens when you leave

Some quizzes end your attempt if you leave before you submit. The quiz's start page says so in a
notice under the quiz's details. Your attempt ends if you do any of these:

- sign out while the attempt is open
- are taken off the quiz because there was no activity
- stay away from the quiz for longer than the time the notice gives

The notice says which of two things then happens:

| The notice says | What happens to your attempt |
| --- | --- |
| **...your attempt ends and is marked with the answers you have saved** | Your saved answers are marked. Questions you had not answered score nothing. You can still pass |
| **...your attempt ends and is failed with a score of 0** | Your attempt fails, whatever you had answered |

Either way, the attempt counts as one of your attempts. Answers on the page you are on are lost,
because they are saved only when you move to the next page.

The attempt ends even if you never come back. A quiz without the notice keeps your attempt open
when you leave.

## Leave a quiz that marks your saved answers

1. Open your course at its **course page** (see [How to open a course](open-a-course.md)).

2. On the quiz's start page, read the notice under the quiz's details, then select **Start Form**.
   This example opens the **Air Law Mock Exam**. The start page shows how many questions and pages
   the quiz has, and the notice says what happens if you leave.

   ![The Air Law Mock Exam start page. The notice and Start Form are outlined: If you sign out, or leave this quiz for more than 2 minutes 30 seconds, your attempt ends and is marked.](../images/learner-leave-a-timed-quiz-02.png){ .screenshot loading=lazy }

   *As Learner: the line under the title says how often the page needs activity.*

   The Your Brand logo and name above the **Course outline** are where your organisation appears.

3. Answer the questions on the page, then select **Next**. Your answers on this page are saved.

   ![The first page of the Air Law Mock Exam with No chosen. The Next button is outlined.](../images/learner-leave-a-timed-quiz-03.png){ .screenshot loading=lazy }

   *As Learner: the counter at the top right shows 1 of 2 answered.*

4. To step away, select the close button at the top left. In the **Leave the test?** window,
   read when you need to be back, then select **Leave and save**. **Keep going** takes you back
   to the question.

   ![The Leave the test? window: Come back within 2 minutes 30 seconds, or your attempt ends and is marked with the answers you have saved. Leave and save is outlined.](../images/learner-leave-a-timed-quiz-04.png){ .screenshot loading=lazy }

   *As Learner: the window says how long Siyabonga has to come back.*

5. On the quiz's start page, select your initials at the top right, then select **Sign Out**.
   Your attempt ends now and your saved answers are marked.

   ![The Air Law Mock Exam start page with Continue Form, and the user menu open. Sign Out is outlined.](../images/learner-leave-a-timed-quiz-05.png){ .screenshot loading=lazy }

   *As Learner: until you sign out or the time runs out, Continue Form takes you back to the quiz.*

## Read how your attempt ended

6. Sign in, and open the course from its card on your dashboard. The course opens at the next
   item, here the **Final Theory Mock Exam**. In the **Course outline**, select the quiz you left.

   ![The Final Theory Mock Exam start page, with the course at 50% complete. The Air Law Mock Exam row in the course outline is outlined.](../images/learner-leave-a-timed-quiz-06.png){ .screenshot loading=lazy }

   *As Learner: an ended attempt counts in the course's progress, now 50% complete.*

7. On the quiz's results page, read the note under the result. It says how you left, when the
   attempt ended in your own time, and how it was scored.

   ![Quiz passed. An outlined note reads: You signed out during the quiz at 9 Dec 2026, 21:48. Your quiz was marked with the answers you had saved.](../images/learner-leave-a-timed-quiz-07.png){ .screenshot loading=lazy }

   *As Learner: the score counts only Siyabonga's saved answer, 1 of 2, which meets the 50% pass mark.*

   Question 2 shows under **Review incorrect answers** as not answered, because Siyabonga left
   before he saved it.

## Leave a quiz that fails your attempt

8. On a quiz's start page, read the notice. The **Final Theory Mock Exam** fails an attempt you
   leave.

   ![The Final Theory Mock Exam start page. The notice and Start Form are outlined: your attempt ends and is failed with a score of 0. Finish and submit before you leave.](../images/learner-leave-a-timed-quiz-08.png){ .screenshot loading=lazy }

   *As Learner: this quiz also has an attempt limit, shown above the notice: 0 of 2 used.*

   Finish and submit before you leave. If you must stop, the **Leave the test?** window tells you
   how long you have to come back.

9. If you stay away for longer than that, the results page says so when you come back.

   ![Quiz not passed. An outlined note reads: You were away from the quiz for more than 2 minutes 30 seconds, so it ended. Your attempt was failed with a score of 0.](../images/learner-leave-a-timed-quiz-09.png){ .screenshot loading=lazy }

   *As Learner: Siyabonga stayed away for longer than 2 minutes 30 seconds, so his attempt failed.*

   A failed attempt shows no list of incorrect answers. On a quiz with an attempt limit, it uses
   one attempt, and you may have to wait before the next one. Here Siyabonga has 1 of 2 attempts
   left, and can try again in 5 minutes. See [How to retake a quiz](retake-a-quiz.md).

## Result

You know before you start whether leaving ends your attempt. When it does, the results page says
how you left, when, and whether your saved answers were marked or the attempt failed.

## What happens next

Your educators see the same reasons on your attempt. See
[How to review a disturbed quiz attempt](../educator/review-a-disturbed-quiz-attempt.md).

## Related pages

- [How to stay active on a timed page](stay-active-on-a-timed-page.md)
- [How to open a course](open-a-course.md)
- [How to retake a quiz](retake-a-quiz.md)
- [How to take a timed quiz](take-a-timed-quiz.md)
