---
flow: minimum-learning-time
audience: author
part: 1 of 3
url_paths: []
source_files:
  - submodules/Freedom-LS/freedom_ls/content_base/schema.py
  - submodules/Freedom-LS/freedom_ls/content_engine/schema.py
  - submodules/Freedom-LS/freedom_ls/form_engine/schema.py
  - submodules/Freedom-LS/freedom_ls/content_engine/management/commands/content_save.py
  - submodules/Freedom-LS/freedom_ls/learner_progress/learning_time.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/presence.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/views.py
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/course_topic.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/course_form.html
  - submodules/Freedom-LS/freedom_ls/learner_interface/templates/learner_interface/partials/learning_time_shortfall.html
  - submodules/Freedom-LS/freedom_ls/reports/gather.py
  - apps/qa_helpers/demo_courses_d.py
captured: 527effd7
upstream_flow: minimum-learning-time
---

# How to set a minimum learning time

Make learners spend a set amount of time on a topic, a course part or the whole course before
they can move on or start a quiz.

Part 1 of 3. Next: [How to meet a minimum learning time](../learner/meet-a-minimum-learning-time.md).

This page follows the course **UAS Battery and Maintenance Essentials**, which uses every kind of
minimum:

- the topic **LiPo Battery Safety** asks for 1 minute
- the topic **Storing and Transporting Batteries** asks for its estimated reading time, 1 minute
  11 seconds
- the part **Pre-flight Inspection** asks for 2 minutes across its two topics
- the part **Maintenance Records** asks for its estimated reading time, 19 seconds
- the **Battery and Maintenance Quiz** asks for 4 minutes of learning time on the course

## Who this is for

Course author.

## Settings

| Name | Type | Description | Required | Examples |
| --- | --- | --- | --- | --- |
| `minimum_learning_minutes` | Whole number | On a topic or a course part. The minutes of learning time the learner must spend there before they can complete it. Left out, there is no fixed minimum | No | `1` on LiPo Battery Safety, `2` on Pre-flight Inspection |
| `minimum_learning_estimated` | `true` or `false` | On a topic or a course part. With `true`, the minimum is the time the content takes to read and listen to, worked out for you. Left out, it is `false` | No | `true` on Storing and Transporting Batteries |
| `minimum_course_learning_minutes` | Whole number | On a quiz. The minutes of learning time the learner must have spent across the whole course before they can start an attempt. Left out, there is no minimum | No | `4` on Battery and Maintenance Quiz |

**Learning time** is the time a learner spends active on the course's topics. It counts only
while they are working on a topic page. See "What counts as learning time" below.

## A minimum on a topic

| Name | Type | Description |
| --- | --- | --- |
| `minimum_learning_minutes` | Whole number | The minutes the learner must spend on this topic |
| `minimum_learning_estimated` | `true` or `false` | Use the estimated reading and listening time as the minimum |

The learner can't select **Next**, or **Finish Course** on the last item, until they have spent
the minimum on that topic. The page says how much time is left, and counts it down while they
work.

Set one of the two, not both. The estimate counts the words on the page at 200 words a minute,
and adds the full length of every audio clip. It is worked out again each time the content is
loaded, so it follows your edits.

## A minimum on a course part

| Name | Type | Description |
| --- | --- | --- |
| `minimum_learning_minutes` | Whole number | The minutes the learner must spend across the part's topics |
| `minimum_learning_estimated` | `true` or `false` | Use the sum of the part's topic estimates as the minimum |

A part's minimum counts the time spent on all its topics together. A topic with no minimum of its
own opens **Next** straight away. The part's minimum is checked on its last item:

- When the part ends with a topic, **Next** on that topic stays closed until the part's minimum is
  met. In the example, that is **Flight Controller and Sensors**, the last topic of Pre-flight
  Inspection.
