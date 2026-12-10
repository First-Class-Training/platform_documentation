---
flow: switch-organisation
audience: educator
url_paths:
  - /
  - /educator/
  - /educator/organisations/<id>/dashboard
source_files:
  - templates/panel_framework/partials/scope_switcher.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/templates/educator_interface/_shell.html
  - submodules/Freedom-LS/freedom_ls/educator_interface/scoping.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/urls.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/views.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/dashboard/panels.py
  - submodules/Freedom-LS/freedom_ls/role_based_permissions/roles.py
  - submodules/Freedom-LS/freedom_ls/learner_management/capabilities.py
  - submodules/Freedom-LS/freedom_ls/learner_management/queries.py
captured: dc0e1d7c
---

# How to switch organisation

Choose which organisation the educator interface shows, when you have a role in more than one.
You end on the same page in the other organisation, with its cohorts, learners and courses.
This example follows Annelie Swanepoel, a cohort admin at Highveld Drone Academy and at Your
Brand, as she moves from Highveld Drone Academy to Your Brand.

## Who this is for

Educator.

## Who can do this

| Role | Can do this |
| --- | --- |
| Site admin | Yes, between every organisation on the site |
| Organisation admin | Yes, between the organisations they hold the role in |
| Cohort admin | Yes, between the organisations of the cohorts they hold |
| Cohort viewer | Yes, between the organisations of the cohorts they hold |
| Organisation staff viewer | Yes, between the organisations they hold the role in |
| Organisation staff and roles viewer | Yes, between the organisations they hold the role in |
| Question bank viewer | Yes, with another role that opens the educator interface |
| Mark moderator | Yes, between the organisations they hold the role in |

The table shows the standard roles. [About educator roles](../reference/about-educator-roles.md)
says what each role covers. You only need to switch when your roles cover two or more
organisations. With one, the organisation name shows without a menu.

## Steps

1. Open the educator **Dashboard** (see [How to navigate to the educator interface](navigate-to-the-educator-interface.md)).

2. On the **Dashboard**, select the organisation name under **Organisation** at the top of the
   sidebar. The name shows the organisation the interface is showing now. Each
   organisation's logo sits beside its name here: this is where your organisation appears.

   ![Annelie's Dashboard for Highveld Drone Academy, with its mountain logo and name under Organisation at the top of the sidebar, outlined.](../images/educator-switch-organisation-02.png){ .screenshot loading=lazy }

   *As Educator: Annelie's Dashboard shows Highveld Drone Academy, with 6 learners in 1 cohort.*

3. In the menu that opens, select **Your Brand**. The menu lists every organisation you have a
   role in, in alphabetical order, each with its logo. A tick marks the one you are in now.

   ![The organisation menu open under the sidebar heading, listing Highveld Drone Academy with a tick and Your Brand, which is outlined.](../images/educator-switch-organisation-03.png){ .screenshot loading=lazy }

   *As Educator: Annelie's menu lists Highveld Drone Academy and Your Brand.*

## Result

The same page opens for the organisation you chose. Your Brand's logo and name now sit under
**Organisation**, and the **Dashboard** counts only Your Brand's learners and cohorts that you
can see. Until you sign out, opening the educator interface takes you back to Your Brand.

![Annelie's Dashboard for Your Brand, with the Your Brand logo and name at the top of the sidebar, 8 learners and 1 cohort.](../images/educator-switch-organisation-04.png){ .screenshot loading=lazy }

*As Educator: Annelie's Dashboard now shows Your Brand, with 8 learners in RPC (A) Intake January 2027.*

## Related pages

- [How to navigate to the educator interface](navigate-to-the-educator-interface.md)
- [How to follow a learner's progress](follow-a-learners-progress.md)
- [How to give a staff role](give-a-staff-role.md)
- [About educator roles](../reference/about-educator-roles.md)
