# Types of work

Read this when you label a thread, ask for a start, or write a workflow that starts threads. Broam takes any word as a type: one that is not listed here becomes a new type, and its work misses the budget it was meant for without anybody being told. Use a name from these lists, exactly.

## Steps

Any work has these. They get no budget of their own.

| Type | What the thread does |
| --- | --- |
| `building` | Produces or changes something: implementing, remediating, designing, researching |
| `review` | Reviews or accepts what another thread made |
| `orchestration` | Plans work and runs it: planning, passes, escalations, cleanup |

## Standing work

It recurs and does not end. An operator can give each of these a budget.

| Type | What the thread does |
| --- | --- |
| `dependency-updates` | Reviews, fixes and merges updates of dependencies |
| `backlog-triage` | Goes through open issues: sorts, clarifies, merges and closes them |
| `backlog-work` | Does an issue from the backlog that belongs to no operator's epic |
| `failure-triage` | Finds out why a scheduled workflow failed, and repairs it |
| `release-watch` | Assesses or reacts to a new release of software that we follow |
| `upstream-watch` | Handles what happens on issues and pull requests that we have with outside projects |
| `workspace-manager` | Keeps a workspace in line with the workspace standard |

## Choose one

- A thread that does standing work takes that type, whichever step it is at. Its delegates take their step.
- Every other thread takes its step.
- A workflow passes the type to `t3-thread-start` as `WORK_TYPE`. Without it, the workflow's own name is sent, which makes a new type.

## Suggest a new one

When work recurs and no type here covers it, begin it under its step, such as `building`. It is standing work all the same, so suggest no epic for it. Suggest the type with a pull request that adds a row to **Standing work** in this file, in the repository that holds this skill. An operator merges it, and nobody else, because the merge is the approval. Once it is merged, use the name, also in the workflow that starts the work.
