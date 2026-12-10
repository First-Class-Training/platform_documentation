# SA-CATS 141.07.1.1: coherence matrix, Moodle compared with First Class LS

Internal comparison only. Not part of the published site.

## About this comparison

- Moodle means Moodle LMS 4.5 LTS and 5.x, self-hosted unless stated. Labels used in the Moodle column:
    - **(core)**: ships with Moodle.
    - **(core, configurable ...)**: ships with Moodle but a teacher or admin has to set it, and can usually change it again.
    - **(plugin: name)**: third-party plugin. Not available on MoodleCloud, which allows no plugin installs.
    - <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> the system does not meet this point of the requirement, or only partly. Used in both columns, judged against the regulation, not against the other system.
    - **Not verified**: from general knowledge of Moodle, not confirmed during this research.
- The First Class LS column is copied from [the First Class LS coherence matrix](../docs/sacaa/sa-cats-141-07-1-1/coherence-matrix.md). Proof links are left out. Where a First Class LS cell has a <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> chip, the text after the chip was added by this comparison.
- Each row lines up the two systems' answers to one point of the requirement. Rows are limited to what the First Class LS coherence matrix covers, so Moodle features with no counterpart there are left out.
- The research ran on 2026-12-10 against docs.moodle.org, the moodle.org plugins directory (moodle.org blocked automated fetches, so the plugin evidence comes from the plugins' GitHub source) and moodle.com.

## 1. Scope

| Field | Moodle | First Class LS |
| --- | --- | --- |
| What it is | General-purpose open-source LMS. Self-hosted, hosted by a Moodle Partner, or MoodleCloud | Theory, enrichment, self-assessment, knowledge quizzes |
| Where the system is hosted | Depends on who hosts it. MoodleCloud offers only Sydney, Ireland and Oregon. A South African host means self-hosting or a South African hosting company or Moodle Partner | Vultr, Johannesburg. PCI-DSS compliant hosting provider |

## 2. Coherence to the risk matrix

### Authentication { #authentication }

#### Risk category 1: Self declaration { #authentication-risk-category-1 .rc-1 }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Declaration before an attempt | (plugin: quizaccess_honestycheck, The Open University) Blocks a quiz attempt from starting until the learner ticks a box to acknowledge a statement. | A quiz can require a signed declaration before every attempt. |
| What the learner does | Ticks a box. The statement is one fixed language string for the whole site (default text is about plagiarism), so a SACAA wording means editing the site's language strings. | The learner ticks a box and types their full name. |
| What is kept | <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> nothing per learner. The plugin keeps only an on/off setting per quiz. No name, time or IP address is kept with the declaration. | The text shown, name typed, time and IP address are kept with the attempt. |
| Signed in | (core) Learner must be signed in to take a quiz. | Learner must be signed in |

**References**

- https://moodle.org/plugins/quizaccess_honestycheck
- https://github.com/moodleou/moodle-quizaccess_honestycheck

#### Risk category 2: Logon via Unique password { #authentication-risk-category-2 .rc-2 }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Own login | (core) Each learner logs in with their own username and password. | Each learner logs in with their own email and password. |
| Email verification | (core) Email-based self-registration confirms the email address before first login. Accounts created by an admin or by upload skip this. Not verified. | Email must be verified before first login. |
| Password rules | (core, configurable per site) Minimum length plus required digits, lower case, upper case and symbols. Docs list defaults of 8 characters with one of each. | Passwords need 10+ characters and reject common or numeric-only ones. |
| Lockout | (core, configurable per site) Lock after a set number of failed logins, with an unlock link emailed and automatic unlock after a set time. | Five failed logins lock the account for an hour. |
| Password storage | (core) Hashed with SHA-512 from 4.3. Versions 2.3 to 4.2 used bcrypt. | Passwords are cryptographically hashed and can't be queried from the database. |

**References**

- https://docs.moodle.org/503/en/Site_security_settings
- https://docs.moodle.org/503/en/Password_policy
- https://docs.moodle.org/en/Password_hashing

#### Risk category 3: Theory - Logon via Unique password and signature of forms, Practical - instructor signature and license no on forms { #authentication-risk-category-3 .rc-3 }

Both systems: [See Risk Category 4](#authentication-risk-category-4)

#### Risk category 4: Knowledge Test - Logon via Unique password, Rigorous/undeniable identification (biometrics / proxy controlled \*/\* controlled exam environment) record taken before / during assessment, Examiner signature { #authentication-risk-category-4 .rc-4 }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Own login | (core) Each learner logs in with their own username and password. | Each learner logs in with their own email and password. |
| Email verification | (core) Self-registration confirms the email. Admin-created accounts skip this. Not verified. | Email must be verified before first login. |
| Password rules | (core, configurable per site) Password policy. | Passwords need 10+ characters and reject common or numeric-only ones. |
| Lockout | (core, configurable per site) Account lockout. | Five failed logins lock the account for an hour. |
| Password storage | (core) SHA-512 from 4.3. | Passwords are securely hashed and can't be queried from the database. |
| Declaration before an attempt | (plugin: quizaccess_honestycheck) Tick box only. | A quiz can require a signed declaration before every attempt. |
| What the learner does | Ticks a box. | The learner ticks a box and types their full name. |
| What is kept | <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> nothing per learner. | The text shown, name typed, time and IP address are kept with the attempt. |

**References**

- https://docs.moodle.org/403/en/Multi-factor_authentication
- https://docs.moodle.org/503/en/Quiz_settings
- https://docs.moodle.org/en/Safe_exam_browser
- https://moodle.org/plugins/quizaccess_proctoring
- https://github.com/eLearning-BS23/moodle-quizaccess_proctoring

#### Risk category 5: SACAA Authorised exam center, proof of ID on entry { #authentication-risk-category-5 .rc-5 }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Proof of ID at an exam centre | None. Outside any LMS. | None |

### Standards { #standards }

#### Risk category 1: Internally defined Policy { #standards-risk-category-1 .rc-1 }

Both systems: [Refer to Risk category 5](#standards-risk-category-5)

#### Risk category 2: Internally defined and potentially approved by SACAA { #standards-risk-category-2 .rc-2 }

Both systems: [Refer to Risk category 5](#standards-risk-category-5)

#### Risk category 3: As per regulations { #standards-risk-category-3 .rc-3 }

Both systems: [Refer to Risk category 5](#standards-risk-category-5)

#### Risk category 4: As per regulations { #standards-risk-category-4 .rc-4 }

Both systems: [Refer to Risk category 5](#standards-risk-category-5)

#### Risk category 5: As per regulations { #standards-risk-category-5 .rc-5 }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Where standards are set | (core, configurable per quiz) Grade to pass, time limit, attempts allowed and random question draws are set in each quiz's settings in the web interface. | Pass mark, time limit, attempt limit and question draw are set per quiz in the course files. |
| Record of changes | <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> settings live in the database and anyone with editing rights can change them. Changes show up only as "course module updated" log entries, with no version history. | Course files are version-controlled, so every setting change is recorded. |

**References**

- https://docs.moodle.org/503/en/Quiz_settings
- https://docs.moodle.org/500/en/Logging

### Record keeping { #record-keeping }

#### Risk category 1: Self declaration / Attendance { #record-keeping-risk-category-1 .rc-1 }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Declaration record | <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> no core self-declaration. The honesty-check plugin enforces a tick box but keeps no record of it. | The declaration record keeps the text shown, name typed, time and IP address for each attempt. |
| Progress and attendance | (core) The log records logins, course views, activity views and activity completion with timestamps. (core, configurable per course) Activity and course completion record each learner's progress. | Each learner's progress through a course is kept. Interactions are stored with timestamps |

**References**

- https://github.com/moodleou/moodle-quizaccess_honestycheck
- https://docs.moodle.org/500/en/Logging
- https://docs.moodle.org/503/en/Activity_completion_settings

#### Risk category 2: Audit trail { #record-keeping-risk-category-2 .rc-2 }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Audit log | (core) Events are written to the Standard log store, on by default. An External database log store can send the same logs to a separate database. (core) The Grade history report shows grade changes by student, grade item and grader. | An audit log records administrative changes, moderations and views of quiz questions. |
| Export | (core) Logs and grade history can be downloaded as CSV. Not verified for logs. | The audit log exports to CSV for an auditor. |
| Quiz attempts protected | <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> teachers and managers can delete quiz attempts from the quiz results report (mod/quiz:deleteattempts, on for those roles by default). | Quiz attempts cannot be changed or deleted from the admin. |
| Content history | <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> no version history apart from question versions. Edits to pages, files and settings are logged as events but earlier content is not kept. | Full version history of all content changes using Git version control |

**References**

- https://docs.moodle.org/500/en/Logging
- https://docs.moodle.org/500/en/Grade_history
- https://docs.moodle.org/en/Quiz_grades_report
- https://docs.moodle.org/en/Capabilities/mod/quiz:deleteattempts

#### Risk category 3: All data kept for 5 years { #record-keeping-risk-category-3 .rc-3 }

Both systems: [Refer to Risk category 5](#record-keeping-risk-category-5)

#### Risk category 4: All data kept for 5 years { #record-keeping-risk-category-4 .rc-4 }

Both systems: [Refer to Risk category 5](#record-keeping-risk-category-5)

#### Risk category 5: All data kept for 5 years { #record-keeping-risk-category-5 .rc-5 }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Learners leaving | (core, configurable per site) Users can be suspended rather than deleted. Not verified. | Learners are deactivated, never deleted, so progress and attempts are kept. |
| Quiz attempts kept | <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> teachers can delete quiz attempts, and course reset can delete all attempts in a course. Not verified for course reset. | Every quiz attempt is kept as its own record, re-sits included. |
| Automatic expiry | (core, configurable per site) Log lifetime and grade history lifetime can be set. Whether the defaults keep logs forever was not verified. (core, configurable per context) The Data privacy tool sets a retention period for categories, courses and activities. Expired data is listed for deletion and removed only after a privacy officer confirms it. | Nothing expires records automatically. |
| Erasing a person | <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> learners can ask for their data to be deleted. If the site approves such requests automatically, exam records can go before 5 years. | Only a superuser can erase a person, with a reason that goes in the audit log. |

**References**

- https://docs.moodle.org/501/en/admin/tool/dataprivacy/datadeletion
- https://docs.moodle.org/500/en/Grade_history
- https://docs.moodle.org/en/Quiz_grades_report
- https://docs.moodle.org/en/Reset_course

### Moderation { #moderation }

#### Risk category 1: None { #moderation-risk-category-1 .rc-1 }

Not applicable.

#### Risk category 2: Internal { #moderation-risk-category-2 .rc-2 }

Both systems: [Refer to Risk category 5](#moderation-risk-category-5)

#### Risk category 3: Internal moderation and SACAA auditing { #moderation-risk-category-3 .rc-3 }

Both systems: [Refer to Risk category 5](#moderation-risk-category-5)

#### Risk category 4: Internal moderation and SACAA auditing { #moderation-risk-category-4 .rc-4 }

Both systems: [Refer to Risk category 5](#moderation-risk-category-5)

#### Risk category 5: Internal moderation and SACAA auditing { #moderation-risk-category-5 .rc-5 }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Changing a question's mark | (core) "Make comment or override mark" on a question in a learner's attempt sets a new mark and a comment. <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> no moderator role, as anyone with grading rights can change marks, and a reason is optional. | A mark moderator can award or remove the mark for one question, giving a reason. |
| System mark kept | (core) The attempt's response history shows each grading step, including the automatic mark and the override with who and when. Not verified. | The system's own mark is kept beside the moderated one. |
| Record of the change | (core) The gradebook's Grade history report keeps old and new grades and the grader. <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> it can show the learner as the grader for automatically graded quizzes. | Each change is recorded in the audit log with old and new marks. |
| Audit log | (core) Standard log. <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> grade history can be turned off or pruned, and quiz attempts can be deleted. | An audit log records administrative changes, moderations and views of quiz questions. |
| Export | (core) Grade history exports to CSV. | The audit log exports to CSV for an auditor. |

**References**

- https://www.waikato.ac.nz/elearning-resources/moodle/grades/manual-grading
- https://docs.moodle.org/en/Quiz_grades_report
- https://docs.moodle.org/500/en/Grade_history

### Assessment { #assessment }

#### Risk category 1: None { #assessment-risk-category-1 .rc-1 }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Assessment | Not required at this risk category. | Not required at this risk category. |

#### Risk category 2: Online knowledge test, random questions from master list or randomized question and answer order. { #assessment-risk-category-2 .rc-2 }

Both systems: [Refer to Risk category 5](#assessment-risk-category-5)

#### Risk category 3: Online knowledge test, random questions from master list; Instructor verification of knowledge during practical testing prior to completion of forms { #assessment-risk-category-3 .rc-3 }

Both systems: [Refer to Risk category 5](#assessment-risk-category-5)

#### Risk category 4: Online knowledge test, random questions and answers from master list { #assessment-risk-category-4 .rc-4 }

Both systems: [Refer to Risk category 5](#assessment-risk-category-5)

#### Risk category 5: As per regulations { #assessment-risk-category-5 .rc-5 }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Online quizzes | (core) Quizzes run online. | Quizzes are taken online in the course player. |
| Pass mark, time and attempts | (core, configurable per quiz) Grade to pass, time limit and attempts allowed. | A quiz can carry a pass mark, a time limit and an attempt limit. |
| Scores fixed | <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> regrades and overrides can change stored scores. | Scores are frozen on submission. |
| Random draw | (core, configurable per quiz) A random question slot draws from a question bank category. "Each attempt builds on the last" must be off for a fresh draw on each re-sit. | A quiz page can draw a set number of questions at random from a larger pool. |
| Shuffling | (core, configurable per quiz) Shuffle answer options within questions. Page order and question order on a page can also be shuffled. Not verified. | Pages, questions and answer options can be shuffled for each learner and each re-sit. |
| Paper served | (core) Each attempt stores the questions served, the responses and the step history. | Each attempt's served paper is recorded. |
| Time runs out | (core, configurable per quiz) "When time expires: open attempts are submitted automatically" is the default. | A quiz with a time limit submits itself when time runs out, answered or not. |
| Fail on leaving | <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> no core way to fail an attempt when the learner signs out, goes idle or leaves. Moodle's own docs warn that a session timeout during a quiz can lose answers. Safe Exam Browser locks down the browser but doesn't record a fail. | A quiz can be set to fail an attempt with 0 when the learner signs out, goes inactive or leaves, and the end reason and time are recorded on the attempt. |

**References**

- https://docs.moodle.org/503/en/Quiz_settings
- https://docs.moodle.org/502/en/Random_question_type
- https://docs.moodle.org/503/en/E-examination_quick_guide
- https://docs.moodle.org/501/en/Session_handling
- https://docs.moodle.org/en/Safe_exam_browser

### Remediation { #remediation }

#### Risk category 1: None { #remediation-risk-category-1 .rc-1 }

Not applicable

#### Risk category 2: Any incorrect answers immediately remediated as per online database { #remediation-risk-category-2 .rc-2 }

Both systems: [Refer to Risk category 5](#remediation-risk-category-5)

#### Risk category 3: Any incorrect answers immediately remediated as per online database for online or verbal discussion with learner { #remediation-risk-category-3 .rc-3 }

Both systems: [Refer to Risk category 5](#remediation-risk-category-5)

#### Risk category 4: Any incorrect answers immediately remediated { #remediation-risk-category-4 .rc-4 }

Both systems: [Refer to Risk category 5](#remediation-risk-category-5)

#### Risk category 5: As per regulations { #remediation-risk-category-5 .rc-5 }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Questions got wrong | (core, configurable per quiz) Review options can show whether each answer was correct, straight after the attempt, later while the quiz is open, or after it closes. | A quiz can list the questions the learner got wrong straight after submitting. |
| Correct answers | (core, configurable per quiz) Review options can show the right answer and feedback for every question. <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> not only for the questions the learner got wrong. Not verified. | A quiz can show the correct answers to questions the learner got wrong straight after submitting. |
| Staff view attempts | (core) Teachers can view every learner's attempts in the quiz reports. | Authorized educators can view a learner's quiz attempts. |
| Learner to educator | (core) Messaging between learners and teachers, on by default. | Learners can message their educators in the LMS. |
| Educator to learner | (core) Teachers message selected participants from the Participants page. | Educators can message their learners through the LMS |

**References**

- https://docs.moodle.org/503/en/Quiz_settings
- https://docs.moodle.org/503/en/Question_behaviours
- https://docs.moodle.org/503/en/Messaging

### Security Features { #security-features }

#### Risk category 1: Can match signature if warranted by audit { #security-features-risk-category-1 .rc-1 }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Signature to match | <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> no stored declaration to match. The log has the "attempt started" event with time and IP address. | The declaration record keeps the typed name, time and IP address for each attempt. |

**References**

- https://github.com/moodleou/moodle-quizaccess_honestycheck
- https://docs.moodle.org/500/en/Logging

#### Risk category 2: Internal annual audit to database access and internal audit trail of results { #security-features-risk-category-2 .rc-2 }

Both systems: [Refer to Risk category 5](#security-features-risk-category-5)

#### Risk category 3: Secure database of questions, annual audit of access to database theory: Online verification { #security-features-risk-category-3 .rc-3 }

Both systems: [Refer to Risk category 5](#security-features-risk-category-5)

#### Risk category 4: Secure database of questions, annual audit of access to database { #security-features-risk-category-4 .rc-4 }

Both systems: [Refer to Risk category 5](#security-features-risk-category-5)

#### Risk category 5: As per standard operating procedures { #security-features-risk-category-5 .rc-5 }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Who sees questions | (core) Question bank access is controlled by role capabilities. By default editing teachers manage questions in their own courses, and new 5.1 installs let non-editing teachers use them. | Only staff with the Question bank viewer role see questions and answers. |
| Question views logged | (core) Question previews and edits are logged as events. Not verified that every view is logged. | Every view of question detail is recorded in the audit log. |
| Answers hidden from admins | <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> anyone who can edit a course's questions, and site admins, can see every question with its answers. | Answers are not shown in the admin, even to superusers. |
| Annual access audit | <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> a procedure for whoever runs the site, not a Moodle feature. | First Class audits access to the question database every year. |
| Learner login and declaration | (core) Login, password policy, lockout and MFA as in [Authentication](#authentication). No recorded declaration. | Learners log in with a verified email and their own password, and can be asked to sign a declaration before each attempt. |

**References**

- https://docs.moodle.org/405/en/Question_bank
- https://docs.moodle.org/503/en/Question_banks
- https://docs.moodle.org/500/en/Logging

## 3. Coherence to items (a) to (z)

### (a) the programme shall have an acceptable identification system and password as a minimum-security feature in alignment with the risk matrix; { #a data-toc-label="(a) Identification and password" }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Own login | (core) Each learner logs in with their own username and password. | Each learner logs in with their own email and password. |
| Email verification | (core) Self-registration confirms the email. Not verified. | Email must be verified before first login. |
| Password rules | (core, configurable per site) Password policy. | Passwords need 10+ characters and reject common or numeric-only ones. |
| Lockout | (core, configurable per site) Account lockout. | Five failed logins lock the account for an hour. |
| Password storage | (core) SHA-512 from 4.3. | Passwords are cryptographically hashed and can't be queried from the database. |
| Declaration | (plugin: quizaccess_honestycheck) Tick box before each attempt, with no record kept. | (configurable per quiz) A quiz can require a signed declaration before every attempt. |

**References**

- https://docs.moodle.org/503/en/Site_security_settings
- https://docs.moodle.org/en/Password_hashing
- https://docs.moodle.org/403/en/Multi-factor_authentication
- https://docs.moodle.org/503/en/E-examination_quick_guide
- https://moodle.org/plugins/quizaccess_honestycheck

### (b) when conducting an evaluation or knowledge test under risk category 4 to 5 of the risk matrix, then the programme shall take a minimum of 15 random identifiable photos, or a continuous video, or invigilator monitoring the student during the evaluation or knowledge test or have an automated exit from the exam & failure should the testee image change from the uploaded registration photo, or the testee moves out of the camera view, or an additional person comes into the camera view, or any voice/s can be heard; { #b data-toc-label="(b) Proctoring at risk categories 4 and 5" }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Overall | <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> core Moodle has no webcam proctoring. Safe Exam Browser support is a browser lockdown, not identity proctoring. SEB Server 2.1+ (outside Moodle) adds screen-only proctoring. | Not Applicable <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> "Not applicable" only holds because formal tests at risk categories 4 and 5 are not run in First Class LS. Nothing is built: no photos, video, invigilator monitoring or automated exit. |

**References**

- https://docs.moodle.org/en/Safe_exam_browser
- https://seb-server.readthedocs.io/en/latest/screen_proctoring.html
- https://moodle.org/plugins/quizaccess_proctoring
- https://github.com/eLearning-BS23/moodle-quizaccess_proctoring

### (c) exam records shall be maintained and shall not be able to be deleted or manipulated; { #c data-toc-label="(c) Exam records kept and unchangeable" }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Each attempt kept | (core) Every quiz attempt is its own record. | Every quiz attempt is kept as its own record, re-sits included. |
| What an attempt holds | (core) Questions served, responses, step history and grade. | Each attempt keeps the paper served, the answers, the score, the pass or fail result and why it ended. |
| Scores fixed | (core) Quiz version pinning and question versioning stop later edits overwriting what was served. <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> regrading changes stored marks, and manual and gradebook overrides change the result. | Scores are frozen on submission and never recalculated, even if the quiz changes later. |
| Attempts can't be deleted | <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> teachers and managers can delete attempts from the quiz results report (mod/quiz:deleteattempts, on for those roles by default). Removing it from those roles helps, but site admins keep it. | Quiz attempts cannot be added, changed or deleted in the admin by anyone, superusers included. |
| Restarting a course | <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> course reset can delete all quiz attempts. Not verified. | When staff restart a learner's course, the earlier run's attempts, answers and scores are kept and cannot be changed. |
| Erasing a person | <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> approved data deletion requests remove learner data. | Only a superuser can erase a person, with a reason that goes in the audit log. |

**References**

- https://docs.moodle.org/en/Quiz_grades_report
- https://docs.moodle.org/en/Capabilities/mod/quiz:deleteattempts
- https://docs.moodle.org/501/en/admin/tool/dataprivacy/datadeletion
- https://github.com/eLearning-BS23/moodle-quizaccess_proctoring

### (d) where applicable, an acceptable form of moderation must be demonstrated; if after moderation it is found the question was defective or not clear and the student is awarded the marks then a record from the moderator showing the student mark awarded must be kept with the results. however the marks on the system cannot be manipulated. { #d data-toc-label="(d) Moderation" }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Changing a question's mark | (core) "Make comment or override mark" sets a new mark on one question with an optional comment. <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> a reason is optional, and there is no separate moderator role. | A mark moderator can award or remove the mark for one question, giving a reason. |
| System mark kept | (core) The attempt's response history keeps the earlier steps. Not verified. <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> the system mark can itself be changed by regrade or override. | The system's own mark is kept beside the moderated one. |
| Record of the change | (core) The Grade history report keeps old and new grades and the grader, exported to CSV. <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> grade history can be turned off or pruned. | Each change is recorded in the audit log and the learner's history, with the old and new mark, the quiz score before and after, the moderator and the reason. |
| Report of moderated results | — | The cohort report uses the moderated mark, shows the system's result beside it, and lists every change with who made it, when and why. |
| Learner told | — | The learner's results say the result was moderated. |

**References**

- https://www.waikato.ac.nz/elearning-resources/moodle/grades/manual-grading
- https://docs.moodle.org/en/Quiz_grades_report
- https://docs.moodle.org/500/en/Grade_history

### (e) whenever a question is revised it shall be blocked from the random questions available to the student but, should remain in the system for audit purposes; { #e data-toc-label="(e) Revised questions" }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Where questions are edited | (core) In the question bank in the web interface, with no link to an external change record. | Quizzes are written in course files under git version control. Content cannot be viewed, edited or deleted in the admin. |
| Old versions kept | (core, from 4.0) Every edit creates a new version. History is in the question bank's Actions menu. <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> unused questions and versions can be deleted outright. | Any change to a question, typo fixes included, keeps the old version and records a new one with the git commit it came from. |
| Which version is served | (core) A random draw always uses the latest Ready version, so a revised question replaces its earlier version in new draws. A fixed slot can be pinned to a version or set to "Always latest". Only Ready (not Draft) questions can be added to a quiz. | Only attempts started after the change are served the new version. Earlier attempts keep the version they were served. |
| Removed questions | (core) Deleting a question a quiz still uses hides it instead of removing it. | A question removed from the course files is retired, not deleted. It drops out of new papers and stays in the system for audit. |
| Seeing removed questions | (core) Hidden questions show with "Also show old questions". | Educators still see retired content, marked as retired. |

**References**

- https://docs.moodle.org/503/en/Question_banks
- https://docs.moodle.org/405/en/Question_bank
- https://docs.moodle.org/502/en/Random_question_type

### (f) the programme information should have either a backup or be stored in different servers, in case of any eventualities happening; { #f data-toc-label="(f) Backup" }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Content separate from database | <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> content lives in the Moodle database and moodledata. | Course content lives in git, separate from the database, and can be reloaded from it. |
| What is backed up | (core, configurable per site) Automated course backups on chosen days, run by cron, saved to another drive or machine if set. <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> course backups are not a full site backup. The database and moodledata need backing up by the host. | The database is backed up every night, encrypted, and copied off the server. A weekly copy is kept as well. |
| How long backups are kept | (core, configurable per site) Old backups are deleted after a set number of days, with a minimum number kept. | Daily backups are kept for 7 days and weekly backups for 28 days, locked against deletion or overwriting until then. |
| Alerts | (core) Moodle emails the admin a summary after each automated backup run. Run logs are under Reports > Backups. | A missed or failed backup raises an alert. |
| Restore testing | Depends on the host. Partner hosting usually includes backups and restores. Details vary by partner. | Restoring a backup is tested every month. |

**References**

- https://docs.moodle.org/en/Automated_course_backup
- https://moodle.com/services/hosting/

### (g) a register of course revisions and/or changes should be kept in a safe manner preferably with an additional backup; { #g data-toc-label="(g) Register of course revisions" }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Version history | <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> no version history for course pages, activities, files or settings. A register would be kept by hand or rebuilt from logs and backups. | Full version history of all content changes using Git version control. |
| Who, when and what changed | (core) Course and activity edits are logged as events with who and when, but not what changed. Not verified at this level of detail. | Git records every course change with author, time and diff. Even single letter changes can be pinpointed |
| What learners see matches a record | — | Only committed content can be loaded, so what learners see always matches a commit. |
| Content loads recorded | — | Each content load is recorded against the git commit it used. |
| Question versions | (core) Question versions (see [item (e)](#e)). | Question versions keep the commit each came from. |

**References**

- https://docs.moodle.org/500/en/Logging
- https://docs.moodle.org/503/en/Question_banks

### (h) the programme shall assess the student when the exam/skills test time has lapsed regardless of the number of questions answered; { #h data-toc-label="(h) Assessed when time lapses" }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Auto-submit | (core, configurable per quiz) With a time limit, "When time expires" defaults to submitting open attempts automatically with whatever is answered. <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> teachers can choose a grace period or "must be submitted before time expires, or not counted" instead. | (configurable per quiz) A quiz with a time limit submits itself when time runs out, answered or not. |
| Learner leaves | (core) If the browser is closed, the attempt is finalised later by the scheduled task (cron), not exactly when time runs out. | The clock keeps running if the learner leaves, closes the tab or logs out. |
| Countdown | (core) Countdown timer in the quiz navigation. JavaScript must be on for the timer. | The learner sees a countdown, with warnings at 5 minutes and 1 minute. |
| Extending time | <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> time limits can be extended per user or group through overrides. | Nobody can pause or extend a quiz's time limit. |
| How the attempt ended | — | Staff see whether an attempt was submitted by the learner, ran out of time, or was interrupted. |

**References**

- https://docs.moodle.org/503/en/Quiz_settings
- https://docs.moodle.org/503/en/E-examination_quick_guide

### (i) with the exception of timed modules trainees must be given adequate time to complete the training; { #i data-toc-label="(i) Adequate time" }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Self-paced | (core) Courses are self-paced unless the teacher sets dates. | (configurable per site, organisation, course, cohort or learner registration) Courses are self-paced. Deadlines are not enforced unless staff switch that on. |
| Deadlines and extensions | (core, configurable per activity and course) Open and close dates on activities, course end dates and enrolment end dates. Per-user and per-group overrides extend quiz dates. | (configurable per site, organisation, course, cohort or learner registration) Where deadlines are enforced, a grace window can be set, and progress is never removed. |
| Resuming | (core) Learners resume where they left off. | Learners resume where they left off. |
| Saved partial answers | — | A learner can leave a form part-way through and come back to their saved answers. |

**References**

- https://docs.moodle.org/503/en/Quiz_settings
- https://docs.moodle.org/503/en/Course_completion_settings

### (j) in the case where a minimum tutorial time applies, the programme shall not permit the student to write the accompanying knowledge test until those minimum tutorial course hours have been met and the course modules have been completed; { #j data-toc-label="(j) Minimum tutorial time" }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Minimum time before the quiz | <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> core restrict access has no time-spent condition. (plugin: availability_dedicationtime) Restricts an activity until the learner has spent a set number of hours or minutes in the course. | (configurable per quiz) A quiz can require a minimum of learning time on the course before it can be started. |
| Minimum time on a topic | — | (configurable per course part or topic) A topic or course part can require a minimum learning time before the learner moves on. |
| What time counts | <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> the plugin needs block_dedication, which estimates session time from log entries in a scheduled task, so it lags and does not separate active time on content. | Only active time on topics counts. Idle time and time on quizzes do not. |
| Modules completed first | (core, configurable per activity) Restrict access gates a quiz on completion of earlier activities, grades, dates or groups. | Items unlock in order, so earlier modules must be completed before the quiz. |
| Enforced on the server | (core) Restrict access is checked by the server. Not verified. | Both rules are enforced on the server. |
| Time shown to staff | (plugin: block_dedication) Shows estimated time in the course. Not verified. | Staff see the recorded learning time on the learner's course. |

**References**

- https://docs.moodle.org/500/en/Restrict_access
- https://moodle.org/plugins/availability_dedicationtime

### (k) program shall be built in a way not to allow fast forwarding to the knowledge test and any self-assessment must be completed; { #k data-toc-label="(k) No fast forwarding" }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Items in order | (core, configurable per activity or section) Restrict access on activity completion stops later activities opening until earlier ones are complete. <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> it has to be set up activity by activity, is not on by default, and course editors can remove it. | Items unlock in order and cannot be skipped. |
| Locked item by URL | (core) Restricted activities can't be opened directly. Not verified. | A locked item cannot be opened by its URL. |
| Self-assessments in the sequence | (core, configurable) Self-assessments can be completion conditions for later activities. | Self-assessments and quizzes are items in the same sequence, so they must be completed before later items open. |
| Failed quiz blocks later items | (core, configurable per quiz) Quiz completion can require a passing grade, so later activities stay locked until it is passed. | A quiz that is not passed blocks the items after it. |

**References**

- https://docs.moodle.org/500/en/Restrict_access
- https://docs.moodle.org/503/en/Activity_completion_settings
- https://docs.moodle.org/503/en/Quiz_settings

### (l) the programme must regulate interaction during learning every 2 min and 30 seconds or logout the student automatically; { #l data-toc-label="(l) Interaction every 2 min 30 s" }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Interaction check | <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> the core session timeout counts page loads, not interaction. It is site-wide, not per course or activity. Whether 2 min 30 s is an available value was not verified. No plugin was found that checks interaction every 2 min 30 s. (plugin: local_session_keepalive) does the opposite, keeping sessions alive. | (configurable per course part, topic or quiz) A presence rule can require interaction every 2 min 30 s on a topic, a quiz or a whole course part. |
| What happens when idle | (core, configurable per site) The user is warned, then logged out. <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> a short timeout risks losing quiz answers, as Moodle's own docs warn. | (configurable per course part, topic or quiz) An inactive learner is warned, then sent to their dashboard or signed out. |
| Enforcement | (core) The session ends on the server. <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> idle SCORM packages have been reported not to time out. | The server enforces it even if the tab is closed or JavaScript is off. |
| Exits recorded | (core) Logouts are logged. Not verified for timeouts. | Each automatic exit is recorded. |

**References**

- https://docs.moodle.org/501/en/Session_handling
- https://moodle.org/plugins/local_session_keepalive
- https://moodle.org/mod/forum/discuss.php?d=436628

### (m) during exam/knowledge test any disturbance/logout is regarded as a fail; { #m data-toc-label="(m) Disturbance or logout is a fail" }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Fail on logout or disturbance | <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> no core or researched plugin fails an attempt on logout or disturbance. Safe Exam Browser makes leaving the exam harder but doesn't record a fail. | (configurable per quiz) A quiz can be set to fail an attempt when the learner signs out, goes inactive or stays away past the timeout. |
| Learner never returns | (core, configurable per quiz) A logout leaves the attempt open until time runs out. "Must be submitted before time expires, or not counted" means an abandoned attempt never counts, which isn't the same as a recorded fail. | The attempt ends even if the learner never returns. |
| End reason recorded | <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> no end reason recorded. | The end reason and time are recorded on the attempt. |
| Learner told the rule | Teacher can write it in the quiz description. | The learner is told the rule on the quiz's start page. |

**References**

- https://docs.moodle.org/503/en/Quiz_settings
- https://docs.moodle.org/501/en/Session_handling
- https://docs.moodle.org/en/Safe_exam_browser

### (n) an instructor or a subject matter expert shall be available to assist the learner, who is using the programme; { #n data-toc-label="(n) Instructor or subject matter expert available" }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Learner to educator | (core) Personal messaging, on by default. Admins can turn it off. Forums for course questions. | (configurable per site, organisation, cohort or learner) Learners can message their educators in the LMS. |
| Educator to learner | (core) Teachers message selected participants from the Participants page. Group conversations can be enabled per group. | Educators can message their learners through the LMS. |
| Oversight of conversations | <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> there is no built-in way for an organisation admin to read a learner's conversations with an audit record of each read. Not verified. (core) Deleting a message removes it only for the person who deleted it, unless a custom role has moodle/site:deleteanymessage. | Organisation admins can read a learner's conversations with educators, and each read is recorded in the audit log. |
| Notifications | (core, configurable per site and per user) Web, email and mobile app notifications. | A new message sends no email. The unread count in the header is the only signal. |

**References**

- https://docs.moodle.org/503/en/Messaging

### (o) the programme shall incorporate well-organized courseware with menus, modules and instructions; { #o data-toc-label="(o) Well-organised courseware" }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Structure and outline | (core) Courses are made of sections holding activities and resources, with a course index for navigation. | Courses are split into parts, topics and quizzes, with an outline in the course player. |
| Reference material | (core) Book, Page, File and Glossary resources can hold regulations or checklists. | Courses can include reference material that can be accessed at any time, for example, copies of regulations, checklists and similar |
| Course page information | (core) Course summary, section summaries and activity descriptions. | Each course page shows learning outcomes, difficulty, estimated duration, a description and a table of contents. |
| Reference material from any page | (core) Reachable through the course index. Not verified as a dedicated feature. | (configurable per course) Reference material, such as regulations or a glossary, can be opened from any page of the course. |
| Quiz start page | (core) Shows the time limit, attempts allowed and grading method. | A quiz's start page tells the learner the time limit, attempts left and any rules before they begin. |

**References**

- https://docs.moodle.org/503/en/Quiz_settings
- Not researched further. Standard Moodle course structure.

### (p) the flow of information shall build and develop knowledge, skills and abilities in a logical order; { #p data-toc-label="(p) Logical order" }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Order | (core) Sections and activities appear in the order the teacher sets. (core, configurable) Restrict access and activity completion enforce it. | Items unlock in the order the author sets. |
| Parts and progress | (core) Sections, with progress per activity and course completion for the whole course. | Courses can be split into parts, with progress shown per part. |

**References**

- https://docs.moodle.org/500/en/Restrict_access
- https://docs.moodle.org/503/en/Course_completion_settings

### (q) the usability of computer-based training systems in addressing software, human-computer interaction, and hardware factors shall be a primary consideration; { #q data-toc-label="(q) Usability" }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Phones and tablets | (core) Responsive theme, plus the Moodle mobile app. | The educator interface works on phones and desktop, and every educator action works by keyboard. |
| Accessibility standard | (core) Claims WCAG 2.2 Level AA. The VPAT was revised in October 2025, based on an external audit of a Moodle Workplace 4.5 demo site. <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> some AAA criteria only partly met. | Text and borders are designed to meet WCAG contrast targets. |
| Learner screens on phones | (core) Responsive theme and mobile app. | Learner course lists and messages adapt to phones and tablets. |
| Errors | Not researched. | Errors show a branded page with a way back into the course. |
| Screen readers | (core) Follows ARIA recommendations for screen readers, and was covered by the external audit. | The screens have not yet been tested with a screen reader. <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> untested, so screen reader support is unknown. |

**References**

- https://docs.moodle.org/en/VPAT
- https://docs.moodle.org/403/en/Accessibility

### (r) the programme should include audio and visual instructions; { #r data-toc-label="(r) Audio and visual instructions" }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Media | (core) VideoJS player for HTML5 video (MP4, WebM, OGV and others) and audio (MP3, AAC, OGG, WAV and others), YouTube and Vimeo embeds, images and files. H5P interactive content. Not verified for H5P. | Content can embed video, audio, images and PDFs. |
| Transcripts and captions | (core) Media can carry subtitle or caption tracks. Not verified. | Longer audio recordings can carry a written transcript. |

**References**

- https://docs.moodle.org/500/en/Media_embedding

### (s) Where applicable, the e-learning online system shall be designed to administer formative and/or summative tests to make a judgment on learner achievement; { #s data-toc-label="(s) Formative and summative tests" }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Summative | (core, configurable per quiz) Grade to pass gives a pass or fail. The gradebook shows the result. | (configurable per quiz) A quiz can carry a pass mark for summative tests, and the learner gets a pass or fail straight after submitting. |
| Formative | (core, configurable per quiz) Quizzes with immediate feedback or multiple tries, with no grade to pass. | (configurable per quiz) A quiz with no pass mark gives a score with no verdict, for self-assessment. |

**References**

- https://docs.moodle.org/503/en/Quiz_settings
- https://docs.moodle.org/503/en/Question_behaviours

### (t) the pass mark for the knowledge tests and exams shall be no less than the regulated or prescribed pass mark; { #t data-toc-label="(t) Pass mark" }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Pass mark, time and attempts | (core, configurable per quiz) Grade to pass, time limit and attempts allowed, set per quiz in the web interface. <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> overrides can change time and attempts for individual learners. | (configurable per quiz) Pass mark, time limit and attempt limit are set per quiz in the course files. |
| Random draw size | (core, configurable per quiz) Set by how many random slots are added from each category. | (configurable per quiz page) The number of questions drawn at random from a pool is set per quiz page. |
| Record of setting changes | <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> settings are not version-controlled. Changes are only visible as log events. | Course files are version-controlled, so every setting change is recorded. |

**References**

- https://docs.moodle.org/503/en/Quiz_settings
- https://docs.moodle.org/502/en/Random_question_type

### (u) a learner is allowed a maximum of two re-writes thereafter, shall redo the course for readmission to the exam; { #u data-toc-label="(u) Two re-writes" }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Attempt cap | (core, configurable per quiz) Attempts allowed can be set to 3. An enforced delay between attempts can also be set. | (configurable per quiz) A quiz can cap attempts, e.g. at three (first sitting plus two re-writes). |
| No attempts left | (core) After the last attempt the learner cannot start another. Quiz completion can be marked when all attempts are used, even without a pass. | A learner with no attempts left cannot retry, and the server refuses any attempt past the limit. |
| Flagged to educators | <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> no built-in flag. Not verified. | A learner with no attempts left is flagged to educators as at risk. |
| Redo the course | <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> no built-in restart for one learner. It means a manual course reset (which deletes attempts if chosen), re-enrolment or a copy of the course. | Staff can restart the course, giving a reason, and the learner redoes it from the start. The earlier run is kept and cannot be changed. |
| Extra attempts | (core) User or group overrides, or deleting an attempt. <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> no reason required. | Staff can give extra attempts, with a reason recorded in the audit log. |
| Automatic restart | No. | The LMS does not restart a course automatically when attempts run out. |

**References**

- https://docs.moodle.org/503/en/Quiz_settings
- https://docs.moodle.org/503/en/E-examination_quick_guide
- https://docs.moodle.org/503/en/Activity_completion_settings
- https://docs.moodle.org/en/Capabilities/mod/quiz:deleteattempts

### (v) a candidate shall receive their results after they have completed the exam and where the candidate is declared competent the system must remediate to 100%: { #v data-toc-label="(v) Results and remediation to 100%" }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Result straight away | (core, configurable per quiz) Review options can show the mark and pass or fail immediately after the attempt. | Learners see their score and pass or fail straight after submitting. |
| Questions got wrong | (core, configurable per quiz) Review options can show whether each answer was correct. | (configurable per quiz) A quiz can list the questions the learner got wrong straight after submitting. |
| Correct answers | (core, configurable per quiz) Review options can show the right answer and feedback. <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> for all questions, not only the ones got wrong. Not verified. | (configurable per quiz) A quiz can show the correct answers to questions the learner got wrong straight after submitting. |
| Staff view attempts | (core) Teachers see each learner's attempts in the quiz reports. | Authorized educators can view a learner's quiz attempts. |
| Messaging | (core) Messaging between learners and teachers. | (configurable per site, organisation, cohort or learner) Learners can message their educators in the LMS. |

**References**

- https://docs.moodle.org/503/en/Quiz_settings
- https://docs.moodle.org/503/en/Messaging

### (w) the training programme and the system shall be approved by the Director; as per the risk matrix; { #w data-toc-label="(w) Approval by the Director" }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Approval | None. Approval is a regulatory step, not an LMS capability. | None. Approval is a regulatory step, not an LMS capability. |

### (x) identity management and authentication shall be built into the system; { #x data-toc-label="(x) Identity management and authentication" }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Built-in accounts | (core) Accounts, password policy, lockout and email-confirmed self-registration. | Accounts, email verification, password rules and lockout are built in. |
| Password storage | (core) SHA-512 from 4.3. | Passwords are cryptographically hashed and can't be queried from the database. |
| Account enumeration | Not researched. | Login and password reset don't reveal whether an email has an account. |
| Roles | (core) Role and capability based permissions at site, category, course and activity level. | Staff access comes from roles, and pages outside a person's roles are refused. |
| Multi-factor authentication | (core, from 4.3) Email, authenticator app, security key, SMS and IP range factors. | Multi-factor authentication is not built. |

**References**

- https://docs.moodle.org/403/en/Multi-factor_authentication
- https://docs.moodle.org/503/en/Site_security_settings
- https://docs.moodle.org/en/Password_hashing

### (y) the system shall be hosted within the Republic and have information protection mechanisms; and { #y data-toc-label="(y) Hosted in the Republic, information protection" }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Hosted in South Africa | <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> MoodleCloud hosts only in Sydney, Ireland or Oregon, and allows no plugins. Self-hosting in a South African data centre, or a South African Moodle Partner (for example Adapt IT, AOSIS, Limina), can meet this. Where a partner hosts varies by partner. | First Class LS runs on Vultr in Johannesburg. |
| Data centre certification | Depends on the host. | Vultr's data centre is ISO 27001:2022 certified for its physical and hypervisor layers. |
| Encryption in transit | Depends on the host. | Traffic is encrypted with HTTPS. |
| Password hashing | (core) SHA-512 from 4.3. | Passwords are hashed with Argon2. |
| Access control | (core) Role-based permissions. | Staff see only what their roles allow, and each organisation's data is kept apart. |
| Media files | (core) Files are served through Moodle with access checks rather than as public links. Not verified. | Media files are private and reached through links that expire. |
| Backup encryption | Depends on the host. | Database backups are encrypted before they leave the server. |

**References**

- https://edit.tosdr.org/points/29197
- https://moodle.com/services/hosting/
- https://moodle.com/partners/adapt-it-south-africa
- https://moodle.com/partners/aosis-elearning
- https://moodle.com/partners/limina/
- https://docs.moodle.org/en/Password_hashing

### (z) All information shall be kept for a minimum period of five (5) years. { #z data-toc-label="(z) Five-year retention" }

| Point | Moodle | First Class LS |
| --- | --- | --- |
| Learners leaving | (core) Users can be suspended rather than deleted. Not verified. | Learners are deactivated, never deleted, so progress and attempts are kept. |
| Quiz attempts kept | <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> teachers can delete quiz attempts. | Every quiz attempt is kept as its own record, re-sits included. |
| Automatic expiry | (core, configurable per context) Data privacy tool retention periods can be set to 5 years or more. Expired data is deleted only after confirmation. Automated backup retention is configurable, not permanent. | Nothing expires training records automatically. |
| Erasing a person | <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> data deletion requests can be approved automatically. | Only a superuser can erase a person, with a reason that goes in the audit log. |
| Logs | (core, configurable per site) Log lifetime and grade history lifetime can be set. Whether the defaults keep logs forever was not verified. The External database log store can keep logs outside the main database. | Audit log entries are kept until an operator chooses to prune them. <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> no enforced 5-year minimum. An operator can prune entries younger than 5 years. |
| Records deleted automatically | <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> proctoring plugin evidence can be deleted by default. | Some operational records are deleted automatically: sent email records after 30 days and referral link visits after 365 days. <span style="background:#d32f2f;color:#fff;border-radius:999px;padding:0 0.5em;font-size:0.8em;font-weight:600;">GAP</span> the item says all information. These are operational records, not training records, but deleting them early doesn't meet the letter of it. |

**References**

- https://docs.moodle.org/501/en/admin/tool/dataprivacy/datadeletion
- https://docs.moodle.org/500/en/Logging
- https://docs.moodle.org/500/en/Grade_history
- https://docs.moodle.org/en/Automated_course_backup
- https://docs.moodle.org/en/Capabilities/mod/quiz:deleteattempts
- https://github.com/eLearning-BS23/moodle-quizaccess_proctoring
