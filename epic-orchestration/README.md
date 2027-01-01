# epic-orchestration

This skill runs an epic from handoff through acceptance and cleanup. It covers the passes that advance work on the board, the rulings that need an escalation, and the queue that brings reviewed work into the epic.

| File | What it covers |
| --- | --- |
| [SKILL.md](SKILL.md) | The pass, its authority and the record it reads |
| [Start](references/start.md) | Claim, branches, pull requests, schedule and first dispatches |
| [Dispatch](references/dispatch.md) and [Parallel siblings](references/parallel-siblings.md) | Dispatch preflight, prompts, model selection, starts from Broam and integration between siblings |
| [Review queue](references/review-queue.md) | Review handoff, CI, reviewer slots and queue order |
| [Merge a child](references/merge-child.md) | Merge authority, gates and checks after a merge |
| [Decide](references/decide.md) | How to make and record a ruling |
| [Recovery](references/recovery.md) | Blocked work, stale claims and incomplete handoffs |
| [Deferred findings](references/deferred-findings.md) | How to resolve a finding a reviewer deferred |
| [Acceptance](references/acceptance.md), [Finalize](references/finalize.md) and [Archive the board](references/archive-board.md) | Epic acceptance and closure |
| [Devcontainer](references/devcontainer.md) and [event examples](assets/events/) | The shared event path and example configuration |
| [Arena](references/arena.md), [Chain](references/chain.md), [Map-Reduce](references/map-reduce.md), [Project](references/project.md) and [Swarm](references/swarm.md) | How each pattern changes a pass |
| [Arena judging](references/arena-judging.md) | Grading candidates and combining verdicts |
| [Swarm races](references/swarm-races.md) | Choosing the winner and closing the losing arms |

## Sources

The skill is written in our own words. Swarm keeps pstack's race names `first pass`, `rank all` and `best-of`. Links to source repositories point to the commits we read.

| Source | License | What we drew on |
| --- | --- | --- |
| [cursor/plugins](https://github.com/cursor/plugins/tree/ae5650febf4320793844c12c4adaa937f417f8da/pstack/skills), `pstack`'s `arena` and `swarm`, read through the [pstack-portable](https://github.com/theoklitosBam7/pstack-portable/tree/ca3b1f2ee559fa15c3e9d2fbda01ac98560ade84/skills) port | MIT | In Arena, candidates see only their task. Judges read each submission in full, grade it against each criterion and refer to candidates by label. The judge chooses a base, incorporates the best ideas from the other candidates and can judge the remaining candidates when one drops out. Swarm runs races among arms working on one brief and decides them by `first pass`, `rank all` or `best-of`. |

The rest is our own. Our earlier `epic-orchestration` skill, developed from May to October 2026 in our previous skills repository, supplied the pass rules.

- The orchestrator delegates the epic's work to its children.
- One actor controls each task, and its release cues the handoff.
- Passes write status to repair the board. Releases advance the task.
- The orchestrator decides within its authority, uses the one-way-door test, chooses the smallest coherent solution and checks the code before narrowing a capability.
- The epic starts with a branch and a draft pull request opened with an empty commit. The pull request includes **What landed**.
- Each epic branch has one review in flight. The orchestrator enforces merge order and handles the `rebase expected` verdict.
- Dispatch has a preflight, uses a cherry-picked reference commit when children must ship a shared file and names the end-to-end test owner.
- Passes recover stale claims and blocks, run acceptance on the epic and finalize it.

Our November 2026 skills drafts supplied the five patterns and how to run them, including arenas judged by operators, a council or a single judge, chain links that each write the next link, swarm leaders and drones, and batches of mapper and reducer tasks. Lessons from our epics, vetted from memory notes, supplied the temporary backstop and the instructions for publishing a Git-backed board.

### Formats and tools

| Source | License | Use |
| --- | --- | --- |
| [kanban-md](https://github.com/antopolskiy/kanban-md) | MIT | Task boards, dependencies, claims and activity logs |
| [T3 Code](https://github.com/wyrd-company/t3code) | MIT | Orchestrator sessions and pass schedules |
| [Broam](https://github.com/wyrd-company/broam) | Apache-2.0 | Starts within the budget that pays for the epic |
| [Vector](https://github.com/vectordotdev/vector) | MPL-2.0 | Filtering and publishing board events |
| [Trowel](https://github.com/wyrd-company/trowel) | Apache-2.0 | Relaying GitHub and board events |
| [NATS](https://github.com/nats-io/nats-server) | Apache-2.0 | Event subjects, streams and durable consumers |
| [Dagu](https://github.com/dagucloud/dagu) | GPL-3.0 | Running the event workflow that wakes a pass |
| [AWS CLI](https://aws.amazon.com/cli/) | Apache-2.0 | Copying and reading back board archives |
