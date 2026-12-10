# Coherence proof

Evidence that First Class LS does what the [coherence matrix](coherence-matrix.md) says.

Each section lists a group of capabilities claimed in the coherence matrix, then the evidence for them. Most evidence is a page of the [user manuals](../../manuals/index.md). Where the evidence is a procedure, a record or a screenshot, it has its own evidence page.

## Authentication and identity

**Claims:**

- Learner must be signed in
- Each learner logs in with their own email and password.
- Email must be verified before first login.
- Passwords need 10+ characters and reject common or numeric-only ones.
- Five failed logins lock the account for an hour.
- Passwords are cryptographically hashed and can't be queried from the database.
- Login and password reset don't reveal whether an email has an account.
- Multi-factor authentication is not built.

**Evidence:**

- [About sign-in and passwords](../../manuals/reference/about-sign-in-and-passwords.md)
- [How to create an account](../../manuals/learner/create-an-account.md)
- [How to reset a password](../../manuals/learner/reset-a-password.md)
- [How to open a course](../../manuals/learner/open-a-course.md)
- [How to read a course's details page](../../manuals/learner/read-a-course-details-page.md)

## Quiz declarations

**Claims:**

- A quiz can require a signed declaration before every attempt.
- The learner ticks a box and types their full name.
- The text shown, name typed, time and IP address are kept with the attempt.

**Evidence:**

- [How to require a quiz declaration](../../manuals/author/require-a-quiz-declaration.md)
- [How to sign a quiz declaration](../../manuals/learner/sign-a-quiz-declaration.md)
- [About quiz attempt records](../../manuals/reference/about-quiz-attempt-records.md)

## Roles and access control

**Claims:**

- Staff access comes from roles, and pages outside a person's roles are refused.
- Staff see only what their roles allow, and each organisation's data is kept apart.

**Evidence:**

- [About educator roles](../../manuals/reference/about-educator-roles.md)
- [About custom roles](../../manuals/reference/about-custom-roles.md)
- [How to give a staff role](../../manuals/educator/give-a-staff-role.md)
- [How to navigate to the educator interface](../../manuals/educator/navigate-to-the-educator-interface.md)

<!-- Missing manual: educator/read-the-audit-log-and-history.md. Suggested: educator/read-the-audit-log.md, educator/read-a-learners-history.md -->

## Question bank security

**Claims:**

- Only staff with the Question bank viewer role see questions and answers.
- Every view of question detail is recorded in the audit log.
- First Class audits access to the question database every year.

**Evidence:**

- [How to give access to quiz questions](../../manuals/educator/give-access-to-quiz-questions.md)
- [How to view quiz questions](../../manuals/educator/view-quiz-questions.md)
- [About audit log entries](../../manuals/reference/about-audit-log-entries.md)
- [About quiz attempt records](../../manuals/reference/about-quiz-attempt-records.md)
- [Database access audit procedure](evidence/database-access-audit.md)

## Quiz settings and standards

**Claims:**

- Pass mark, time limit, attempt limit and question draw are set per quiz in the course files.
- Course files are version-controlled, so every setting change is recorded.

**Evidence:**

- [About loading course content](../../manuals/reference/about-loading-course-content.md)
- [How to set a quiz time limit](../../manuals/author/set-a-quiz-time-limit.md)
- [How to limit quiz attempts](../../manuals/author/limit-quiz-attempts.md)
- [How to draw quiz questions from a pool](../../manuals/author/draw-quiz-questions-from-a-pool.md)
- [How to set a quiz pass mark](../../manuals/author/set-a-quiz-pass-mark.md)

## Content version control

**Claims:**

- Full version history of all content changes using Git version control.
- Git records every course change with author, time and diff. Even single letter changes can be pinpointed
- Only committed content can be loaded, so what learners see always matches a commit.
- Each content load is recorded against the git commit it used.
- Quizzes are written in course files under git version control. Content cannot be viewed, edited or deleted in the admin.

**Evidence:**

- [About loading course content](../../manuals/reference/about-loading-course-content.md)
- [How to set a quiz pass mark](../../manuals/author/set-a-quiz-pass-mark.md)
- [Git log of content edits](evidence/content-git-log.md)

## Question revisions and retired content

**Claims:**

- Any change to a question, typo fixes included, keeps the old version and records a new one with the git commit it came from.
- Only attempts started after the change are served the new version. Earlier attempts keep the version they were served.
- A question removed from the course files is retired, not deleted. It drops out of new papers and stays in the system for audit.
- Educators still see retired content, marked as retired.

**Evidence:**

- [How to retire course content](../../manuals/author/retire-course-content.md)
- [How to spot retired content](../../manuals/educator/spot-retired-content.md)
- [About content ids](../../manuals/reference/about-content-ids.md)
- [How to review a quiz attempt](../../manuals/educator/review-a-quiz-attempt.md)
- [About loading course content](../../manuals/reference/about-loading-course-content.md)
- [About quiz attempt records](../../manuals/reference/about-quiz-attempt-records.md)

## Audit log

**Claims:**

- An audit log records administrative changes, moderations and views of quiz questions.
- The audit log exports to CSV for an auditor.
- Audit log entries are kept until an operator chooses to prune them.

**Evidence:**

- [About audit log entries](../../manuals/reference/about-audit-log-entries.md)
- [About record retention](../../manuals/reference/about-record-retention.md)
- [About quiz attempt records](../../manuals/reference/about-quiz-attempt-records.md)

<!-- Missing manual: educator/read-the-audit-log-and-history.md. Suggested: educator/read-the-audit-log.md, educator/read-a-learners-history.md -->

## Quiz attempt records

**Claims:**

- Every quiz attempt is kept as its own record, re-sits included.
- Each attempt keeps the paper served, the answers, the score, the pass or fail result and why it ended.
- Scores are frozen on submission and never recalculated, even if the quiz changes later.
- Quiz attempts cannot be added, changed or deleted in the admin by anyone, superusers included.
- Each learner's progress through a course is kept. Interactions are stored with timestamps

**Evidence:**

- [About quiz attempt records](../../manuals/reference/about-quiz-attempt-records.md)
- [How to open a learner's quiz attempt](../../manuals/educator/open-a-quiz-attempt.md)
- [How to review a quiz attempt](../../manuals/educator/review-a-quiz-attempt.md)
- [How to follow a learner's progress](../../manuals/educator/follow-a-learners-progress.md)
- [About learner progress and at-risk flags](../../manuals/reference/about-learner-progress-and-at-risk-flags.md)
- [How to read a learner's earlier course run](../../manuals/educator/read-an-earlier-course-run.md)

## Record retention

**Claims:**

- Learners are deactivated, never deleted, so progress and attempts are kept.
- Nothing expires training records automatically.
- Only a superuser can erase a person, with a reason that goes in the audit log.
- Some operational records are deleted automatically: sent email records after 30 days and referral link visits after 365 days.

**Evidence:**

- [How to deactivate a learner](../../manuals/educator/deactivate-a-learner.md)
- [How to force delete a user](../../manuals/admin/force-delete-a-user.md)
- [About record retention](../../manuals/reference/about-record-retention.md)

## Mark moderation

**Claims:**

- A mark moderator can award or remove the mark for one question, giving a reason.
- The system's own mark is kept beside the moderated one.
- Each change is recorded in the audit log and the learner's history, with the old and new mark, the quiz score before and after, the moderator and the reason.
- The cohort report uses the moderated mark, shows the system's result beside it, and lists every change with who made it, when and why.
- The learner's results say the result was moderated.

**Evidence:**

- [How to moderate a quiz mark](../../manuals/educator/moderate-a-quiz-mark.md)
- [How to review a quiz attempt](../../manuals/educator/review-a-quiz-attempt.md)
- [How to retake a quiz](../../manuals/learner/retake-a-quiz.md)
- [How to open a cohort report](../../manuals/educator/open-a-cohort-report.md)
- [About audit log entries](../../manuals/reference/about-audit-log-entries.md)

<!-- Missing manual: educator/read-the-audit-log-and-history.md. Suggested: educator/read-the-audit-log.md, educator/read-a-learners-history.md -->

## Quiz delivery and randomisation

**Claims:**

- Quizzes are taken online in the course player.
- A quiz page can draw a set number of questions at random from a larger pool.
- Pages, questions and answer options can be shuffled for each learner and each re-sit.

**Evidence:**

- [How to draw quiz questions from a pool](../../manuals/author/draw-quiz-questions-from-a-pool.md)
- [How to take a quiz with a question pool](../../manuals/learner/take-a-quiz-with-a-question-pool.md)
- [How to shuffle a quiz](../../manuals/author/shuffle-a-quiz.md)
- [How to take a shuffled quiz](../../manuals/learner/take-a-shuffled-quiz.md)

## Quiz time limits

**Claims:**

- (configurable per quiz) A quiz with a time limit submits itself when time runs out, answered or not.
- The clock keeps running if the learner leaves, closes the tab or logs out.
- The learner sees a countdown, with warnings at 5 minutes and 1 minute.
- Nobody can pause or extend a quiz's time limit.
- Staff see whether an attempt was submitted by the learner, ran out of time, or was interrupted.

**Evidence:**

- [How to set a quiz time limit](../../manuals/author/set-a-quiz-time-limit.md)
- [How to take a timed quiz](../../manuals/learner/take-a-timed-quiz.md)
- [How to leave a timed quiz](../../manuals/learner/leave-a-timed-quiz.md)
- [How to review a quiz attempt](../../manuals/educator/review-a-quiz-attempt.md)

## Quiz disturbance

**Claims:**

- (configurable per quiz) A quiz can be set to fail an attempt when the learner signs out, goes inactive or stays away past the timeout.
- The attempt ends even if the learner never returns.
- The end reason and time are recorded on the attempt.
- The learner is told the rule on the quiz's start page.

**Evidence:**

- [How to end a quiz attempt when the learner leaves](../../manuals/author/set-quiz-disturbance.md)
- [How to leave a timed quiz](../../manuals/learner/leave-a-timed-quiz.md)
- [How to review a disturbed quiz attempt](../../manuals/educator/review-a-disturbed-quiz-attempt.md)

## Quiz attempt limits and course restarts

**Claims:**

- (configurable per quiz) A quiz can cap attempts, e.g. at three (first sitting plus two re-writes).
- A learner with no attempts left cannot retry, and the server refuses any attempt past the limit.
- A learner with no attempts left is flagged to educators as at risk.
- Staff can restart the course, giving a reason, and the learner redoes it from the start. The earlier run is kept and cannot be changed.
- Staff can give extra attempts, with a reason recorded in the audit log.
- The LMS does not restart a course automatically when attempts run out.

**Evidence:**

- [How to limit quiz attempts](../../manuals/author/limit-quiz-attempts.md)
- [How to retake a quiz](../../manuals/learner/retake-a-quiz.md)
- [How to restart a learner's course](../../manuals/educator/restart-a-learners-course.md)
- [How to read a learner's earlier course run](../../manuals/educator/read-an-earlier-course-run.md)
- [How to give a learner extra quiz attempts](../../manuals/educator/give-extra-quiz-attempts.md)
- [How to review a quiz attempt](../../manuals/educator/review-a-quiz-attempt.md)
- [About learner progress and at-risk flags](../../manuals/reference/about-learner-progress-and-at-risk-flags.md)
- [About audit log entries](../../manuals/reference/about-audit-log-entries.md)
- [About quiz attempt records](../../manuals/reference/about-quiz-attempt-records.md)

<!-- Missing manual: educator/read-the-audit-log-and-history.md. Suggested: educator/read-the-audit-log.md, educator/read-a-learners-history.md -->

## Quiz results and remediation

**Claims:**

- (configurable per quiz) A quiz can carry a pass mark for summative tests, and the learner gets a pass or fail straight after submitting.
- (configurable per quiz) A quiz with no pass mark gives a score with no verdict, for self-assessment.
- (configurable per quiz) A quiz can list the questions the learner got wrong straight after submitting.
- (configurable per quiz) A quiz can show the correct answers to questions the learner got wrong straight after submitting.
- Authorized educators can view a learner's quiz attempts.

**Evidence:**

- [How to set a quiz pass mark](../../manuals/author/set-a-quiz-pass-mark.md)
- [How to choose what learners see after a quiz](../../manuals/author/show-incorrect-answers-after-a-quiz.md)
- [How to retake a quiz](../../manuals/learner/retake-a-quiz.md)
- [How to open a learner's quiz attempt](../../manuals/educator/open-a-quiz-attempt.md)
- [How to review a quiz attempt](../../manuals/educator/review-a-quiz-attempt.md)

## Messaging

**Claims:**

- (configurable per site, organisation, cohort or learner) Learners can message their educators in the LMS.
- Educators can message their learners through the LMS.
- Organisation admins can read a learner's conversations with educators, and each read is recorded in the audit log.
- A new message sends no email. The unread count in the header is the only signal.

**Evidence:**

- [How to choose who learners can message](../../manuals/admin/choose-who-learners-can-message.md)
- [How to start a conversation](../../manuals/learner/start-a-conversation.md)
- [How to message a learner](../../manuals/educator/message-a-learner.md)
- [How to reply to a message](../../manuals/learner/reply-to-a-message.md)
- [How to read a learner's conversations](../../manuals/educator/read-a-learners-conversations.md)

## Course sequencing

**Claims:**

- Items unlock in the order the author sets.
- Items unlock in order and cannot be skipped.
- A locked item cannot be opened by its URL.
- Self-assessments and quizzes are items in the same sequence, so they must be completed before later items open.
- A quiz that is not passed blocks the items after it.
- Courses can be split into parts, with progress shown per part.

**Evidence:**

- [How to continue a course](../../manuals/learner/continue-a-course.md)
- [How to set a quiz pass mark](../../manuals/author/set-a-quiz-pass-mark.md)

## Minimum learning time

**Claims:**

- (configurable per quiz) A quiz can require a minimum of learning time on the course before it can be started.
- (configurable per course part or topic) A topic or course part can require a minimum learning time before the learner moves on.
- Only active time on topics counts. Idle time and time on quizzes do not.
- Both rules are enforced on the server.
- Staff see the recorded learning time on the learner's course.

**Evidence:**

- [How to set a minimum learning time](../../manuals/author/set-a-minimum-learning-time.md)
- [How to meet a minimum learning time](../../manuals/learner/meet-a-minimum-learning-time.md)
- [How to see a learner's learning time](../../manuals/educator/see-a-learners-learning-time.md)

## Inactivity rule

**Claims:**

- (configurable per course part, topic or quiz) A presence rule can require interaction every 2 min 30 s on a topic, a quiz or a whole course part.
- (configurable per course part, topic or quiz) An inactive learner is warned, then sent to their dashboard or signed out.
- The server enforces it even if the tab is closed or JavaScript is off.
- Each automatic exit is recorded.

**Evidence:**

- [How to set an inactivity rule](../../manuals/author/set-an-inactivity-rule.md)
- [How to stay active on a timed page](../../manuals/learner/stay-active-on-a-timed-page.md)
- [How to review automatic exits](../../manuals/admin/review-automatic-exits.md)

## Pacing and deadlines

**Claims:**

- (configurable per site, organisation, course, cohort or learner registration) Courses are self-paced. Deadlines are not enforced unless staff switch that on.
- (configurable per site, organisation, course, cohort or learner registration) Where deadlines are enforced, a grace window can be set, and progress is never removed.
- Learners resume where they left off.
- (configurable per form) A learner can leave a form part-way through and come back to their saved answers.

**Evidence:**

- [How to set a deadline policy](../../manuals/admin/set-a-deadline-policy.md)
- [How to open a course](../../manuals/learner/open-a-course.md)
- [How to continue a course](../../manuals/learner/continue-a-course.md)
- [How to resume a form](../../manuals/learner/resume-a-form.md)

## Courseware structure

**Claims:**

- Courses are split into parts, topics and quizzes, with an outline in the course player.
- Each course page shows learning outcomes, difficulty, estimated duration, a description and a table of contents.
- (configurable per course) Reference material, such as regulations or a glossary, can be opened from any page of the course.
- A quiz's start page tells the learner the time limit, attempts left and any rules before they begin.

**Evidence:**

- [How to read a course's details page](../../manuals/learner/read-a-course-details-page.md)
- [How to open a course](../../manuals/learner/open-a-course.md)
- [How to view course content](../../manuals/educator/view-course-content.md)
- [How to take a timed quiz](../../manuals/learner/take-a-timed-quiz.md)
- [How to end a quiz attempt when the learner leaves](../../manuals/author/set-quiz-disturbance.md)
- [How to retake a quiz](../../manuals/learner/retake-a-quiz.md)

## Usability and accessibility

**Claims:**

- The educator interface works on phones and desktop, and every educator action works by keyboard.
- Text and borders are designed to meet WCAG contrast targets.
- Learner course lists and messages adapt to phones and tablets.
- Errors show a branded page with a way back into the course.

**Evidence:**

- [Mobile responsiveness](evidence/mobile-responsiveness.md)

## Audio and visual content

**Claims:**

- Content can embed video, audio, images and PDFs.
- Longer audio recordings can carry a written transcript.

**Evidence:**

- [How to add media to a topic](../../manuals/author/add-media-to-a-topic.md)

## Backups

**Claims:**

- The database is backed up every night, encrypted, and copied off the server. A weekly copy is kept as well.
- Daily backups are kept for 7 days and weekly backups for 28 days, locked against deletion or overwriting until then.
- A missed or failed backup raises an alert.
- Restoring a backup is tested every month.
- Database backups are encrypted before they leave the server.

**Evidence:**

- [Database backup procedure](evidence/database-backups.md)

## Hosting and data protection

**Claims:**

- First Class LS runs on Vultr in Johannesburg.
- Vultr's data centre is ISO 27001:2022 certified for its physical and hypervisor layers.
- Traffic is encrypted with HTTPS.
- Media files are private and reached through links that expire.

**Evidence:**

- [Hosting on Vultr](evidence/hosting.md)
