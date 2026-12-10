---
flow: open-a-cohort-report
audience: educator
url_paths:
  - /educator/organisations/<id>/dashboard
  - /educator/organisations/<id>/cohorts
  - /educator/organisations/<id>/cohorts/<id>
  - /educator/organisations/<id>/cohorts/<id>/__tabs/report
  - /educator/organisations/<id>/cohorts/<id>/reports/<id>/download/
source_files:
  - submodules/Freedom-LS/freedom_ls/educator_interface/urls.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/cohort/config.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/cohort/data_tables.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/cohort/instance_view.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/cohort/report_panels.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/cohort/report_download.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/common/request.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/panels/cohort_report_downloads.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/panels/cohort_report_downloads_region.html
  - submodules/Freedom-LS/freedom_ls/reports/report_data.py
  - submodules/Freedom-LS/freedom_ls/reports/gather.py
  - submodules/Freedom-LS/freedom_ls/reports/templates/reports/report.html
  - submodules/Freedom-LS/freedom_ls/reports/templates/reports/partials/title_page.html
  - submodules/Freedom-LS/freedom_ls/reports/templates/reports/partials/at_a_glance.html
  - submodules/Freedom-LS/freedom_ls/reports/templates/reports/partials/contents.html
  - submodules/Freedom-LS/freedom_ls/reports/templates/reports/partials/methodology.html
  - submodules/Freedom-LS/freedom_ls/reports/templates/reports/partials/course_summary_table.html
  - submodules/Freedom-LS/freedom_ls/reports/templates/reports/partials/quiz_result_cell.html
  - submodules/Freedom-LS/freedom_ls/reports/templates/reports/partials/learner_detail.html
  - submodules/Freedom-LS/freedom_ls/reports/templates/reports/partials/mark_moderation_record.html
  - submodules/Freedom-LS/freedom_ls/role_based_permissions/roles.py
  - submodules/Freedom-LS/freedom_ls/learner_management/capabilities.py
  - submodules/Freedom-LS/freedom_ls/learner_management/queries.py
  - templates/panel_framework/partials/scope_switcher.html
  - apps/project_setup/templatetags/scope_logos.py
captured: a39f2192
upstream_flow: open-a-cohort-report
ends_on: Report
---

# How to open a cohort report

A cohort report is a PDF that shows how every learner in one cohort is getting on. You make it
when you need to send progress to someone outside the learning system, such as a client or a
manager. By the end of this page you will have the PDF and know how to read each part of it.

The example follows Naledi Dlamini, a training coordinator at an organisation called Your Brand.
She makes the report for her cohort **RPC (MR) Intake February 2027**.

## Who this is for

Educator.

## Who can do this

| Role | Can do this |
| --- | --- |
| Site admin | Yes |
| Organisation admin | Yes |
| Cohort admin | Yes, on cohorts they hold |
| Cohort viewer | Yes, on cohorts they hold |
| Organisation staff viewer | No |
| Organisation staff and roles viewer | No |
| Question bank viewer | Yes, with another role that opens the cohort report |
| Mark moderator | No |

The table shows the standard roles. [About educator roles](../reference/about-educator-roles.md)
says what each role covers.

## Steps

1. Open the educator **Dashboard** (see [How to navigate to the educator interface](navigate-to-the-educator-interface.md)).

2. In the sidebar, select **Cohorts**. The **Cohorts** page lists every cohort you can open.

   ![The educator Dashboard. The Your Brand logo and name sit under Organisation at the top of the sidebar, and Cohorts is outlined.](../images/educator-open-a-cohort-report-02.png){ .screenshot loading=lazy }

   *As Naledi Dlamini (Educator): the box under **Organisation** shows the logo and name of the organisation you are working in, here Your Brand. The report you make carries the same logo.*

3. On the **Cohorts** page, select the name of the cohort you want a report on. The cohort's
   page opens, with a row of tabs under its name.

   ![The Cohorts list with three cohorts. The name RPC (MR) Intake February 2027 is outlined.](../images/educator-open-a-cohort-report-03.png){ .screenshot loading=lazy }

   *As Naledi Dlamini (Educator): the report covers one cohort, here the 24 learners of RPC (MR) Intake February 2027.*

4. On the cohort's page, select the **Report** tab. The **Downloads** card at the top is where
   you make and collect the PDF. The figures below it are the same ones the PDF will hold.

   ![The RPC (MR) Intake February 2027 page on its Report tab. The Report tab is outlined, above the Downloads card.](../images/educator-open-a-cohort-report-04.png){ .screenshot loading=lazy }

   *As Naledi Dlamini (Educator): the Downloads card says No reports yet until you make the first one.*

5. On the **Downloads** card, select **Generate report**. The button shows **Generating…** while
   the PDF is built. The report holds the figures as they are at this moment. Later progress
   does not change it.

   ![The Downloads card with the words No reports yet. The Generate report button is outlined.](../images/educator-open-a-cohort-report-05.png){ .screenshot loading=lazy }

   *As Naledi Dlamini (Educator): each time you select Generate report, you get a new PDF.*

