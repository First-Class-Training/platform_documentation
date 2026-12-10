---
kind: concept
audience:
  - author
  - admin
source_files:
  - submodules/Freedom-LS/freedom_ls/content_engine/management/commands/content_save.py
  - submodules/Freedom-LS/freedom_ls/content_engine/management/commands/content_validate.py
  - submodules/Freedom-LS/freedom_ls/content_engine/ignore_list.py
  - submodules/Freedom-LS/freedom_ls/base/git_utils.py
  - submodules/Freedom-LS/freedom_ls/form_engine/models.py
  - submodules/Freedom-LS/docs/product/content-editing-workflow.md
  - submodules/Freedom-LS/claude_plugins/fls-content/commands/init.md
  - submodules/Freedom-LS/claude_plugins/fls-content/commands/validate-content.md
  - submodules/Freedom-LS/claude_plugins/fls-content/skills/content-types/resources/file-layout.md
captured: ac12bca7
---

# About loading course content

Understand how course content gets from your files into the learning system: what the load
checks, what it skips and what it changes.

## Who this is for

- **Course author**, when you work with the content files yourself, or need to know why a
  publish was refused.
- **Administrator**, who runs the load for authors who don't.

Most course author pages leave all of this out. They describe each setting and what it does.
This page covers the mechanism behind them.

## How it works

Your courses are Markdown and YAML files in a git repository. Loading reads those files and
saves them into the learning system's database, where learners see them.

- **Everything loads at once.** A load reads every content folder of the site and saves them as
  one change. If any check fails, nothing is saved, so learners never see half a change.
- **The files are the whole site.** Content the site holds that the folders lack is retired, so
  a folder left out of a load retires everything in it. Nothing is deleted, and learners' records
  stay. See [How removing files retires content](#how-removing-files-retires-content).
- **Only committed content loads.** The live content always matches a commit, so you can tell
  which version of a course a learner saw.
- **Every item keeps an id.** The load uses it to recognise content after you edit, move or
  rename it. See [About content ids](about-content-ids.md).

## What the load checks, and what it changes

The load is the `content_save` command. It reads every file under the folders you give it and
saves them as one change. If any check fails, it saves nothing and tells you what to fix.

What you give the load:

| You give | What it means |
| --- | --- |
| One or more content folders | Every folder your site's content comes from. Several folders, even in different repositories, load together as one save |
| The site name | The site the content belongs to. It comes last, after the folders |
| `--generate-uuids` | Writes an id into each content file that has none. Use it once for new files, then commit the files it changed |
| `--allow-course-retire` | Lets the load retire a course whose files are gone. Without it, such a load is refused |

What the load refuses:

- **Uncommitted files.** Every file under a folder must be committed to git. A modified, staged,
  deleted or untracked file stops the load, and the refusal lists each one. That way the live
  content always matches a commit. A development copy of the learning system skips this check,
  so you can preview edits before committing them.
- **Files without an id.** Each course, topic, form and question keeps a uuid in its front
  matter. The id lets the learning system recognise the item after you edit, move or rename it.
  A new file has none, so the load refuses it until you run with `--generate-uuids`.
- **Overlapping folders.** No folder may be given twice or sit inside another.
- **Content that fails the check.** The load runs the same check as `content_validate` first.

What the load records:

- **The commit.** Each successful load is recorded with the commit of every folder it read. You
  can later tell which version of the content was live at any time. No screen shows this record
  yet.
- **Question versions.** Every change to a quiz question keeps the old wording and records a new
  version, a typo fix included. An attempt keeps the versions the learner was served, so an edit
  reaches only attempts started after it. Stored scores never change. This is how an attempt
  record can show the exact wording a learner saw. See
  [About quiz attempt records](about-quiz-attempt-records.md).

### Leaving files out

A `.fls-content.yaml` file at the root of the content repository can hold an `ignore:` list. Each
entry is a file or folder path, relative to the repository root. A folder covers everything in it.
There are no wildcards.

```yaml
ignore:
  - notes/planning.md
  - source-material
```

The load, `content_validate` and the offline validator in the `fls-content` plugin all leave these
paths out. Ignored files must still be committed, or the load refuses them.

A file or folder whose name starts with `_` or `.` is skipped too, so a `_drafts` folder never
loads.

## What happens when you load

A load has three stages, and you can stop after any of them.

**The check.** `content_validate` reads one content folder and reports what is wrong, without
saving anything. It prints nothing when the content is valid, apart from warnings. A warning, such
as a scored question with no `explanation`, doesn't stop a load. An error names the file, the
field and the problem. The load runs the same check, so a folder that passes it fails the load
only on the rules below.

**The commit.** The load reads committed files only, so commit every change first. If anything
under a folder is uncommitted, the load lists each file and saves nothing.

**The load.** `content_save` takes every folder your site loads from, then the site name. A
folder it does not get has its content retired, so give it all of them every time.

New files have no id yet, so the first load after you add them stops and counts the missing ids.
Running it again with `--generate-uuids` writes an id into each of those files and saves. The
files on disk have now changed, so commit them straight away. Until you do, the next load
refuses them as uncommitted.

### The load's summary

A load that saves ends with a summary. This example shows one new question and one reworded one:

```text
Retired: 0. Un-retired: 0.
Question versions: 1 new, 1 revised, 24 unchanged
  <content folder>/my_course/3. quiz/1. basics.yaml: v1 → v2 (question)
✓ Successfully saved all content for site: <site name>
Images: 2 seen (2 optimised).
```

- **Retired** counts what the load took away from learners because its files are gone. It
  should be 0 unless you meant to remove something. **Un-retired** counts what came back.
- **Question versions** counts the questions that are new, changed and unchanged. Each changed
  question gets its own line, with its old and new version numbers and what changed, such as
  `question`, `options` or `explanation`.

Learners see the new content straight away. A quiz attempt already under way keeps the questions
it started with.

## How removing files retires content

Content is retired when its files are gone from a load. That covers a whole file or folder, and
also a part of a file. A question is gone when its section is deleted from the page file, from
its `---` line to the line before the next `---`. An option is gone when its entry leaves the
question's `options:` list.

Retiring hides the content from learners. Nothing is deleted, and learners' records stay.
[How to retire course content](../author/retire-course-content.md) says what learners and
educators see.

A load that would retire a whole course stops before it changes anything and names the course.
That catches the common mistake, a folder left out of the load. Only a load run with
`--allow-course-retire` goes ahead and closes the course to every learner.

The summary's first line counts what was retired and brought back, by kind:

```text
Retired: 2 (Topic 1, FormQuestion 1). Un-retired: 0.
```

A course shows as `Course`, a course part as `CoursePart`, a quiz or form as `Form`, a page as
`FormPage`, a question as `FormQuestion` and an option as `QuestionOption`. A load that fails or
is refused prints no count and retires nothing.

## How restoring files brings content back

Retired content comes back when its files return with their original `uuid`, usually from
the commit before they were removed. The next load counts them under **Un-retired**, and
learners' earlier records attach to them again.

The id is what matters, not the wording. A file retyped from scratch and given a new id with
`--generate-uuids` loads as new content, and the old copy stays retired. See
[About content ids](about-content-ids.md).

## Related pages

- [How to retire course content](../author/retire-course-content.md)
- [About content ids](about-content-ids.md)
- [About quiz attempt records](about-quiz-attempt-records.md)
- [How to set a quiz time limit](../author/set-a-quiz-time-limit.md)
- [How to draw quiz questions from a pool](../author/draw-quiz-questions-from-a-pool.md)
