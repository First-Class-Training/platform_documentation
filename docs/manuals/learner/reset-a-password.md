---
flow: reset-a-password
audience: learner
url_paths:
  - /
  - /accounts/login/
  - /accounts/password/reset/
  - /accounts/password/reset/done/
  - /accounts/password/reset/key/<id>/
source_files:
  - config/settings_base.py
  - config/settings_dev.py
  - templates/partials/header_bar.html
  - submodules/Freedom-LS/freedom_ls/base/templates/account/login.html
  - submodules/Freedom-LS/freedom_ls/base/templates/allauth/layouts/base.html
  - submodules/Freedom-LS/freedom_ls/base/templates/allauth/layouts/entrance.html
  - submodules/Freedom-LS/freedom_ls/accounts/allauth_account_adapter.py
  - submodules/Freedom-LS/freedom_ls/accounts/templates/account/email/password_reset_key_message.html
  - submodules/Freedom-LS/freedom_ls/accounts/templates/account/email/password_reset_key_subject.txt
  - submodules/Freedom-LS/freedom_ls/accounts/templates/account/email/unknown_account_message.txt
  - submodules/Freedom-LS/freedom_ls/accounts/templates/account/email/password_set_subject.txt
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/dashboard.html
captured: 5308b999
upstream_flow: reset-a-password
---

# How to reset a password

Choose a new password when you have forgotten yours, through a link sent to your email address.
At the end you are signed in with the new password, and your old one no longer works.

This page follows Priya Naidoo, a learner who signs in as priya.naidoo@yourbrand.test.

## Who this is for

Learner.

## Before you start

You need to be able to open the email address you sign in with. The reset link is sent there.

## Steps

1. At the top of any page, select **Login**.

   ![The First Class home page with the Login button outlined at the top right, beside Sign up.](../images/learner-reset-a-password-01.png){ .screenshot loading=lazy }

   *As Learner: Login is at the top right when you are not signed in.*

2. On the **Log in** page, select **Forgot your password?** under the password field.

   ![The Log in form with the Forgot your password? link outlined, under the Password field.](../images/learner-reset-a-password-02.png){ .screenshot loading=lazy }

   *As Learner: the link sits between the password and Remember Me.*

3. On the **Password Reset** page, type the email address you sign in with, and select **Reset My
   Password**. The **Password Reset** page asks only for your email address.

   ![The Password Reset form with priya.naidoo@yourbrand.test typed in and the Reset My Password button outlined.](../images/learner-reset-a-password-03.png){ .screenshot loading=lazy }

   *As Learner: Priya types the address she signs in with.*

4. The page says an email has been sent. It says the same whatever address you typed, so nobody
   can use this page to find out who has an account. If the address has no account, the email
   says so and invites you to create one.

   ![The Password Reset page saying We have sent you an email, and to check your spam folder.](../images/learner-reset-a-password-04.png){ .screenshot loading=lazy }

   *As Learner: the page after the request.*

5. Open the email, titled **[First Class] Reset your password**, and select **Reset Password**. If
   you didn't ask for a reset, ignore the email: your password stays the same. The link works
   once, for up to three days. An old or used link opens a **Bad Token** page with a link to
   request a new one.

   ![The reset email greeting Priya, with the Reset Password button outlined above the link to copy.](../images/learner-reset-a-password-05.png){ .screenshot loading=lazy }

   *As Learner: the email also carries the link as text, to copy into your browser.*

6. On the **Change Password** page, type your new password twice, and select **Change Password**.
   The **Change Password** page has two password fields, and doesn't list the password rules.
   [About sign-in and passwords](../reference/about-sign-in-and-passwords.md) lists them. To
   leave without changing your password, select **Cancel**.

   ![The Change Password form with both fields filled in and the Change Password button outlined, beside Cancel.](../images/learner-reset-a-password-06.png){ .screenshot loading=lazy }

   *As Learner: both fields filled in with Priya's new password.*

## Result

Your dashboard opens and you are signed in. Two messages confirm it: **Password successfully
changed.** and **Successfully signed in as** your email address. Your old password no longer
works. First Class also sends you an email titled **[First Class] Your password has been set**.

![Priya's dashboard with her course in progress, and the messages Password successfully changed. and Successfully signed in as priya.naidoo@yourbrand.test at the bottom right.](../images/learner-reset-a-password-07.png){ .screenshot loading=lazy }

*As Learner: Priya's dashboard straight after the reset, with her course where she left it.*

Each course card shows the logo and name of the organisation that runs the course, here
**Your Brand**. This is where your organisation appears on your dashboard.

## Related pages

- [How to create an account](create-an-account.md)
- [How to open a course](open-a-course.md)
- [About sign-in and passwords](../reference/about-sign-in-and-passwords.md)
