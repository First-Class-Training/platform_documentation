# SA-CATS 141.07.1.1: coherence matrix

## 1. Scope and use of First Class LS { #section-1 }

| Field | Value |
| --- | --- |
| What First Class LS is used for | Theory, enrichment, self-assessment, knowledge quizzes |
| What First Class LS is not used for | Formal exams, formal knowledge tests, practical training |
| Courses delivered through First Class LS | RPC MR, RPC FW, BVLOS, Instructor rating |
| Where the system is hosted | Vultr, Johannesburg. PCI-DSS compliant hosting provider  |

## How to read the matrix

- **Applies** is one of: `Yes`, `No`, `Partly`. A reason is given whenever it is `No` or `Partly`.
- **ATO/DTO responsibility** is what the approved training organisation (ATO) or designated training organisation (DTO) using First Class LS carries.
- **First Class LS capabilities** says what the system does. "(configurable per ...)" marks a capability the ATO/DTO or First Class switches on or sets, and at which level.

## 2. Coherence to the risk matrix

### Authentication { #authentication }

#### Risk category 1: Self declaration { #authentication-risk-category-1 .rc-1 }

**ATO/DTO responsibility:** None

**First Class LS capabilities:**

- A quiz can require a signed declaration before every attempt.
- The learner ticks a box and types their full name.
- The text shown, name typed, time and IP address are kept with the attempt.
- Learner must be signed in

