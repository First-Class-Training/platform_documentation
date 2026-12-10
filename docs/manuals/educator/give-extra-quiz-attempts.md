---
flow: give-extra-attempts
audience: educator
url_paths:
  - /educator/organisations/<id>/learner-courses/<id>
  - /educator/organisations/<id>/quiz-attempts/<id>/__quick-view
source_files:
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/learner_course.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/quiz_attempt.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/learner/extra_attempts_actions.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/common/actions.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/common/registration_actions.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/forms.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/modal/give_extra_attempts_confirmation.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/modal/revoke_extra_attempts_confirmation.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/partials/learner_course_quiz_actions.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/partials/learner_course_quiz_card.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/partials/learner_course_extra_attempts_actions.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/partials/learner_course_extra_attempts_card.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/partials/learner_course_extra_attempts_detail.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/quick_views/quiz_attempt.html
  - submodules/Freedom-LS/freedom_ls/learner_progress/attempts.py
  - submodules/Freedom-LS/freedom_ls/learner_progress/extra_attempts.py
  - submodules/Freedom-LS/freedom_ls/learner_progress/models.py
  - submodules/Freedom-LS/freedom_ls/audit_log/actions.py
  - submodules/Freedom-LS/freedom_ls/audit_log/models.py
  - submodules/Freedom-LS/freedom_ls/role_based_permissions/roles.py
  - submodules/Freedom-LS/freedom_ls/learner_management/capabilities.py
  - submodules/Freedom-LS/freedom_ls/learner_management/queries.py
captured: 774ed1ff
upstream_flow: give-extra-attempts
---

# How to give a learner extra quiz attempts

Give a learner more attempts at a quiz with an attempt limit, let a waiting learner start their
next attempt now, and take back extra attempts they have not used. You would do this when a
learner lost an attempt to a power cut, a dropped connection or a faulty question. This example
follows Riaan Botha, an organisation admin at Your Brand, on the course RPC (MR) Theory Mock
Exams. He gives Mohammed Essop two more tries at the Air Law Mock Exam, lets Nomvula Zulu
retake the Meteorology Mock Exam today, then takes back one of Mohammed's extra attempts.

## Who this is for

Educator.

## Who can do this

| Role | Can do this |
| --- | --- |
| Site admin | Yes |
| Organisation admin | Yes |
| Cohort admin | No |
| Cohort viewer | No |
| Organisation staff viewer | No |
| Organisation staff and roles viewer | No |
| Question bank viewer | No |
| Mark moderator | No |

Giving and revoking extra attempts needs permission to change course registrations across the
learner's organisation, the same permission that restarts a learner's course. Without it, the
buttons do not show. The table shows the standard roles.
[About educator roles](../reference/about-educator-roles.md) says what each role covers.

## What extra attempts are

A course author can set an attempt limit on a quiz (the most attempts a learner can make) and a
retry wait (how long a learner waits after a failed attempt). Extra attempts raise one learner's
attempt limit without restarting their whole course.

- **For one learner, at one quiz.** The quiz's setting stays the same for everyone else.
- **For the current run of the course.** If the learner's course is restarted, the new run starts
  with no extra attempts. The earlier run keeps its record, read only.
- **What the learner sees.** Their quiz page shows the raised count, such as "Attempts: 3 of 5
  used". Nothing on their pages mentions extra attempts, and they are not notified.
- **When you can't give them.** The button shows only on a quiz with an attempt limit, before the
  learner has passed it. A quiz with a retry wait but no attempt limit has no button. You can't
  give or revoke extra attempts on your own course.

## What you choose

The **Give extra attempts** dialog shows **Attempts used** and **Attempts left** before you
choose.

| Field | What it does |
| --- | --- |
| **Extra attempts** | How many attempts to add, from 1 to 5 each time. It starts at 1. To give more than 5, give again. |
| **Let them start now** | Shows only while the learner is waiting before their next attempt. Ticked, the wait ends and the learner can start their next attempt straight away. It ends this one wait only: the retry wait after any later failure applies as usual. Left clear, the learner waits as normal. |
| **Reason** | Required, up to 500 characters. Only staff see it. It shows in the **Extra attempts** panel, the learner's **History** tab and the **Audit log**. |

