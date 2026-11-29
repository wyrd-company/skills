# epic-orchestration

This skill runs an epic from handoff through acceptance and cleanup. It covers the passes that advance work on the board, the rulings that need an escalation, and the queue that brings reviewed work into the epic.

| File | What it covers |
| --- | --- |
| [SKILL.md](SKILL.md) | The pass, its authority and the record it reads |
| [Start](references/start.md) | Claim, branches, pull requests, schedule and first dispatches |
| [Dispatch](references/dispatch.md) and [Parallel siblings](references/parallel-siblings.md) | Dispatch preflight, prompts, model selection and integration between siblings |
| [Review and merge](references/review-and-merge.md) | Review eligibility, checks, merge order and authority |
| [Decide](references/decide.md) and [Recovery](references/recovery.md) | Rulings, stalled work and deferred findings |
| [Acceptance](references/acceptance.md), [Finalize](references/finalize.md) and [Archive the board](references/archive-board.md) | Epic acceptance and closure |
| [Devcontainer](references/devcontainer.md) and [event examples](assets/events/) | The shared event path and example configuration |
| [Arena](references/arena.md), [Chain](references/chain.md), [Map-Reduce](references/map-reduce.md), [Project](references/project.md) and [Swarm](references/swarm.md) | How each pattern changes a pass |

## Sources

The skill is written in our own words. It draws on no other skill.

### Formats and tools

| Source | License | Use |
| --- | --- | --- |
| [kanban-md](https://github.com/antopolskiy/kanban-md) | MIT | Task boards, dependencies, claims and activity logs |
| [T3 Code](https://github.com/wyrd-company/t3code) | MIT | Orchestrator sessions and pass schedules |
| [Vector](https://github.com/vectordotdev/vector) | MPL-2.0 | Filtering and publishing board events |
| [Trowel](https://github.com/wyrd-company/trowel) | Apache-2.0 | Relaying GitHub and board events |
| [NATS](https://github.com/nats-io/nats-server) | Apache-2.0 | Event subjects, streams and durable consumers |
| [Dagu](https://github.com/dagucloud/dagu) | GPL-3.0 | Running the event workflow that wakes a pass |
| [AWS CLI](https://aws.amazon.com/cli/) | Apache-2.0 | Copying and reading back board archives |
