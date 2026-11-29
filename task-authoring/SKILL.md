---
name: task-authoring
description: >
  Use when writing a task, the ticket for one executor's piece of work, or deciding whether work needs a task, a GitHub issue or both. Covers the boundary between issue, task and pull request, the task's contract, its size, its Definition of Done, its context and its metadata. Not for claiming or working a task (`task-ownership`), planning an epic's tasks (`epic-planning`), or briefing a delegate whose result comes back to you (`standards`).
---

A task is the ticket to do a piece of work. It says what one executor will deliver, how completion is judged, and where the work stands. It does not define the goal: a GitHub issue or the operator's prompt does that.

Tasks live on a `kanban-md` board in a workspace project's `/workspace/{project}/tasks` folder or the workspaces tasks folder `/tasks`. Each tasks folder has a `default` board for its scope, and each epic has its own board under `epics/`, which the [planner](../epic-planning/SKILL.md) creates. The `kanban-md` skill covers the commands. The workspace's `AGENTS.md` files say which tasks folder serves which scope.

## Issue, task, pull request

| Record | Answers | Holds |
|---|---|---|
| GitHub issue | What is wanted, and why? | The bug, feature or improvement; the deliverable and its bar; reproduction; discussion; priority |
| Task | Who is doing which piece, and where does it stand? | The contract for one piece of work, the claim, status, log, blockers, handoff |
| Pull request | Is this change right? | The diff, review findings and replies, checks, approval, merge |

- **The issue owns the goal.** A task links its issue and says which part of the goal it delivers. It does not restate the goal. A task may deliver less than the issue asks, but it may not contradict it.
- **Change the goal on the issue.** When the work shows the goal or its bar is wrong, the issue is changed first, by someone with authority over it, and then the task. The wording for who holds that authority is being settled elsewhere; until then it is the thread's operator.
- **Links run one way.** The task links to issues and pull requests. Issues and pull requests link to each other and never to a task, because their readers may not have the board.
- **The counts vary.** One issue may need several tasks, and one task may close several issues.
- **Small work needs neither.** A fix that a few turns can finish and one pull request can explain goes straight to the pull request, from an issue or from nothing. Write a task when requested, the work will outlast a few turns, pass to another agent that owns the result, or need coordinating with other work. A delegate whose result comes back to you needs only a brief: the [instructions standard](../standards/references/instructions.md#briefs-to-delegates) says what one holds. Raise an issue when the goal needs agreeing, or will not be met today.
- **Work with no issue.** For anything larger, raise the issue first when the work fixes a bug in a repository, or adds or improves something its users will notice, or is a formal spike, whose report is committed to the repository. Chores, workspace maintenance and direct requests that finish where they started need no issue: the task states the goal itself. A quick spike made while answering a question or doing other work needs neither an issue nor a task.
- **Deferred work is an issue.** A board is a short-term place to organise work that is under way or about to start. The `backlog` status has one use: a planner puts an epic's tasks there, and the orchestrator moves them to `todo` as it launches the epic. Record anything to be done later as an issue, with its goal and bar.

When the work needs a task, read [Write a task](references/write-a-task.md) to prepare the contract, size the work, and fill in the Definition of Done, context and metadata.