The **Revoke extra attempts** dialog shows the learner's **Extra attempts** and how many are
**Unused**. You can revoke only unused extra attempts: an attempt the learner has started or
finished counts as used. **Extra attempts** starts at the unused number, and takes any number
from 1 to it. A reason is required here too. Revoking does not bring back a wait that **Let them
start now** ended.

Nothing is ever edited or deleted. Each give and each revoke is kept as its own entry, with who
did it, when and why.

## Give extra attempts

1. Open the attempt's quick view for one of the learner's attempts at the quiz (see [How to open a learner's quiz attempt](open-a-quiz-attempt.md)).

2. Under **Quiz results**, find the quiz and select **Give extra attempts**. This example uses
   Mohammed Essop's Air Law Mock Exam, with his attempt 3 open in the quick view. With the quick view
   open, or on a narrow screen, each quiz is a card, with the button at the bottom of the card.
   Otherwise the button sits in the quiz's row, in the **Actions** column.

   ![The Quiz results card for Air Law Mock Exam: 3 of 3 used, No attempts left, Failed. Give extra attempts is outlined.](../images/educator-give-extra-quiz-attempts-02.png){ .screenshot loading=lazy }

   *As Educator: Mohammed has used all 3 of his attempts at Air Law Mock Exam.*

   The **Attempts** line shows how many attempts the learner has used of the limit, and how many
   are left.

3. In the dialog, choose the number of **Extra attempts**, type your **Reason**, then select
   **Give extra attempts**. This example gives 2 extra attempts, with the reason "Load-shedding
   cut his connection in attempt 3."

   ![The Give Mohammed Essop extra attempts at Air Law Mock Exam dialog: 3 of 3 used, 0 left. The Extra attempts field, set to 2, is outlined.](../images/educator-give-extra-quiz-attempts-03.png){ .screenshot loading=lazy }

   *As Educator: no Let them start now box shows, because Mohammed is not waiting.*

   A number outside 1 to 5 shows "Give between 1 and 5 extra attempts." An empty **Reason**
   shows "This field is required." Nothing is given until you fix them, and what you typed stays.

4. The page reloads. Under **Quiz results**, the quiz's **Attempts** shows the raised limit.

   ![The Quiz results table: Air Law Mock Exam now reads 3 of 5 used, 2 left, outlined.](../images/educator-give-extra-quiz-attempts-04.png){ .screenshot loading=lazy }

   *As Educator: 3 of 3 used became 3 of 5 used.*

5. Read the **Extra attempts** panel, under **Quiz results**. It lists each quiz with extra
   attempts, how many there are and how many are **Unused**. Under each quiz, every give and
   revoke shows with its number, who did it, when and the reason.

   ![The Extra attempts panel: Air Law Mock Exam with 2 extra attempts, 2 unused, and a Given entry of 2 by Riaan Botha, outlined, with the reason.](../images/educator-give-extra-quiz-attempts-05.png){ .screenshot loading=lazy }

   *As Educator: the panel shows once the course has any extra attempts.*

## Let a waiting learner start now

Use **Let them start now** when the learner is in a retry wait and should not have to sit it
out, such as when their retake is booked for today.

6. Open the attempt's quick view for one of the learner's attempts at the quiz (see [How to open a learner's quiz attempt](open-a-quiz-attempt.md)).

7. Under **Quiz results**, find the quiz. Its **Attempts** shows when the next attempt opens.
   Select **Give extra attempts**. This example uses Nomvula Zulu's Meteorology Mock Exam.

   ![Quiz results cards for Nomvula Zulu: Meteorology Mock Exam, 1 of 3 used, 2 left, Next attempt opens 10 Dec 2026, with Give extra attempts outlined.](../images/educator-give-extra-quiz-attempts-07.png){ .screenshot loading=lazy }

   *As Educator: Nomvula passed Air Law Mock Exam, so that quiz has no button.*

8. In the dialog, choose the number of **Extra attempts** and tick **Let them start now**. Type
   your **Reason**, then select **Give extra attempts**. This example gives 1 extra attempt and
   ticks the box, with the reason "Her retake is booked with the examiner today."

   ![The Give Nomvula Zulu extra attempts at Meteorology Mock Exam dialog. Let them start now is ticked and outlined, with when the next attempt opens.](../images/educator-give-extra-quiz-attempts-08.png){ .screenshot loading=lazy }

   *As Educator: the line under the box says when the next attempt would open.*

   **Let them start now** always comes with a give of at least 1, even when the learner still
   has attempts left, as Nomvula does.

9. The page reloads. The quiz's **Attempts** shows the raised limit, and the next attempt opens
   time is gone.

   ![Quiz results: Meteorology Mock Exam now reads 1 of 4 used, 3 left, outlined, with no Next attempt opens line.](../images/educator-give-extra-quiz-attempts-09.png){ .screenshot loading=lazy }

   *As Educator: Nomvula can start her next attempt now.*

   In the **Extra attempts** panel, this give is marked **Let them start now**.

## Revoke unused extra attempts

Revoke extra attempts you gave by mistake, or more than the learner needs.

10. Open the attempt's quick view for one of the learner's attempts at the quiz (see [How to open a learner's quiz attempt](open-a-quiz-attempt.md)).

11. In the **Extra attempts** panel, find the quiz and select **Revoke extra attempts**. The
    button shows only while some extra attempts are unused. This example goes back to Mohammed
    Essop's Air Law Mock Exam.

    ![The Extra attempts card: Air Law Mock Exam, 2 extra attempts, 2 unused. Revoke extra attempts is outlined.](../images/educator-give-extra-quiz-attempts-11.png){ .screenshot loading=lazy }

    *As Educator: Unused counts only attempts Mohammed has not started.*

12. In the dialog, choose how many **Extra attempts** to revoke, type your **Reason**, then
    select **Revoke extra attempts**. This example revokes 1, with the reason "One retake is
    enough; the second was in error."

    ![The Revoke extra attempts for Mohammed Essop at Air Law Mock Exam dialog: 2 extra attempts, 2 unused. The Extra attempts field, set to 1, is outlined.](../images/educator-give-extra-quiz-attempts-12.png){ .screenshot loading=lazy }

    *As Educator: the number starts at all the unused extra attempts, here 2.*

    If the learner starts an attempt while the dialog is open, revoking more than are still
    unused is refused with a message giving the number left.

13. The page reloads. The **Extra attempts** panel shows the new totals, with the revoke above
    the give.

    ![The Extra attempts panel: Air Law Mock Exam, 1 extra attempt, 1 unused, with a Revoked entry, outlined, above the Given entry.](../images/educator-give-extra-quiz-attempts-13.png){ .screenshot loading=lazy }

    *As Educator: Mohammed keeps 1 extra attempt, so the Revoke button stays.*

    Under **Quiz results**, Air Law Mock Exam now reads "3 of 4 used" with 1 left.

You can also give extra attempts from an attempt's own page, under **Attempts (current
standing)** in its **Summary**. The dialog is the same as in step 3 (see
[How to review a quiz attempt](review-a-quiz-attempt.md)).

## Result

Mohammed Essop has one extra attempt at the Air Law Mock Exam, and Nomvula Zulu can retake the
Meteorology Mock Exam today. The **Extra attempts** panel on each learner's course page lists
every give and revoke. Each one is also recorded in the learner's **History** tab and in the
**Audit log** as **Extra quiz attempts given** or **Extra quiz attempts revoked**, with your
reason. The learners see only the new count.

## Related pages

- [How to open a learner's quiz attempt](open-a-quiz-attempt.md)
- [How to review a quiz attempt](review-a-quiz-attempt.md)
- [About quiz attempt records](../reference/about-quiz-attempt-records.md)
- [About educator roles](../reference/about-educator-roles.md)
- [How to limit quiz attempts](../author/limit-quiz-attempts.md), for what course authors set