6. When the report appears in the list, select **Download** on its row. Notice the time and the
   name beside it. They tell you which report is the newest and who made it.

   ![The Downloads card listing one report, generated 9 Dec 2026 at 18:17 by Naledi Dlamini. Its Download button is outlined.](../images/educator-open-a-cohort-report-06.png){ .screenshot loading=lazy }

   *As Naledi Dlamini (Educator): earlier reports stay in the list, newest first.*

## What the report shows

Open the PDF. Naledi's report runs to 31 pages: four parts for the whole cohort, then one page
for each learner.

### Cover

The cover carries your organisation's logo and name, so you can send the report as your own.
Under the cohort's name it lists the courses the report covers, who generated it and when.
Every page after the cover repeats your organisation's name and the cohort's name in its
footer, beside **Powered by First Class**.

![The report cover: the Your Brand logo, the title RPC (MR) Intake February 2027, one course covered, generated by Naledi Dlamini, 24 learners.](../images/educator-open-a-cohort-report-07.png){ .screenshot loading=lazy }

*As Naledi Dlamini (Educator): the logo is the one your organisation has in the learning system.*

### Cohort at a glance

Page 2 is the summary to read first. **Median completion** is the middle learner's progress:
half the cohort has done more and half has done less. **Learners needing attention** names
each learner with a flag, such as no activity, and gives the page of their details.

![The Cohort at a glance page: 24 learners, 50% median completion, 4 not started, 2 completed everything, and three learners needing attention.](../images/educator-open-a-cohort-report-08.png){ .screenshot loading=lazy }

*As Naledi Dlamini (Educator): three of the 24 learners are flagged, each with the reason.*

### Contents and definitions

The contents page lists every section and every learner with a page number. The page after it,
**Definitions and method**, says exactly how the report counts completion and quiz scores. Point
a reader there when they question a figure.

![The Contents and definitions page, listing Cohort at a glance, Summary of learner progress, 24 learners under Details per learner, and Moderation record.](../images/educator-open-a-cohort-report-09.png){ .screenshot loading=lazy }

*As Naledi Dlamini (Educator): learners are listed by surname.*

### Summary of learner progress

This section has one table for each course, with a row for each learner. Read a row from left
to right: how much of the course the learner has completed, the last item they completed and
when, then one column for each quiz.

The quiz columns use short codes, and the line above the table spells each one out. A quiz cell
shows the score of the learner's latest attempt. A tick means passed and a cross means failed.
**×1** is the number of attempts, and a dash means the learner has not attempted the quiz.

A cell marked **Moderated** means a mark moderator changed a mark in that attempt. The cell shows
the moderated score, with the score the system gave in brackets.
[How to moderate a quiz mark](moderate-a-quiz-mark.md) covers how that happens.

![The Summary of learner progress table for Remote Pilot Certificate (RPC) Multirotor Theory. Zara Chaudhry's second quiz reads 100%, Moderated 4/4 (system 3/4).](../images/educator-open-a-cohort-report-10.png){ .screenshot loading=lazy }

*As Naledi Dlamini (Educator): Theo Delacroix has a cross and 0% because he has not started the course.*

### Details per learner

Each learner has a page of their own. It lists every item they completed with its date, then
every quiz attempt they made, oldest first. Use it to answer a question about one person
without opening the learning system.

![The details page for Zara Chaudhry: 60% complete, six items completed, and two quiz attempts with scores of 75% and 100%.](../images/educator-open-a-cohort-report-11.png){ .screenshot loading=lazy }

*As Naledi Dlamini (Educator): a learner's flags, if they have any, show at the top of their page.*

### Moderation record

The last section lists every moderated mark in the cohort: the learner, the quiz and question,
the system mark, the moderated mark, who changed it, when and why. The report leaves this
section out when no mark has been moderated.

![The Moderation record page with two rows, for Zara Chaudhry and Willem Coetzee. Each shows a mark changed from Incorrect to Correct by Pieter van der Merwe, with a reason.](../images/educator-open-a-cohort-report-12.png){ .screenshot loading=lazy }

*As Naledi Dlamini (Educator): every score elsewhere in the report already uses the moderated marks.*

## Result

You have the cohort's report as a PDF, and it stays in the **Downloads** list on the **Report**
tab. The report keeps the figures from the moment you made it, so generate a new one when you
need current figures.

## Related pages

- [How to navigate to the educator interface](navigate-to-the-educator-interface.md)
- [How to follow a learner's progress](follow-a-learners-progress.md)
- [How to moderate a quiz mark](moderate-a-quiz-mark.md)
- [About learner progress and at-risk flags](../reference/about-learner-progress-and-at-risk-flags.md)
- [About educator roles](../reference/about-educator-roles.md)
