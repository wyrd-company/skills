# Swarm races

Read this when the Swarm pass handles a race.

## Races

Arms of a race run the same task. Each delivers on its own branch.

- **`first pass`:** arms release for review as they finish. The first one accepted merges. Then stop the other arms' sessions, archive their tasks with the reason, and delete their branches.
- **`rank all` and `best-of`:** arms release for review once delivered, but their reviews wait for the ruling. Once every arm is in `review`, escalate once to rank them against the criteria in the **Pattern** section, and log the RACE RULING it returns. Then queue the winner's review, archive the other arms with the ruling, and delete their branches. For `rank all`, the ruling keeps the whole ranking, which is the point of a race between models.

```text
Rank the race of epic task <id> on board <dir> against the criteria in its Pattern section, and return the RACE RULING. Do not write to the epic task.
```