**Proof:** [Authentication and identity](coherence-proof.md#authentication-and-identity), [Quiz declarations](coherence-proof.md#quiz-declarations)

#### Risk category 2: Logon via Unique password { #authentication-risk-category-2 .rc-2 }

**ATO/DTO responsibility:** None

**First Class LS capabilities:**

- Each learner logs in with their own email and password.
- Email must be verified before first login.
- Passwords need 10+ characters and reject common or numeric-only ones.
- Five failed logins lock the account for an hour.
- Passwords are cryptographically hashed and can't be queried from the database.

**Proof:** [Authentication and identity](coherence-proof.md#authentication-and-identity)

#### Risk category 3: Theory - Logon via Unique password and signature of forms, Practical - instructor signature and license no on forms { #authentication-risk-category-3 .rc-3 }

**ATO/DTO responsibility:** Runs practical training. The instructor signs the practical forms with their licence number, and these forms are kept outside First Class LS.

**First Class LS capabilities:** [See Risk Category 4](#authentication-risk-category-4)

#### Risk category 4: Knowledge Test - Logon via Unique password, Rigorous/undeniable identification (biometrics / proxy controlled \*/\* controlled exam environment) record taken before / during assessment, Examiner signature { #authentication-risk-category-4 .rc-4 }

**ATO/DTO responsibility:** All formal assessment procedures

**First Class LS capabilities:**

- Each learner logs in with their own email and password.
- Email must be verified before first login.
- Passwords need 10+ characters and reject common or numeric-only ones.
- Five failed logins lock the account for an hour.
- Passwords are securely hashed and can't be queried from the database.
- A quiz can require a signed declaration before every attempt.
- The learner ticks a box and types their full name.
- The text shown, name typed, time and IP address are kept with the attempt.

**Proof:** [Authentication and identity](coherence-proof.md#authentication-and-identity), [Quiz declarations](coherence-proof.md#quiz-declarations)

#### Risk category 5: SACAA Authorised exam center, proof of ID on entry { #authentication-risk-category-5 .rc-5 }

**ATO/DTO responsibility:** Formal exams are not run in First Class LS (see [section 1](#section-1)). Candidates write them at a SACAA authorised exam centre, with proof of ID on entry.

**First Class LS capabilities:**

- None

### Standards { #standards }

#### Risk category 1: Internally defined Policy { #standards-risk-category-1 .rc-1 }

**ATO/DTO responsibility:** Defines its own policy.

**First Class LS capabilities:** [Refer to Risk category 5](#standards-risk-category-5)

#### Risk category 2: Internally defined and potentially approved by SACAA { #standards-risk-category-2 .rc-2 }

**ATO/DTO responsibility:** Defines its own standards and seeks SACAA approval where needed.

**First Class LS capabilities:** [Refer to Risk category 5](#standards-risk-category-5)

#### Risk category 3: As per regulations { #standards-risk-category-3 .rc-3 }

[Refer to Risk category 5](#standards-risk-category-5)

#### Risk category 4: As per regulations { #standards-risk-category-4 .rc-4 }

[Refer to Risk category 5](#standards-risk-category-5)

#### Risk category 5: As per regulations { #standards-risk-category-5 .rc-5 }

**ATO/DTO responsibility:** Sets its standards as the regulations require.

**First Class LS capabilities:**

- Pass mark, time limit, attempt limit and question draw are set per quiz in the course files.
- Course files are version-controlled, so every setting change is recorded.

**Proof:** [Quiz settings and standards](coherence-proof.md#quiz-settings-and-standards), [Content version control](coherence-proof.md#content-version-control)

### Record keeping { #record-keeping }

#### Risk category 1: Self declaration / Attendance { #record-keeping-risk-category-1 .rc-1 }

**ATO/DTO responsibility:** None

**First Class LS capabilities:**

- The declaration record keeps the text shown, name typed, time and IP address for each attempt.
- Each learner's progress through a course is kept. Interactions are stored with timestamps

**Proof:** [Quiz declarations](coherence-proof.md#quiz-declarations), [Quiz attempt records](coherence-proof.md#quiz-attempt-records)

#### Risk category 2: Audit trail { #record-keeping-risk-category-2 .rc-2 }

**ATO/DTO responsibility:** None

**First Class LS capabilities:**

- An audit log records administrative changes, moderations and views of quiz questions.
- The audit log exports to CSV for an auditor.
- Quiz attempts cannot be changed or deleted from the admin.
- Full version history of all content changes using Git version control

**Proof:** [Audit log](coherence-proof.md#audit-log), [Quiz attempt records](coherence-proof.md#quiz-attempt-records), [Content version control](coherence-proof.md#content-version-control)

#### Risk category 3: All data kept for 5 years { #record-keeping-risk-category-3 .rc-3 }

[Refer to Risk category 5](#record-keeping-risk-category-5)

#### Risk category 4: All data kept for 5 years { #record-keeping-risk-category-4 .rc-4 }

[Refer to Risk category 5](#record-keeping-risk-category-5)

#### Risk category 5: All data kept for 5 years { #record-keeping-risk-category-5 .rc-5 }

**ATO/DTO responsibility:** Keeps the practical training records held outside First Class LS.

**First Class LS capabilities:**

- Learners are deactivated, never deleted, so progress and attempts are kept.
- Every quiz attempt is kept as its own record, re-sits included.
- Nothing expires records automatically.
- Only a superuser can erase a person, with a reason that goes in the audit log.

**Proof:** [Record retention](coherence-proof.md#record-retention), [Quiz attempt records](coherence-proof.md#quiz-attempt-records)

### Moderation { #moderation }

#### Risk category 1: None { #moderation-risk-category-1 .rc-1 }

Not applicable.

#### Risk category 2: Internal { #moderation-risk-category-2 .rc-2 }

**ATO/DTO responsibility:** [Refer to Risk category 5](#moderation-risk-category-5)

**First Class LS capabilities:**

- A mark moderator can award or remove the mark for one question, giving a reason.
- The system's own mark is kept beside the moderated one.
- Each change is recorded in the audit log with old and new marks.

**Proof:** [Mark moderation](coherence-proof.md#mark-moderation)

#### Risk category 3: Internal moderation and SACAA auditing { #moderation-risk-category-3 .rc-3 }

[Refer to Risk category 5](#moderation-risk-category-5)

#### Risk category 4: Internal moderation and SACAA auditing { #moderation-risk-category-4 .rc-4 }

[Refer to Risk category 5](#moderation-risk-category-5)

#### Risk category 5: Internal moderation and SACAA auditing { #moderation-risk-category-5 .rc-5 }

**ATO/DTO responsibility:** When appropriate, moderates marks, using the mark moderator role in First Class LS. First Class offers moderation as a service.

**First Class LS capabilities:**

- A mark moderator can award or remove the mark for one question, giving a reason.
- The system's own mark is kept beside the moderated one.
- Each change is recorded in the audit log with old and new marks.
- An audit log records administrative changes, moderations and views of quiz questions.
- The audit log exports to CSV for an auditor.

**Proof:** [Mark moderation](coherence-proof.md#mark-moderation), [Audit log](coherence-proof.md#audit-log)

### Assessment { #assessment }

#### Risk category 1: None { #assessment-risk-category-1 .rc-1 }

**ATO/DTO responsibility:** None

**First Class LS capabilities:**

- Not required at this risk category.

#### Risk category 2: Online knowledge test, random questions from master list or randomized question and answer order. { #assessment-risk-category-2 .rc-2 }

**ATO/DTO responsibility:** None

**First Class LS capabilities:** [Refer to Risk category 5](#assessment-risk-category-5)

#### Risk category 3: Online knowledge test, random questions from master list; Instructor verification of knowledge during practical testing prior to completion of forms { #assessment-risk-category-3 .rc-3 }

**ATO/DTO responsibility:** Runs practical testing and verifies the learner's knowledge before completing the forms.

**First Class LS capabilities:** [Refer to Risk category 5](#assessment-risk-category-5)

#### Risk category 4: Online knowledge test, random questions and answers from master list { #assessment-risk-category-4 .rc-4 }

**ATO/DTO responsibility:** None

**First Class LS capabilities:** [Refer to Risk category 5](#assessment-risk-category-5)

#### Risk category 5: As per regulations { #assessment-risk-category-5 .rc-5 }

**ATO/DTO responsibility:** Assesses as the regulations require.

**First Class LS capabilities:**

- Quizzes are taken online in the course player.
- A quiz can carry a pass mark, a time limit and an attempt limit.
- Scores are frozen on submission.
- A quiz page can draw a set number of questions at random from a larger pool.
- Pages, questions and answer options can be shuffled for each learner and each re-sit.
- Each attempt's served paper is recorded.
- A quiz with a time limit submits itself when time runs out, answered or not.
- A quiz can be set to fail an attempt with 0 when the learner signs out, goes inactive or leaves, and the end reason and time are recorded on the attempt.

**Proof:** [Quiz delivery and randomisation](coherence-proof.md#quiz-delivery-and-randomisation), [Quiz settings and standards](coherence-proof.md#quiz-settings-and-standards), [Quiz attempt records](coherence-proof.md#quiz-attempt-records), [Quiz time limits](coherence-proof.md#quiz-time-limits), [Quiz disturbance](coherence-proof.md#quiz-disturbance)

### Remediation { #remediation }

#### Risk category 1: None { #remediation-risk-category-1 .rc-1 }

Not applicable

#### Risk category 2: Any incorrect answers immediately remediated as per online database { #remediation-risk-category-2 .rc-2 }

**ATO/DTO responsibility:** None

**First Class LS capabilities:** [Refer to Risk category 5](#remediation-risk-category-5)

#### Risk category 3: Any incorrect answers immediately remediated as per online database for online or verbal discussion with learner { #remediation-risk-category-3 .rc-3 }

**ATO/DTO responsibility:** Discusses incorrect answers with the learner where needed.

**First Class LS capabilities:** [Refer to Risk category 5](#remediation-risk-category-5)

#### Risk category 4: Any incorrect answers immediately remediated { #remediation-risk-category-4 .rc-4 }

**ATO/DTO responsibility:** None

**First Class LS capabilities:** [Refer to Risk category 5](#remediation-risk-category-5)

#### Risk category 5: As per regulations { #remediation-risk-category-5 .rc-5 }

**ATO/DTO responsibility:** Remediates as the regulations require.

**First Class LS capabilities:**

- A quiz can list the questions the learner got wrong straight after submitting.
- A quiz can show the correct answers to questions the learner got wrong straight after submitting.
- Authorized educators can view a learner's quiz attempts.
- Learners can message their educators in the LMS.
- Educators can message their learners through the LMS

**Proof:** [Quiz results and remediation](coherence-proof.md#quiz-results-and-remediation), [Messaging](coherence-proof.md#messaging)

### Security Features { #security-features }

#### Risk category 1: Can match signature if warranted by audit { #security-features-risk-category-1 .rc-1 }

**ATO/DTO responsibility:** Matches the signature when an audit calls for it.

**First Class LS capabilities:**

- The declaration record keeps the typed name, time and IP address for each attempt.

**Proof:** [Quiz declarations](coherence-proof.md#quiz-declarations)

#### Risk category 2: Internal annual audit to database access and internal audit trail of results { #security-features-risk-category-2 .rc-2 }

**ATO/DTO responsibility:** None

**First Class LS capabilities:** [Refer to Risk category 5](#security-features-risk-category-5)

#### Risk category 3: Secure database of questions, annual audit of access to database theory: Online verification { #security-features-risk-category-3 .rc-3 }

**ATO/DTO responsibility:** None

**First Class LS capabilities:** [Refer to Risk category 5](#security-features-risk-category-5)

#### Risk category 4: Secure database of questions, annual audit of access to database { #security-features-risk-category-4 .rc-4 }

**ATO/DTO responsibility:** None

**First Class LS capabilities:** [Refer to Risk category 5](#security-features-risk-category-5)

#### Risk category 5: As per standard operating procedures { #security-features-risk-category-5 .rc-5 }

**ATO/DTO responsibility:** Follows its standard operating procedures.

**First Class LS capabilities:**

- Only staff with the Question bank viewer role see questions and answers.
- Every view of question detail is recorded in the audit log.
- Answers are not shown in the admin, even to superusers.
- First Class audits access to the question database every year.
- Learners log in with a verified email and their own password, and can be asked to sign a declaration before each attempt.

**Proof:** [Question bank security](coherence-proof.md#question-bank-security), [Authentication and identity](coherence-proof.md#authentication-and-identity), [Quiz declarations](coherence-proof.md#quiz-declarations)

## 3. Coherence to items (a) to (z)

### (a) the programme shall have an acceptable identification system and password as a minimum-security feature in alignment with the risk matrix; { #a data-toc-label="(a) Identification and password" }

**Applies:** Yes

**ATO/DTO responsibility:** None

**First Class LS capabilities:**

- Each learner logs in with their own email and password.
- Email must be verified before first login.
- Passwords need 10+ characters and reject common or numeric-only ones.
- Five failed logins lock the account for an hour.
- Passwords are cryptographically hashed and can't be queried from the database.
- (configurable per quiz) A quiz can require a signed declaration before every attempt.

**Proof:** [Authentication and identity](coherence-proof.md#authentication-and-identity), [Quiz declarations](coherence-proof.md#quiz-declarations)

### (b) when conducting an evaluation or knowledge test under risk category 4 to 5 of the risk matrix, then the programme shall take a minimum of 15 random identifiable photos, or a continuous video, or invigilator monitoring the student during the evaluation or knowledge test or have an automated exit from the exam & failure should the testee image change from the uploaded registration photo, or the testee moves out of the camera view, or an additional person comes into the camera view, or any voice/s can be heard; { #b data-toc-label="(b) Proctoring at risk categories 4 and 5" }

**Applies:** No. Evaluations and knowledge tests at risk categories 4 and 5 are not run in First Class LS (see [section 1](#section-1)).

**ATO/DTO responsibility:** All formal assessment procedures. 

**First Class LS capabilities:** Not Applicable

### (c) exam records shall be maintained and shall not be able to be deleted or manipulated; { #c data-toc-label="(c) Exam records kept and unchangeable" }

**Applies:** Yes

**ATO/DTO responsibility:** None

**First Class LS capabilities:**

- Every quiz attempt is kept as its own record, re-sits included.
- Each attempt keeps the paper served, the answers, the score, the pass or fail result and why it ended.
- Scores are frozen on submission and never recalculated, even if the quiz changes later.
- Quiz attempts cannot be added, changed or deleted in the admin by anyone, superusers included.
- When staff restart a learner's course, the earlier run's attempts, answers and scores are kept and cannot be changed.
- Only a superuser can erase a person, with a reason that goes in the audit log.

**Proof:** [Quiz attempt records](coherence-proof.md#quiz-attempt-records), [Quiz attempt limits and course restarts](coherence-proof.md#quiz-attempt-limits-and-course-restarts), [Record retention](coherence-proof.md#record-retention)

### (d) where applicable, an acceptable form of moderation must be demonstrated; if after moderation it is found the question was defective or not clear and the student is awarded the marks then a record from the moderator showing the student mark awarded must be kept with the results. however the marks on the system cannot be manipulated. { #d data-toc-label="(d) Moderation" }

**Applies:** Yes

**ATO/DTO responsibility:** When appropriate, moderates marks, using the mark moderator role in First Class LS. First Class offers moderation as a service.

**First Class LS capabilities:**

- A mark moderator can award or remove the mark for one question, giving a reason.
- The system's own mark is kept beside the moderated one.
- Each change is recorded in the audit log and the learner's history, with the old and new mark, the quiz score before and after, the moderator and the reason.
- The cohort report uses the moderated mark, shows the system's result beside it, and lists every change with who made it, when and why.
- The learner's results say the result was moderated.

**Proof:** [Mark moderation](coherence-proof.md#mark-moderation)

### (e) whenever a question is revised it shall be blocked from the random questions available to the student but, should remain in the system for audit purposes; { #e data-toc-label="(e) Revised questions" }

**Applies:** Yes

**ATO/DTO responsibility:** None

**First Class LS capabilities:**

- Quizzes are written in course files under git version control. Content cannot be viewed, edited or deleted in the admin.
- Any change to a question, typo fixes included, keeps the old version and records a new one with the git commit it came from.
- Only attempts started after the change are served the new version. Earlier attempts keep the version they were served.
- A question removed from the course files is retired, not deleted. It drops out of new papers and stays in the system for audit.
- Educators still see retired content, marked as retired.

**Proof:** [Content version control](coherence-proof.md#content-version-control), [Question revisions and retired content](coherence-proof.md#question-revisions-and-retired-content)

### (f) the programme information should have either a backup or be stored in different servers, in case of any eventualities happening; { #f data-toc-label="(f) Backup" }

**Applies:** Yes

**ATO/DTO responsibility:** None

**First Class LS capabilities:**

- Course content lives in git, separate from the database, and can be reloaded from it.
- The database is backed up every night, encrypted, and copied off the server. A weekly copy is kept as well.
- Daily backups are kept for 7 days and weekly backups for 28 days, locked against deletion or overwriting until then.
- A missed or failed backup raises an alert.
- Restoring a backup is tested every month.

**Proof:** [Backups](coherence-proof.md#backups), [Content version control](coherence-proof.md#content-version-control)

### (g) a register of course revisions and/or changes should be kept in a safe manner preferably with an additional backup; { #g data-toc-label="(g) Register of course revisions" }

**Applies:** Yes

**ATO/DTO responsibility:** None

**First Class LS capabilities:**

- Full version history of all content changes using Git version control.
- Git records every course change with author, time and diff. Even single letter changes can be pinpointed
- Only committed content can be loaded, so what learners see always matches a commit.
- Each content load is recorded against the git commit it used.
- Question versions keep the commit each came from.

**Proof:** [Content version control](coherence-proof.md#content-version-control), [Question revisions and retired content](coherence-proof.md#question-revisions-and-retired-content)

### (h) the programme shall assess the student when the exam/skills test time has lapsed regardless of the number of questions answered; { #h data-toc-label="(h) Assessed when time lapses" }

**Applies:** Yes

**ATO/DTO responsibility:** None

**First Class LS capabilities:**

- (configurable per quiz) A quiz with a time limit submits itself when time runs out, answered or not.
- The clock keeps running if the learner leaves, closes the tab or logs out.
- The learner sees a countdown, with warnings at 5 minutes and 1 minute.
- Nobody can pause or extend a quiz's time limit.
- Staff see whether an attempt was submitted by the learner, ran out of time, or was interrupted.

**Proof:** [Quiz time limits](coherence-proof.md#quiz-time-limits)

### (i) with the exception of timed modules trainees must be given adequate time to complete the training; { #i data-toc-label="(i) Adequate time" }

**Applies:** Yes

**ATO/DTO responsibility:** None

**First Class LS capabilities:**

- (configurable per site, organisation, course, cohort or learner registration) Courses are self-paced. Deadlines are not enforced unless staff switch that on.
- (configurable per site, organisation, course, cohort or learner registration) Where deadlines are enforced, a grace window can be set, and progress is never removed.
- Learners resume where they left off.
- A learner can leave a form part-way through and come back to their saved answers.

**Proof:** [Pacing and deadlines](coherence-proof.md#pacing-and-deadlines)

### (j) in the case where a minimum tutorial time applies, the programme shall not permit the student to write the accompanying knowledge test until those minimum tutorial course hours have been met and the course modules have been completed; { #j data-toc-label="(j) Minimum tutorial time" }

**Applies:** Yes

**ATO/DTO responsibility:** All formal assessment procedures

**First Class LS capabilities:**

- (configurable per quiz) A quiz can require a minimum of learning time on the course before it can be started.
- (configurable per course part or topic) A topic or course part can require a minimum learning time before the learner moves on.
- Only active time on topics counts. Idle time and time on quizzes do not.
- Items unlock in order, so earlier modules must be completed before the quiz.
- Both rules are enforced on the server.
- Staff see the recorded learning time on the learner's course.

**Proof:** [Minimum learning time](coherence-proof.md#minimum-learning-time), [Course sequencing](coherence-proof.md#course-sequencing)

### (k) program shall be built in a way not to allow fast forwarding to the knowledge test and any self-assessment must be completed; { #k data-toc-label="(k) No fast forwarding" }

**Applies:** Yes

**ATO/DTO responsibility:** All formal assessments

**First Class LS capabilities:**

- Items unlock in order and cannot be skipped.
- A locked item cannot be opened by its URL.
- Self-assessments and quizzes are items in the same sequence, so they must be completed before later items open.
- A quiz that is not passed blocks the items after it.

**Proof:** [Course sequencing](coherence-proof.md#course-sequencing)

### (l) the programme must regulate interaction during learning every 2 min and 30 seconds or logout the student automatically; { #l data-toc-label="(l) Interaction every 2 min 30 s" }

**Applies:** Yes

**ATO/DTO responsibility:** None

**First Class LS capabilities:**

- (configurable per course part, topic or quiz) A presence rule can require interaction every 2 min 30 s on a topic, a quiz or a whole course part.
- (configurable per course part, topic or quiz) An inactive learner is warned, then sent to their dashboard or signed out.
- The server enforces it even if the tab is closed or JavaScript is off.
- Each automatic exit is recorded.

**Proof:** [Inactivity rule](coherence-proof.md#inactivity-rule)

### (m) during exam/knowledge test any disturbance/logout is regarded as a fail; { #m data-toc-label="(m) Disturbance or logout is a fail" }

**Applies:** Yes

**ATO/DTO responsibility:** All formal assessments

**First Class LS capabilities:**

- (configurable per quiz) A quiz can be set to fail an attempt when the learner signs out, goes inactive or stays away past the timeout.
- The attempt ends even if the learner never returns.
- The end reason and time are recorded on the attempt.
- The learner is told the rule on the quiz's start page.

**Proof:** [Quiz disturbance](coherence-proof.md#quiz-disturbance)

### (n) an instructor or a subject matter expert shall be available to assist the learner, who is using the programme; { #n data-toc-label="(n) Instructor or subject matter expert available" }

**Applies:** Yes

**ATO/DTO responsibility:** Makes an instructor or subject matter expert available to assist learners. First Class offers this as a service.

**First Class LS capabilities:**

- (configurable per site, organisation, cohort or learner) Learners can message their educators in the LMS.
- Educators can message their learners through the LMS.
- Organisation admins can read a learner's conversations with educators, and each read is recorded in the audit log.
- A new message sends no email. The unread count in the header is the only signal.

**Proof:** [Messaging](coherence-proof.md#messaging)

### (o) the programme shall incorporate well-organized courseware with menus, modules and instructions; { #o data-toc-label="(o) Well-organised courseware" }

**Applies:** Yes

**ATO/DTO responsibility:** None

**First Class LS capabilities:**

- Courses are split into parts, topics and quizzes, with an outline in the course player.
- Courses can include reference material that can be accessed at any time, for example, copies of regulations, checklists and similar
- Each course page shows learning outcomes, difficulty, estimated duration, a description and a table of contents.
- (configurable per course) Reference material, such as regulations or a glossary, can be opened from any page of the course.
- A quiz's start page tells the learner the time limit, attempts left and any rules before they begin.

**Proof:** [Courseware structure](coherence-proof.md#courseware-structure)

### (p) the flow of information shall build and develop knowledge, skills and abilities in a logical order; { #p data-toc-label="(p) Logical order" }

**Applies:** Yes

**ATO/DTO responsibility:** None

**First Class LS capabilities:**

- Items unlock in the order the author sets.
- Courses can be split into parts, with progress shown per part.

**Proof:** [Course sequencing](coherence-proof.md#course-sequencing)

### (q) the usability of computer-based training systems in addressing software, human-computer interaction, and hardware factors shall be a primary consideration; { #q data-toc-label="(q) Usability" }

**Applies:** Yes

**ATO/DTO responsibility:** None

**First Class LS capabilities:**

- The educator interface works on phones and desktop, and every educator action works by keyboard.
- Text and borders are designed to meet WCAG contrast targets.
- Learner course lists and messages adapt to phones and tablets.
- Errors show a branded page with a way back into the course.
- The screens have not yet been tested with a screen reader.

**Proof:** [Usability and accessibility](coherence-proof.md#usability-and-accessibility)

### (r) the programme should include audio and visual instructions; { #r data-toc-label="(r) Audio and visual instructions" }

**Applies:** Yes

**ATO/DTO responsibility:** None

**First Class LS capabilities:**

- Content can embed video, audio, images and PDFs.
- Longer audio recordings can carry a written transcript.

**Proof:** [Audio and visual content](coherence-proof.md#audio-and-visual-content)

### (s) Where applicable, the e-learning online system shall be designed to administer formative and/or summative tests to make a judgment on learner achievement; { #s data-toc-label="(s) Formative and summative tests" }

**Applies:** Yes

**ATO/DTO responsibility:** Assesses as the regulations require.

**First Class LS capabilities:**

- (configurable per quiz) A quiz can carry a pass mark for summative tests, and the learner gets a pass or fail straight after submitting.
- (configurable per quiz) A quiz with no pass mark gives a score with no verdict, for self-assessment.

**Proof:** [Quiz results and remediation](coherence-proof.md#quiz-results-and-remediation)

### (t) the pass mark for the knowledge tests and exams shall be no less than the regulated or prescribed pass mark; { #t data-toc-label="(t) Pass mark" }

**Applies:** Yes

**ATO/DTO responsibility:** Sets its standards as the regulations require. All formal assessments

**First Class LS capabilities:**

- (configurable per quiz) Pass mark, time limit and attempt limit are set per quiz in the course files.
- (configurable per quiz page) The number of questions drawn at random from a pool is set per quiz page.
- Course files are version-controlled, so every setting change is recorded.

**Proof:** [Quiz settings and standards](coherence-proof.md#quiz-settings-and-standards), [Quiz delivery and randomisation](coherence-proof.md#quiz-delivery-and-randomisation), [Content version control](coherence-proof.md#content-version-control)

### (u) a learner is allowed a maximum of two re-writes thereafter, shall redo the course for readmission to the exam; { #u data-toc-label="(u) Two re-writes" }

**Applies:** Yes

**ATO/DTO responsibility:** All formal assessments

**First Class LS capabilities:**

- (configurable per quiz) A quiz can cap attempts, e.g. at three (first sitting plus two re-writes).
- A learner with no attempts left cannot retry, and the server refuses any attempt past the limit.
- A learner with no attempts left is flagged to educators as at risk.
- Staff can restart the course, giving a reason, and the learner redoes it from the start. The earlier run is kept and cannot be changed.
- Staff can give extra attempts, with a reason recorded in the audit log.
- The LMS does not restart a course automatically when attempts run out.

**Proof:** [Quiz attempt limits and course restarts](coherence-proof.md#quiz-attempt-limits-and-course-restarts)

### (v) a candidate shall receive their results after they have completed the exam and where the candidate is declared competent the system must remediate to 100%: { #v data-toc-label="(v) Results and remediation to 100%" }

**Applies:** Yes

**ATO/DTO responsibility:** Remediates as the regulations require.

**First Class LS capabilities:**

- Learners see their score and pass or fail straight after submitting.
- (configurable per quiz) A quiz can list the questions the learner got wrong straight after submitting.
- (configurable per quiz) A quiz can show the correct answers to questions the learner got wrong straight after submitting.
- Authorized educators can view a learner's quiz attempts.
- (configurable per site, organisation, cohort or learner) Learners can message their educators in the LMS.

**Proof:** [Quiz results and remediation](coherence-proof.md#quiz-results-and-remediation), [Messaging](coherence-proof.md#messaging)

### (w) the training programme and the system shall be approved by the Director; as per the risk matrix; { #w data-toc-label="(w) Approval by the Director" }

**Applies:** Yes

**ATO/DTO responsibility:** Obtains the Director's approval of the training programme and the system, as per the risk matrix.

**First Class LS capabilities:**

- None. Approval is a regulatory step, not an LMS capability.

### (x) identity management and authentication shall be built into the system; { #x data-toc-label="(x) Identity management and authentication" }

**Applies:** Yes

**ATO/DTO responsibility:** None

**First Class LS capabilities:**

- Accounts, email verification, password rules and lockout are built in.
- Passwords are cryptographically hashed and can't be queried from the database.
- Login and password reset don't reveal whether an email has an account.
- Staff access comes from roles, and pages outside a person's roles are refused.
- Multi-factor authentication is not built.

**Proof:** [Authentication and identity](coherence-proof.md#authentication-and-identity), [Roles and access control](coherence-proof.md#roles-and-access-control)

### (y) the system shall be hosted within the Republic and have information protection mechanisms; and { #y data-toc-label="(y) Hosted in the Republic, information protection" }

**Applies:** Yes

**ATO/DTO responsibility:** None

**First Class LS capabilities:**

- First Class LS runs on Vultr in Johannesburg.
- Vultr's data centre is ISO 27001:2022 certified for its physical and hypervisor layers.
- Traffic is encrypted with HTTPS.
- Passwords are hashed with Argon2.
- Staff see only what their roles allow, and each organisation's data is kept apart.
- Media files are private and reached through links that expire.
- Database backups are encrypted before they leave the server.

**Proof:** [Hosting and data protection](coherence-proof.md#hosting-and-data-protection), [Roles and access control](coherence-proof.md#roles-and-access-control), [Backups](coherence-proof.md#backups)

### (z) All information shall be kept for a minimum period of five (5) years. { #z data-toc-label="(z) Five-year retention" }

**Applies:** Yes

**ATO/DTO responsibility:** Keeps the practical training records held outside First Class LS.

**First Class LS capabilities:**

- Learners are deactivated, never deleted, so progress and attempts are kept.
- Every quiz attempt is kept as its own record, re-sits included.
- Nothing expires training records automatically.
- Only a superuser can erase a person, with a reason that goes in the audit log.
- Audit log entries are kept until an operator chooses to prune them.
- Some operational records are deleted automatically: sent email records after 30 days and referral link visits after 365 days.

**Proof:** [Record retention](coherence-proof.md#record-retention), [Quiz attempt records](coherence-proof.md#quiz-attempt-records), [Audit log](coherence-proof.md#audit-log)
