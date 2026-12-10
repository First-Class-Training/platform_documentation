---
flow: create-an-account
audience: learner
url_paths:
  - /
  - /accounts/signup/
  - /accounts/confirm-email/
  - /accounts/confirm-email/<id>/
source_files:
  - config/settings_base.py
  - config/customisation.py
  - templates/partials/header_bar.html
  - templates/partials/login_prompt.html
  - templates/learner_interface/partials/anonymous_hero.html
  - submodules/Freedom-LS/freedom_ls/accounts/models.py
  - submodules/Freedom-LS/freedom_ls/accounts/forms.py
  - submodules/Freedom-LS/freedom_ls/accounts/allauth_account_adapter.py
  - submodules/Freedom-LS/freedom_ls/accounts/utils.py
  - submodules/Freedom-LS/freedom_ls/base/templates/account/signup.html
  - submodules/Freedom-LS/freedom_ls/base/templates/account/login.html
  - submodules/Freedom-LS/freedom_ls/base/templates/allauth/layouts/base.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/dashboard.html
captured: 79e8524a
upstream_flow: create-an-account
---

# How to create an account

Sign up with your email address and a password, confirm your email, and reach your dashboard. At
the end you are signed in, and your dashboard lists the courses you can open. You need an account
before you can register for a course or keep your progress.

This page follows Ayanda Mkhize, who signs up as ayanda.mkhize@yourbrand.test.

## Who this is for

Learner.

## Before you start

You need an email address that you can open. You sign in with it, and First Class sends a
confirmation link to it.

## What the form asks for

| Field | Required | What it is for |
| --- | --- | --- |
| **Email** | Yes | The address you sign in with. Each address can have one account only. |
| **First name** | Yes | The name First Class greets you by, on your dashboard and in emails. |
| **Last name** | No | Shown with your first name, for example as your initials in the user menu. |
| **Password** and **Password (again)** | Yes | The password you sign in with, typed twice so a typing mistake is caught. |
| **I accept the Terms and Conditions** and **I accept the Privacy Policy** | Yes | Your agreement to each document. Each label links to the document, so you can read it first. |

## Choosing a password

First Class checks your password when you create your account. It refuses a password that:

- has fewer than 10 characters
- is on a list of commonly used passwords
- is made only of numbers
- is too like your email address

[About sign-in and passwords](../reference/about-sign-in-and-passwords.md) lists the message for
each rule.

## Steps

1. At the top of any page, select **Sign up**.

   ![The First Class home page with the Sign up button outlined at the top right, beside Login.](../images/learner-create-an-account-01.png){ .screenshot loading=lazy }

   *As Learner: Sign up is at the top right when you are not signed in.*

   The First Class logo at the top left is where your organisation's brand appears on every page.

2. On the **Create an account** page, fill in your email address, your first name, your last name
   if you want to give it, and your password twice. Tick **I accept the Terms and Conditions** and
   **I accept the Privacy Policy**: you can't create an account without them. Then select
   **Create account**.

   ![The Create an account form filled in for Ayanda Mkhize, with both acceptance boxes ticked and the Create account button outlined.](../images/learner-create-an-account-02.png){ .screenshot loading=lazy }

   *As Learner: the form with every field filled in for Ayanda Mkhize.*

   The **Create an account** page asks for everything First Class needs to set up your account.

3. If something on the form is wrong, the page opens again with a red message, and both password
   fields are empty. The message sits under the field it is about. Passwords that don't match get
   **You must type the same password each time.** Fix what the message names, type your password
   twice, and select **Create account** again. Only the first broken rule is shown, so a second
   message can appear when you try again.

   ![The Create an account form with the red message You must type the same password each time. outlined, and both password fields empty.](../images/learner-create-an-account-03.png){ .screenshot loading=lazy }

   *As Learner: in this example Ayanda's two passwords didn't match. Her other answers stay filled in.*

4. The **Verify Your Email Address** page opens, and First Class sends you an email. You can't
   sign in until you confirm your email address. If you try, you come back to this page and
   another email is sent.

   ![The Verify Your Email Address page, telling the reader to follow the link in the email and to check their spam folder.](../images/learner-create-an-account-04.png){ .screenshot loading=lazy }

   *As Learner: the page tells you to look for the email, and to check your spam folder.*

5. Open the email, titled **[First Class] Confirm your email address**, and select **Confirm Email
   Address**.

   ![The confirmation email greeting Ayanda, with the Confirm Email Address button outlined.](../images/learner-create-an-account-05.png){ .screenshot loading=lazy }

   *As Learner: the email also carries the link as text, to copy into your browser.*

6. On the **Confirm Email Address** page, check that the email address shown is yours, and select
   **Confirm**.

   ![The Confirm Email Address page naming ayanda.mkhize@yourbrand.test, with the Confirm button outlined.](../images/learner-create-an-account-06.png){ .screenshot loading=lazy }

   *As Learner: the page names the address you are confirming.*

## Result

Your dashboard opens with **Welcome back** and your first name, and your initials show at the top
right. Two notes at the bottom right say your email is confirmed and you are signed in. You are
signed in when you open the confirmation link in the same browser you signed up in. Otherwise,
select **Login** and sign in with your email address and password.

![The dashboard welcoming Ayanda, with the user menu AM at the top right and notes saying the email is confirmed and Ayanda is signed in.](../images/learner-create-an-account-07.png){ .screenshot loading=lazy }

*As Learner: Ayanda's dashboard after confirming. It lists the courses she can open.*

## Related pages

- [How to open a course](open-a-course.md)
- [How to reset a password](reset-a-password.md)
- [About sign-in and passwords](../reference/about-sign-in-and-passwords.md)
