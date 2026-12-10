---
flow: open-the-admin-panel
audience: admin
url_paths:
  - /
  - /admin/
source_files:
  - templates/partials/header_bar.html
  - submodules/Freedom-LS/freedom_ls/base/templates/partials/header_bar_user_menu.html
  - submodules/Freedom-LS/freedom_ls/base/templates/partials/header_avatar.html
  - config/urls.py
  - config/settings_base.py
  - templates/admin/index.html
  - apps/admin_dashboard/templates/admin_dashboard/dashboard.html
  - apps/admin_dashboard/dashboard.py
captured: 79e8524a
upstream_flow: open-the-admin-panel
ends_on: Site administration
---

# How to open the Admin Panel

The Admin Panel is where you change the learning system's settings and records: users, messaging,
deadlines and the rest. This page takes you from the page you land on after signing in to the
**Site administration** page, where every area of the Admin Panel starts. The example follows
Lindiwe Khumalo, the site's administrator.

## Who this is for

Administrator. The user menu shows **Admin Panel** only to people whose account is marked as staff.

## Steps

1. On the page you land on after signing in, select your initials at the top right. The user menu
   opens.

   ![The dashboard after Lindiwe signs in. The circle with her initials, LK, at the right end of the header is outlined.](../images/admin-open-the-admin-panel-01.png){ .screenshot loading=lazy }

   *As Administrator: Lindiwe's initials, LK, sit at the right end of the header, beside the speech bubble for messages.*

2. In the user menu, select **Admin Panel**. The **Site administration** page opens.

   ![The open user menu with Account, Educator Interface, Admin Panel and Sign Out. Admin Panel is outlined.](../images/admin-open-the-admin-panel-02.png){ .screenshot loading=lazy }

   *As Administrator: the menu lists Admin Panel between Educator Interface and Sign Out.*

## Result

You are on the **Site administration** page. Below a row of cards about recent sign-ups and
course activity, it lists every area you can manage, grouped by the part of the learning system
that owns it, such as **Deadlines**, **Messaging policy** and **Accounts**. Select an area's name
to open its list. The pages linked below each start from here.

![The Site administration page Lindiwe sees, with recent-activity cards across the top.](../images/admin-open-the-admin-panel-03.png){ .screenshot loading=lazy }

*As Administrator: the Site administration page, the starting point for every area of the Admin Panel.*

## Related pages

- [How to choose who learners can message](choose-who-learners-can-message.md)
- [How to set a deadline policy](set-a-deadline-policy.md)
- [How to force delete a user](force-delete-a-user.md)
- [How to review automatic exits](review-automatic-exits.md)
- [About sign-in and passwords](../reference/about-sign-in-and-passwords.md)
