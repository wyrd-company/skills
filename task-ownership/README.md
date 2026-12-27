# task-ownership

The skill an agent uses to manage a `kanban-md` task record while carrying out work. It supplements `executing` rather than replacing it: while an agent holds a task, the record and Git history stay complete enough for another agent or person to pick up the work if the session stops.

It covers reading a task and its log before starting, claiming a task and recording the thread identity, coordinating human-in-the-loop (`hitl`) participants, saving state under a claim before releasing it, renewing claims through log updates, marking and clearing blocks, handing off for a review round or to a named next holder, receiving review, resuming, and recording completion. Writing a task is in `task-authoring`; the execution workflow itself is in `executing`.

| File | What it is for |
|---|---|
| [SKILL.md](SKILL.md) | Claiming, releasing, logging, blocking, handing off, resuming and finishing a `kanban-md` task |

## Sources

The skill is written in our own words. It was introduced alongside `executing` to separate `kanban-md` task-record operations from the general execution workflow, and refined from observed `kanban-md` CLI behaviour on live boards (saving state under a claim before standalone release, using `move` to record transition timestamps, and coordinating named handoffs through `handoff --release`). No third-party skill shaped it.

Formats and tools the skill uses, rather than drew on:

| Source | License | Use |
|---|---|---|
| [antopolskiy/kanban-md](https://github.com/antopolskiy/kanban-md) | MIT | The board CLI (`show`, `edit`, `handoff`, `move` and `pick`) whose claim, logging, blocking, handoff and completion commands the skill documents. |
