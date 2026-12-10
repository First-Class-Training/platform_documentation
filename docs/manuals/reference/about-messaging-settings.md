---
kind: concept
audience:
  - admin
source_files:
  - submodules/Freedom-LS/freedom_ls/messaging_policy/models.py
  - submodules/Freedom-LS/freedom_ls/messaging_policy/resolver.py
  - submodules/Freedom-LS/freedom_ls/messaging_policy/policy.py
  - submodules/Freedom-LS/freedom_ls/messaging_policy/config.py
  - submodules/Freedom-LS/freedom_ls/messaging_policy/admin.py
  - config/settings_base.py
captured: 4ffb9fe1
---

# About messaging settings

Understand how the site, organisation, cohort and learner messaging settings combine into the one
value that decides who a learner can start a conversation with.

## Who this is for

**Administrator**, to work out which level to set, and why a learner can or cannot start a
conversation once the levels disagree.

## What the settings decide

Three settings decide who a learner can start a conversation with:

| Setting | When it is Open, a learner can start a conversation with |
| --- | --- |
| **Learner to educator** | Their educators who hold one of the **Offered educator roles** |
| **Learner to cohort peer** | Other learners in the same cohort |
| **Learner to course peer** | Other learners registered for the same course |

They never stop an educator from messaging a learner, and a learner can always reply to a message
they get. [How to choose who learners can message](../admin/choose-who-learners-can-message.md)
says what each setting is for.

Each setting takes one of three values at each level:

- **Open** allows it.
- **Closed** stops it.
- **Inherit** makes no decision here and passes the question to the next level.

A new row starts on **Inherit**. A level with no row at all behaves the same way.

## How a level inherits from the one above

The learning system starts at the most specific level and moves up. It uses the first level set to
**Open** or **Closed**, and ignores everything above it.

![Six levels stacked from the learner down to the built-in default. Each passes to the next on Inherit, and the first Open or Closed value is used.](../images/reference-about-messaging-settings-inheritance.drawio.svg)

*How the learning system finds a messaging setting's value, from the learner up to the built-in default.*

| Level | Set it under | Who it covers |
| --- | --- | --- |
| The learner | **Learner messaging configs** | One learner in one organisation |
| A course registration | **Learner course registration messaging configs** or **Cohort course registration messaging configs** | One course, for one learner or one cohort. **Learner to course peer** only |
| The cohort | **Cohort messaging configs** | Every learner in the cohort |
| The organisation | **Organisation messaging configs** | Every learner in the organisation |
| The site | **Site messaging configs** | Every learner on the site |
| The built-in default | Nowhere. It is part of First Class | Everyone, when every level above says **Inherit** |

So a learner's own setting beats their cohort's, a cohort's beats its organisation's, and the
site's beats the default. Setting a level back to **Inherit**, or deleting its row, hands the
decision back to the level above.

A common pattern is to close a setting for the site, then open it for the cohorts that need it.

## Which levels each setting passes through

Not every setting passes through every level. The chain depends on how the learner and the other
person are connected.

- **Learner to cohort peer** goes from the learner to the cohort they share, then the
  organisation, the site and the default. A learner in two cohorts gets an answer for each cohort,
  so they may reach one cohort's learners and not the other's.
- **Learner to educator** goes from the learner to the cohort, when the educator's role is on that
  cohort. It then goes on to the organisation, the site and the default.
- **Learner to educator** skips the cohort level for an organisation admin or site admin. It goes
  from the learner straight to the organisation, the site and the default.
- **Learner to course peer** goes from the learner to the learner's own course registration, then
  the organisation, the site and the default.
- **Learner to course peer** for a course the cohort is registered on goes from the learner to the
  cohort's course registration, then the cohort, the organisation, the site and the default.

## The value when nobody has set anything

When every level says **Inherit**, the built-in default decides:

| Setting | Built-in default |
| --- | --- |
| **Learner to educator** | **Open** |
| **Learner to cohort peer** | **Closed** |
| **Learner to course peer** | **Closed** |

On a site nobody has configured, a learner can start a conversation with their educators who hold
an offered role, and with no other learner.

## Offered educator roles

**Offered educator roles** exists on the site level only, so nothing inherits it. Left on **Use the
settings default**, it offers **Cohort admin** only. A list with nothing ticked offers no
educators, even where **Learner to educator** is **Open**.
[About educator roles](about-educator-roles.md) says what each role covers.

## Related pages

- [How to choose who learners can message](../admin/choose-who-learners-can-message.md)
- [About educator roles](about-educator-roles.md)
- [Reference](index.md)
