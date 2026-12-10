---
name: organise-user-manuals
description: Import the First Class LMS user manual into docs/manuals/ and organise it - run the import script, file new pages under a category in their role's index page, keep the sidebar nav in zensical.toml in step, and remove pages that went away upstream. Use when importing or re-importing the user manuals, when the import script reports a page that is not in any index, or when reorganising the manual categories.
---

# Organise the user manuals

The user manual is written in the LMS repo and imported here. The import copies the pages;
the organisation (role cards, categories, sidebar nav) lives in this repo and is kept by hand.

## Source and layout

- Source: `/home/sheena/workspace/first_class/First-Class-LMS.git/main/docs/user_manual`
  (see the first-class-reference skill). Its `full_page/` folder is not imported: no page uses it.
- Destination: `docs/manuals/{learner,educator,author,admin,reference}/` and `docs/manuals/images/`.

## What is imported and what is ours

| Imported: never edit here | Maintained here |
| :-- | :-- |
| Task and reference pages (`<role>/*.md` except `index.md`) | `docs/manuals/index.md`: the role cards |
| `images/*.png`, `images/*.drawio.svg` | Each `<role>/index.md`: links grouped by category |
| | The "User manuals" nav in `zensical.toml` |
| | `images/example-screenshot.svg`, `example.md` (template, not in nav) |

A re-import overwrites the imported files, so fix a page's wording upstream in the LMS repo,
not here. The script tags PNG screenshots with `{ .screenshot loading=lazy }` on import.

## Steps

1. Run `scripts/import_manuals.sh` (optional argument: a different source folder).
2. For each `Not in <role>/index.md: <role>/<file>.md` line it prints:
   - Read the page's H1 and opening paragraph, and find its line in the upstream
     `<role>/index.md`. Reuse that link text and description verbatim.
   - Add `- [Title](file.md): description` under the best `## Category` in
     `docs/manuals/<role>/index.md` (see Categories below).
3. Add `{ "Title" = "manuals/<role>/file.md" }` to `zensical.toml` under the same role and
   category, in the same position. The nav mirrors each role index exactly: the role section,
   `manuals/<role>/index.md` first, then one sub-section per `##` category, in page order.
   `## Further reading` is not in the nav.
4. For a new `reference/about-*.md` page: file it under a category in `reference/index.md`,
   and add it under `## Further reading` on the index of each role that uses it (upstream
   lists these under "Reference" at the bottom of its role pages; here that heading is
   "Further reading").
5. For a page deleted upstream: the script removes the file, so remove its line from the role
   index, any Further reading list, and the nav. `git status` shows which files went.
6. Run `.venv/bin/zensical build`. Expect "No issues found": a missing nav file or broken
   link shows up as a warning.
7. Run `git status` and check that only the files you expect changed.

## Categories

Current `##` categories, in page order:

- **Learner:** Signing in · Getting around · Working through a course · Quizzes · Messaging
- **Educator:** Getting around · Learner progress · Quizzes · Messaging · Staff and roles · Audit and history · Learner administration
- **Course author:** Course content · Quizzes · Presence and inactivity
- **Administrator:** Getting around · Users · Messaging · Presence and inactivity · Deadlines
- **Reference:** Signing in · Courses and content · Learner progress · Quizzes · Messaging · Roles · Audit and records

Choosing one:

- Put a page in an existing category when it fits. Group by what the reader is trying to do
  (take a quiz, message someone), not by which screen the page uses.
- Keep names shared across roles: a quiz task is under "Quizzes" whichever role does it.
  The upstream manual's top-level `index.md` topics are a good guide to where a page belongs.
- Add a category only when nothing fits and at least one page needs it. Add it to the role
  index and the nav together. Keep each role's categories in the order a reader meets them
  (signing in and getting around first, administration last).
- Within a category, order pages as a person would do them (set up before take, take before
  review).

## Landing page

`docs/manuals/index.md` has one card per role plus Reference. Change it only when a role is
added or a role's scope changes. Card icons are Phosphor regular SVGs vendored in
`overrides/.icons/phosphor/` and used as `:phosphor-<name>:`. To add one, download it from
`https://unpkg.com/@phosphor-icons/core@2/assets/regular/<name>.svg`.
