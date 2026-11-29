# Map-Reduce

Split the work into independent chunks, work them in parallel with uniform mappers, then reconcile the mappers' outputs into one deliverable with reducers.

## How to choose

### Advantages

- High throughput: every chunk runs at the same time.
- Each mapper's task is small and alike, so cheaper models often suffice.
- The reducers find what crosses chunk boundaries, so the mappers do not have to.

### Disadvantages

- The split has to be truly independent. A hidden dependency between chunks surfaces late, at the reduce.
- Each reducer waits for every mapper in its batch.
- The mappers must deliver in one format, or the reduce becomes the real work.

### When to use

- A large analysis can run in parallel across independent inputs, such as code modules or groups of documents.
- Many changes of the same kind across a codebase.
- Chunks are mostly independent, and a reducer can resolve what crosses them.

### When NOT to use

- Use an [Arena](arena.md) to compare competing approaches to one problem.
- Use a [Chain](chain.md) when chunks have to run in dependency order.
- Use a [Swarm](swarm.md) or a [Project](project.md) when the work resists a clean split.

## Planning

### Pre-requisites

- Map-Reduce requires two or more chunks.

### Phase: Split

Choose how to split the epic's target, such as a codebase or a collection of documents.

- `by-module`: the modules to be changed or created, one chunk each.
- `by-deliverable`: the distinct deliverables of the epic, one chunk each.
- `by-directory`: use each immediate subdirectory of the target as one chunk.
- `manual`: when none of these fit, find what does and use it to draw the boundaries.

Assign one mapper to each chunk.

### Phase: Batches

Give each reducer the outputs of up to seven mappers. For a larger split, group the chunks into batches. Give each batch its own reducer and put another reducer above the batch reducers to reconcile their results. Add more levels of reducers as needed.

A later generation may split again and run another map-reduce on the result.

### Phase: Output

Define what every mapper delivers and where, so that a reducer can read it without the mapper: the format, and where in the epic branch it lands, such as a file under a path the epic names, or the change itself. Each mapper's output merges into the epic branch like any child's. If the mappers' outputs should not ship, the reducer's definition of done says to remove them. Define what each reducer delivers in the same way.

### Phase: Epic task

Write the epic task from the [epic template](../assets/epic.md). Under **Pattern**, add the split, the batches and the output formats.

```bash
kanban-md create "$TITLE" --dir "$BOARD" --tags epic --status backlog --body "$BODY"
```

### Phase: Reducer and mapper tasks

Write the tasks as a tree, with [task-authoring](../../task-authoring/SKILL.md):

- one reducer task per batch, as a child of the epic, or of the reducer above it;
- one mapper task per chunk, as a child of its batch's reducer task;
- each reducer task depends on the tasks below it.

The tree groups each batch under its reducer, and the dependencies set the order: the orchestrator dispatches the mappers first, and each reducer once every task below it is done, so the reducer starts from an epic branch that holds every output it reconciles. Its definition of done says what reconciling means for this epic: what it does with duplicates, conflicts and a missing chunk.

```bash
kanban-md create "$TITLE" --dir "$BOARD" --parent "$EPIC" --status backlog --body "$BODY"     # reducer
kanban-md create "$TITLE" --dir "$BOARD" --parent "$REDUCER" --status backlog --body "$BODY"  # mapper
kanban-md edit "$REDUCER" --dir "$BOARD" --add-dep "$MAPPERS"                                  # once the mappers exist
```
