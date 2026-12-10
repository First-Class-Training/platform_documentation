# Git log of content edits

Course content is version controlled with a tool called Git. It is the version control tool of choice for the software development as a whole.

## Terminology

Commit: a specific "version" or "snapshot". Each commit has descriptive message, an author, timestamp and diff
Hash: Each commit has a unique identifier, for example "4bd5144d9bb67c28b3abe4e58f155e442675e0ae"
Diff: what actually changed in the commit


## Viewing the git log

An extract from the git log of a course content repository. It is anonymised and abridged: author names and email addresses are replaced, and commits and parts of commit messages that are not about course content are left out.

Each commit records who made the change, when, and what it was.

```
commit 4bd5144d9bb67c28b3abe4e58f155e442675e0ae
Author: Content author <author@example.com>
Date:   Thu Dec 3 12:34:44 2026 +0200

    RPC (MR) VLOS practical primer: images optimised for chapter 04

commit 0889e19097e170216f1683f7119c82b1d06fe12d
Author: Content author <author@example.com>
Date:   Wed Dec 2 07:36:08 2026 +0200

    RPC (MR) VLOS practical primer: chapters 01 to 05 revised
```

## One commit in detail

We can see exactly what changed in each commit by looking at it's diff. The diff for one commit shows exactly which sentences changed in which file. Lines starting with `-` were removed and lines starting with `+` were added.

```diff
commit 0889e19097e170216f1683f7119c82b1d06fe12d
Author: Content author <author@example.com>
Date:   Wed Dec 2 07:36:08 2026 +0200

    RPC (MR) VLOS practical primer: chapters 01 to 05 revised

--- a/rpc_mr_vlos_practical_primer/01. start-here/01. what-this-primer-is-for/content.md
+++ b/rpc_mr_vlos_practical_primer/01. start-here/01. what-this-primer-is-for/content.md
@@ -4,13 +4,13 @@ title: What this primer is for
 uuid: bad02269-7cb6-4937-bff3-09b98fc15d3b
 ---
 
-Your RPC theory course taught you the rules and the knowledge behind flying a multirotor. This primer shows you how that knowledge is used on a training site with a controller in your hands: what you check, what you watch, what you do with the sticks, the radio calls and the paperwork.
+This primer shows you what happens on a training site with a controller in your hands: what you check, what you watch, what you do with the sticks, the radio calls and the paperwork.
 
 # Who this primer is for
 
 This primer is for you if you have finished the theory for the remote pilot certificate (RPC) in the multirotor category and are about to start flight training.
 
-It builds on your theory and does not teach it again. Where a topic depends on something from your RPC theory course, you get a short reminder and nothing more.
+It builds on your theory and does not teach it again.
```

## Viewing history of one file 

We can also get a view of which commit last edited each like of any file:

```
274ef464 (Content author   2026-11-18 07:02:56 +0200    1) # Suggested improvements: RPC (MR) Theory
274ef464 (Content author   2026-11-18 07:02:56 +0200    2) 
274ef464 (Content author   2026-11-18 07:02:56 +0200    3) Review of `ls_content/rpas-training-academy/rpc-mr` (RPAS Training Academy, partner course), 2026-11-17. Diagnosis only: no content was edited.
dfacf0c3 (Content author   2026-11-19 15:49:09 +0200    4) To decide an item, write on its **Decision** bullet: `agree` applies the **Recommendation** as written, `skip` leaves the content as it is, and anything else is done instead. `/course-onboarding:course-apply-review` applies decided items only, whatever their class, and logs each change in `_change_log.md`.
274ef464 (Content author   2026-11-18 07:02:56 +0200    5) 
0018fa31 (Content author   2026-11-24 13:11:19 +0200    6) ## Regulations are reference material
f5927e7e (Content author   2026-11-18 14:57:41 +0200    7) 
0018fa31 (Content author   2026-11-24 13:11:19 +0200    8) The published regulations are not course content. Since 2026-11-23 they sit beside the learning path as the course's reference material, placed in `course.md` under `reference:` from `shared_modules/cars-and-sa-cats/`: CAR Part 1, CAR Part 71, SA-CATS 71, SA-CATS 91 (sections 91.04.13 and 91.04.18), CAR Part 101 and SA-CATS 101. That copy is the law byte for byte, built by script, and never edited or annotated. Module 4 is now the shared module `shared_modules/air-law-introduction/` (who makes the rules, how they are organised and how to find them); the course's own Module 4 topics, the seven regulation copies and the manual's Introduction and Subpart 4 prose, were removed.
ca24eb5c (Content author   2026-11-23 19:31:08 +0200    9) 
0018fa31 (Content author   2026-11-24 13:11:19 +0200   10) - No item adds a note to, or quotes a whole rule into, the course. A teaching topic may quote a short excerpt and name the rule by number and the reference part it is in.
0018fa31 (Content author   2026-11-24 13:11:19 +0200   11) - Explanations of the law go in a course teaching topic, or in `air-law-introduction` when they suit any course (no partner voice, no "Module 3").
0018fa31 (Content author   2026-11-24 13:11:19 +0200   12) - Paths such as `04/02` to `04/09` below are evidence from the deleted copies; the rule is cited by number beside them.
```