- When the part ends with a quiz, the quiz can't be started until the part's minimum is met. In
  the example, that is the Battery and Maintenance Quiz, at the end of Maintenance Records.

## A minimum across the course, before a quiz

| Name | Type | Description |
| --- | --- | --- |
| `minimum_course_learning_minutes` | Whole number | The minutes of learning time the learner must have spent on the whole course |

The learner can't start an attempt at the quiz until their learning time across the course
reaches the minimum. It counts every topic in the course, in any part. A learner who already has
an attempt open can carry on with it.

The minimum holds back starting the quiz, not submitting it. Time spent on the quiz itself never
counts.

When more than one minimum holds back the same button, the learner sees the one with the most
time still to go.

## What counts as learning time

Learning time counts only while the learner is active on a topic page:

- **Idle time stops counting.** After 150 seconds with no interaction, the clock stops until the
  learner interacts again. On a page with an inactivity rule, it stops at that rule's timeout.
- **Quiz time doesn't count.** Time on a quiz never adds to learning time.
- **Paused courses don't count.** Time on a course that is paused adds nothing.
- **Time already spent is kept.** Leaving and coming back carries on from the time spent so far.

**The rules are enforced on the server.** A learner who skips the button, or opens the next item
or the quiz by its address, is sent back until the minimum is met.

A minimum leaves the course's order alone. Items still unlock in order, and a quiz must still be
passed. Learning time is only recorded on a course that sets a minimum somewhere.

## What is checked

| Name | Accepted values |
| --- | --- |
| `minimum_learning_minutes` | A whole number above 0, on a topic or a course part |
| `minimum_learning_estimated` | `true` or `false`, on a topic or a course part. Not with `minimum_learning_minutes` on the same topic or part |
| `minimum_course_learning_minutes` | A whole number above 0, on a quiz |

## What learners see

On a topic with a minimum, **Next** is greyed out. The sentence above it says how much more time
is needed and how much the learner has spent, counting down as they work.

![The LiPo Battery Safety topic with Next greyed out and outlined, under the sentence Next opens after 45 seconds more learning time on this page.](../images/learner-meet-a-minimum-learning-time-02.png){ .screenshot loading=lazy }

*As Learner: Kabelo Seleka on LiPo Battery Safety, with its 1-minute minimum.*

On a quiz held back by a minimum, **Start Form** is greyed out, with the same kind of sentence. It
names the part or the course where the learner needs more time.

![The Battery and Maintenance Quiz with Start Form greyed out and outlined, under the sentence This quiz opens after 16 seconds more learning time in Maintenance Records.](../images/learner-meet-a-minimum-learning-time-05.png){ .screenshot loading=lazy }

*As Learner: the quiz waits for the Maintenance Records part's minimum.*

[How to meet a minimum learning time](../learner/meet-a-minimum-learning-time.md) walks through
it as a learner.

## What educators see

Educators see each learner's learning time on their course, topic by topic, beside each topic's
minimum. A minimum on a course part is not listed there.

![The Learning time panel for Annelie Pienaar: LiPo Battery Safety 1 minute 16 seconds against a 1-minute minimum, and four more topics.](../images/educator-see-a-learners-learning-time-03.png){ .screenshot loading=lazy }

*As Educator: each topic's time beside the minimum you set.*

See [How to see a learner's learning time](../educator/see-a-learners-learning-time.md).

## Result

Learners can't complete a topic or part, or start a quiz, until they have spent the minimum
learning time you set.

## What happens next

Learners work through the course with the minimums in place. See
[How to meet a minimum learning time](../learner/meet-a-minimum-learning-time.md).

## Related pages

- [How to meet a minimum learning time](../learner/meet-a-minimum-learning-time.md)
- [How to see a learner's learning time](../educator/see-a-learners-learning-time.md)
- [How to set an inactivity rule](set-an-inactivity-rule.md)
- [About loading course content](../reference/about-loading-course-content.md)
- [Course author pages](index.md)
