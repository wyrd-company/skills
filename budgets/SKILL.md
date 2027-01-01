---
name: budgets
description: >
  Use when you plan, start, launch, label or end work in a workspace that shares its coding-agent subscriptions through Broam (you have tools such as `show_budget`), when you start recurring work, or when an operator's initiative looks finished. Covers the operator's epics, standing work and personal work, making a thread count for the right budget, suggesting an epic or a type of work, and ending an epic. Not for planning tasks (`epic-planning`), running them or asking Broam for a start (`epic-orchestration`).
---

Operators and agents share one picture of what work there is and what matters. Anyone may suggest a change to it, and it changes when an operator approves. A suggestion never holds up work: make it, then carry on with the work as it counts today.

## What work belongs to

| Kind of work | Ends? | What puts a thread in it |
| --- | --- | --- |
| **An operator's epic:** an initiative that an operator wants done | Yes | Its thread group |
| **Standing work,** such as dependency updates | No | Its [type of work](references/types.md) |
| **Personal work** of an operator: neither of the above | No | Who began it |

When two apply, the first in this table wins.

An operator's epic begins with the outcomes it is meant to produce, and has a budget and a thread group. It pays for everybody who works on it, in whatever workspace. The board that `epic-planning` makes is a plan inside it: an operator's epic can take several boards, and none of them is an epic of its own in Broam.

## Broam's own instructions

Broam's tools say to send an estimate for every epic and to report each one finished. Follow this skill instead. An operator's epic is usually a budget that stands by itself, with an ID such as `storefront`. Sending `storefront/<board>` would make a second epic inside it, and a notification that the operator can do nothing with.

`send_estimate` and `finish_epic` are for one case: the operator gave this work a share of its own inside another budget. `show_budget` then names a path, `<a>/<b>`. Use exactly that path, and never make one up.

## Make a thread count for its work

Do this once, when you start the work. Without Broam's tools, do only step 1.

1. **Group.** For an operator's epic, put the thread in the epic's group with `t3_thread_group`, unless it is there already. Pass the group's `id`, `name` and `icon` exactly as the epic task or your brief records them, or as `t3_thread_list` shows them on another thread of the epic. When the thread is already in another group, leave it there: step 3 makes it count.
2. **Type.** Give `label_thread` the `work_type` from the [list](references/types.md): the standing work's, or else the step that the thread does.
3. **Check.** Call `show_budget`. For an operator's epic, when it names any budget but the epic's, call `label_thread` with the epic's budget ID as `owner`, and check again. This happens when the thread's type has a budget, because Broam looks at the type before the group. `show_budget` with `all` lists the budgets with their IDs.

For standing and personal work, set no group and no `owner`.

A delegate counts where the thread that started it does, so it needs none of this. A thread made with `t3_thread_launch` has no such parent. When you launch one for an operator's epic, put it in the group yourself as soon as it exists, with its `threadId`, and its `environmentId` when it is in another workspace. Name the epic, its budget ID and its group in the message, so that the thread can do the other steps.

## Suggest an epic

When work that needs more than one task belongs to no operator's epic, no standing work and is not an operator's personal work, suggest an epic to the operator:

- its name, and the outcomes it is meant to produce;
- its thread group: a name and an icon;
- its share of the week, which is a first guess until there is an estimate, and which budget or Unassigned gives it, from `show_budget` with `all`.

When the operator approves, put this thread in the new group first, because a group exists only once a thread is in it. Then tell them the steps, which only a person can do: on Broam's **Budgets** page, press **Add budget**, tick the group under **Covers**, enter the name and the share, and press **Add budget** again. Afterwards, [check](#make-a-thread-count-for-its-work) the thread.

When the operator dismisses a suggestion, ask why and record the answer as an observation in memory, tagged `budgets`.

## End an epic

An operator's epic ends when its outcomes are met, or when something else matters more. The operator decides that, working with the agents. An agent decides that the outcomes are met only when the operator left that decision to it, in the epic task's **Authority** section or in a [Kynes token](../kynes/SKILL.md).

When the outcomes look met, check that nothing of the epic is left to do on any of its boards. The threads of its group, in every workspace you can reach, show what there is. Then:

1. **Report against the outcomes:** each one, with the evidence that it is met.
2. **Suggest to end the epic,** or, when the decision was left to you, record it with that report on the epic's issue or pull request, where it outlasts the board, and tell the operator that the epic has ended.
3. **Have the budget ended.** When it stands by itself, no tool can do that. Tell the operator: on the **Budgets** page, press the budget's name, then **Edit budget**, then **Remove budget**. When `show_budget` names a path `<a>/<b>`, call `finish_epic` with it once the operator has said that the epic ends or you have decided it with their authority.

When the operator ends an epic early, raise what is left as issues in the backlog first, then do step 3.
