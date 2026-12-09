---
name: first-class-reference
description: Where First Class things live - the main website, the LMS (live, staging and local repo), the LMS user manuals, and the local mirror of SACAA regulations, technical standards (SA-CATS) and guidance. Use when writing or checking platform docs or SACAA compliance pages and you need to look up how an LMS feature works, cite a regulation, or link to a First Class site.
---

# First Class reference

## Websites

| What | URL |
| :-- | :-- |
| Main website | https://firstclass.training |
| LMS (production) | https://learn.firstclass.training |
| LMS (staging) | https://staging-learn.firstclass.training |

## LMS repo

Local path: `/home/sheena/workspace/first_class/First-Class-LMS.git`. It is a bare repo with worktrees: read the `main/` worktree (`First-Class-LMS.git/main`) unless told otherwise. GitHub: `First-Class-Training/first-class-lms`.

The LMS is a concrete implementation of Freedom Learning System (FLS), included as a submodule at `main/submodules/Freedom-LS` (GitHub: `preludetech/Freedom-LS`). Never edit anything under `submodules/`.

### User manuals

Two manuals, same layout (`index.md`, then `learner/`, `educator/`, `author/`, `admin/`, `reference/`, `images/`):

- `First-Class-LMS.git/main/docs/user_manual/`: the First Class manual. Start here; it describes what First Class users see.
- `First-Class-LMS.git/main/submodules/Freedom-LS/docs/user_manual/`: the upstream FLS manual. It often has pages the First Class one lacks yet (opening the admin panel, giving a staff role, cohort reports, moderating a quiz mark, extra quiz attempts). Check it when the First Class manual has no page for a task, and say so if you rely on it, because First Class may differ.

Pages are task pages (`how to ...`, by role) and reference pages (`about ...`). `index.md` groups them by topic and lists cross-role tasks as numbered sequences (author sets up, learner does).

Work in progress on manuals lives in `main/spec_dd/` (and the submodule's `spec_dd/`).

## Regulations mirror

Local path: `/home/sheena/workspace/first_class/regulations_mirror`. A local, Markdown-transcribed copy of the latest regulations, with the source PDFs alongside many of them. Cite from here instead of from memory.

- `sacaa-regulations/Regulations/Part NN - Title/Subpart N - Title.md`: the Civil Aviation Regulations, one file per subpart. Most relevant to First Class:
  - Part 101: Remotely Piloted Aircraft Systems (drones; Subpart 3 personnel licensing, Subpart 4 UAS operator certificate)
  - Part 141: Aviation Training Organisations (Subpart 7 is e-Learning)
  - Part 61 pilot licensing, Part 67 medical certification, Part 71 remote pilot certificate, Part 72 remote pilot licence
- `sacaa-regulations/Technical Standards/SA-CATS NN - Title.md`: the SA-CATS, with appendices as separate files (for example `SA-CATS 101 - Unmanned Aircraft Systems.md`, `SA-CATS 141 - Aviation Training Organisations.md`).
- `sacaa-regulations/Latest Amendments/YYYY-MM-DD - ....pdf|md`: amendment notices to the regulations and SA-CATS. Check these for anything newer than the consolidated text.
- `sacaa-guidance/General Notices/`: SACAA PEL general notices (virtual training, ATO training procedures manual compliance, drone terminology changes, RPAS instructor rating).
- `sacaa-guidance/TGMs/`: technical guidance material (Part 101 personnel licensing, examinations and invigilation, 5-phase ATO certification).
- `agri-act36/`: Fertilizers, Farm Feeds, Agricultural Remedies and Stock Remedies Act 36 of 1947 (relevant to agricultural spraying by drone).
- `_recaptured/` folders: re-transcriptions made on the dated day. The ledger says which file is current.
- `_ledger.tsv`: one row per document with its local `path`, `status`, original `url` and `fetched` date. Use the `url` column when a page needs to link to the official source.

Find things with `grep -rl` over the folder, for example `grep -rli "e-learning" regulations_mirror/sacaa-regulations`.

## Related local checkouts

All under `/home/sheena/workspace/first_class/`:

- `platform_documentation/`: this docs site (Zensical).
- `first-class-website.git/`: the main website (bare repo with worktrees).
- `ls_content/`: all LMS content (courses, articles, application forms, shared modules) in FLS markdown.
- `first-class-courses/`: course drafting and planning material.
- `source-of-truth/`: who First Class is and how it operates (brand, procedures, AI workflows, assets).
