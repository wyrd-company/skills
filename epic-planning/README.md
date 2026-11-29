# Epic planning

Use this skill to turn an agreed goal and bar into work that an orchestrator can run. The plan names the pattern, lays out the tasks, and places acceptance where the result can be judged.

| File | What it is for |
|---|---|
| [SKILL.md](SKILL.md) | The planning inputs, required deliverables and handoff |
| [references/arena.md](references/arena.md) | Competing attempts judged against one rubric |
| [references/chain.md](references/chain.md) | Measurable work in sequential slices |
| [references/map-reduce.md](references/map-reduce.md) | Parallel chunks reconciled by reducers |
| [references/project.md](references/project.md) | A dependency graph of tasks and checkpoints |
| [references/swarm.md](references/swarm.md) | Specialists coordinating within named boundaries |
| [references/release.md](references/release.md) | Authority, accepted inputs and publication gates |
| [assets/epic.md](assets/epic.md) | The epic task template |

## Sources

The skill retains wording from the MIT-licensed sources below. Links to source repositories point to the commits we read.

- [Arena](references/arena.md) follows pstack's wording for the judge reading every candidate, picking a base, grafting the best ideas onto it and verifying the result. It also retains pstack's warning about one attempt locking in the wrong shape, the instruction to turn a description of success into gradeable criteria, and the rubric's concrete and vague examples.
- [Project](references/project.md) uses pstack's phrase “would lock in the wrong shape” and Osmani's “Map what depends on what.” Its instruction to write no code while planning also follows Osmani's wording.
- [Swarm](references/swarm.md) keeps pstack's race names `first pass`, `rank all` and `best-of`, and its instruction to name each arm's model.

| Source | License | What we drew on |
|---|---|---|
| [cursor/plugins](https://github.com/cursor/plugins/tree/ae5650febf4320793844c12c4adaa937f417f8da/pstack/skills), `pstack`'s `arena` and `swarm`, read through the [pstack-portable](https://github.com/theoklitosBam7/pstack-portable/tree/ca3b1f2ee559fa15c3e9d2fbda01ac98560ade84/skills) port | MIT | Arena's candidates work on the same brief. A judge reads each candidate's work in full, picks a base, combines the strongest parts and verifies the result. The judge alone sees the three to six gradeable criteria. Swarm draws on partitioning the work, racing workers on identical tasks, or combining both. |
| [ben-alkov/the_swarm](https://github.com/ben-alkov/the_swarm/tree/54773289162ee71300e7b6e800634b7be0dd806b/src/skills/swarm-map-reduce), `swarm-map-reduce` | GPL-3.0-or-later, with the Geographic Use Restriction Addendum | Map-Reduce draws on its ideas for splitting the work `by-directory` or `manual`, assigning each chunk a mapper, giving mappers a shared output format, having reducers wait for their mappers and batching large splits. Our rules use at least two chunks and cap a batch at seven mappers. Swarm's partition strategies draw on the same split. |
| [addyosmani/agent-skills](https://github.com/addyosmani/agent-skills/tree/301b02b12bff98e4688e6984af6556802322bbde/skills/planning-and-task-breakdown), `planning-and-task-breakdown` | MIT | Project draws on this through our earlier `planning` skill. It maps dependencies and works from the bottom up. It writes no code while planning, keeps the branch working after each task, tackles risky work first and uses checkpoints. It defines shared contracts before work on either side and sequences migrations and shared-state changes. |
| A web search summary citing [Augment Code](https://www.augmentcode.com/guides/swarm-vs-supervisor), [Star](https://star.global/posts/orchestrator-vs-swarm-ai-agent/), [Towards AI](https://pub.towardsai.net/agent-swarming-ab4c509f2987), [Splunk](https://www.splunk.com/en_us/blog/learn/openai-swarm-framework.html), [Egor Pushkin](https://www.linkedin.com/pulse/orchestrating-swarms-agents-from-micromanaged-progress-egor-pushkin-m0hdc) and [a video](https://www.youtube.com/watch?v=4e5SGwiF0Xs) | Not stated | Swarm passes control through handoffs. This makes work modular and lets agents act with fewer central decisions. It suits work with clear handoffs across domains, steps that are hard to predict, or too much work for one agent. Strict sequencing, high-risk or irreversible work, and tasks one agent can handle make other patterns a better fit. |

The rest is our own. Our drafts for the earlier `executing` skill supplied the patterns and their planning rules.

- The five patterns and their layout, from choosing a pattern to planning in phases.
- The gladiator and drone roles.
- Arena's `by-model`, `by-approach` and `by-grid` and its choice of judges.
- Swarm's experts, teams and leaders, and how drones talk.
- Chain's links, its setup link and the hill climb.
- Map-Reduce's `by-module`, `by-deliverable` and generations of reducers.
- The rules on the goal, the bar and the GitHub project.

Our earlier `task-authoring` skill supplied the rules for stating a user-facing outcome before splitting work, mapping every child to that goal and judging acceptance on the epic task. Our earlier `epic-orchestration` skill supplied the epic branch and the requirement to review each child into it. Our own epics supplied the board for each epic, the release plan and planning tested specifications with their implementation.

### Formats and tools

| Source | License | Use |
|---|---|---|
| [antopolskiy/kanban-md](https://github.com/antopolskiy/kanban-md) | MIT | The epic's board, its tasks and their dependencies. |
