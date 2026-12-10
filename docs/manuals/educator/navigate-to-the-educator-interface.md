---
flow: navigate-to-educator-interface
audience: educator
url_paths:
  - /
  - /educator/
  - /educator/organisations/<id>/dashboard
source_files:
  - templates/partials/header_bar.html
  - submodules/Freedom-LS/freedom_ls/base/templates/partials/header_bar_user_menu.html
  - submodules/Freedom-LS/freedom_ls/base/templates/partials/header_avatar.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/urls.py
  - submodules/Freedom-LS/freedom_ls/learner_management/context_processors.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/urls.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/views.py
  - submodules/Freedom-LS/freedom_ls/educator_interface/panels/dashboard/panels.py
  - submodules/Freedom-LS/freedom_ls/role_based_permissions/roles.py
  - submodules/Freedom-LS/freedom_ls/learner_management/capabilities.py
  - submodules/Freedom-LS/freedom_ls/learner_management/queries.py
captured: 79e8524a
upstream_flow: navigate-to-educator-interface
ends_on: Dashboard
---

# How to navigate to the educator interface

Open the educator interface from the page you land on after you sign in. You end on the
educator **Dashboard**, where every task with your cohorts and learners starts. This example
follows Naledi Dlamini, a cohort admin at Your Brand.

## Who this is for

Educator.

## Who can do this

| Role | Can do this |
| --- | --- |
| Site admin | Yes |
| Organisation admin | Yes |
| Cohort admin | Yes, on cohorts they hold |
| Cohort viewer | Yes, on cohorts they hold |
| Organisation staff viewer | Yes, on the **Staff** page only |
| Organisation staff and roles viewer | Yes, on the **Staff** page only |
| Question bank viewer | Yes, with another role that opens the educator interface |
| Mark moderator | Yes |

The table shows the standard roles. [About educator roles](../reference/about-educator-roles.md)
says what each role covers.

## Steps

1. On the page you land on after signing in, select your initials at the top right. The user menu opens.

   ![The learner dashboard after sign-in, welcoming Naledi. The circle with the initials ND at the top right is outlined.](../images/educator-navigate-to-the-educator-interface-01.png){ .screenshot loading=lazy }

   *As Educator: Naledi Dlamini's initials, ND, sit beside the speech bubble icon for messages.*

2. In the user menu, select **Educator Interface**. The link shows only to staff with a role
   that opens the educator interface.

   ![The user menu open under the initials ND, with Account, Educator Interface and Sign Out. Educator Interface is outlined.](../images/educator-navigate-to-the-educator-interface-02.png){ .screenshot loading=lazy }

   *As Educator: the user menu lists Account, Educator Interface and Sign Out.*

## Result

The educator **Dashboard** opens. The sidebar lists the sections you can open from here, such as
**Cohorts** and **Learners**. Your organisation's name and logo sit at the top of the sidebar,
under **Organisation**: this is where your organisation appears in the educator interface.

![The educator Dashboard for Your Brand, with the Your Brand logo and name at the top of the sidebar and the Teaching sections below it.](../images/educator-navigate-to-the-educator-interface-03.png){ .screenshot loading=lazy }

*As Educator: Naledi's Dashboard for Your Brand, with Dashboard, Cohorts, Learners and Courses in the sidebar.*

With only an organisation staff viewer role, you land on the **Staff** page instead, and it is
the only section in the sidebar.

## Related pages

- [How to follow a learner's progress](follow-a-learners-progress.md)
- [How to message a learner](message-a-learner.md)
- [How to give a staff role](give-a-staff-role.md)
- [About educator roles](../reference/about-educator-roles.md)
- [About sign-in and passwords](../reference/about-sign-in-and-passwords.md)
