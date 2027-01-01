# Dispatch

Read this when a task is ready for its next agent to implement, remediate, review or accept it. It covers preflight, the prompt, model selection and asking Broam for the start.

## Before every dispatch

Read the record yourself, not a summary of it: the status, the claim, the blocked mark, and the task's own gates (`hitl`, `council`, its dependencies, and anything its Definition of Done says about order or approval). If these do not add up to one clear next step, do not dispatch: escalate.

`hitl` names the people who take part, by role. For `work`, dispatch the agent that helps them, and name them in its prompt. For `judge` or `accept`, the step that needs them waits: notify them, and log the hold.

Confirm that any handoff before this one is complete and that the previous agent has stopped.

Before dispatching a review or recheck, confirm that the task is in `review` with its claim released and that the latest handoff names the live head on the review surface. Ask the reviewer to recheck the task state and head at entry and return a stale dispatch to the pass. Apply the CI gate and queue rules in [Review queue](review-queue.md). Use [review triage](../../review/references/triage.md#before-dispatch) to set the level and check that the reviewer can do the required work. When the record leaves the risk signal unclear, escalate that question before dispatch.

Check fixture identity and authorization requirements before dispatching the review, as [executing](../../executing/SKILL.md#independent-review) directs.

## The prompt

Dispatch each task to its own agent session, which outlives the pass. Keep the prompt minimal and do not paste the task into it:

```text
<Implement|Remediate|Review|Accept> task <id> on board <dir>. Epic task: <id>.
Base: <epic branch> at <sha>
Merge on acceptance: <yes, as the Authority section delegates | no: accept and hand off> (reviews only)
Surfaces in play: <for parallel siblings: what else is being touched, and by which task>
```

For every review dispatch, including follow-up rounds, tell the reviewer to read and follow [review](../../review/SKILL.md) at the level triage set or higher, submit the verdict on the review surface, and include the submitted review's URL in the handoff for a GitHub pull request. Authorize fresh, read-only [lens reviewers](../../review/references/lenses.md) whenever the round runs at or rises to `high`. After a rejection on GitHub, dispatch the follow-up round to a reviewer that posts under the identity whose changes request is open, and name that identity.

Tell each child to stop unneeded running resources at handoff and transfer the remaining epic-owned resources to the epic's [ledger](../../ledger/SKILL.md). Record the child's thread link on the epic task when you dispatch.

Send remediation back to the executor's own session: it holds the context, and its claim names its thread.

When dispatching siblings that share a base or an integration seam, use [Parallel siblings](parallel-siblings.md).

## The model

**A model the operator named decides,** whether or not it is listed below. Look in the thread, the epic and the task, whose `model` and `effort`, when set, decide for its executor. When the operator named only part of the choice, such as a provider, an effort or a provider to save for other work, choose the rest from the list within that limit. An unlisted model with no effort named runs at its default.

Otherwise choose from the models trusted with the work, at each dispatch, because usage and which models can be reached change:

```bash
models types                                                # the types of work
models list <type> <level>                                  # to execute
models list review <level> --apart-from <provider>/<model>  # to review what that model made
session-quota                                               # each provider's weekly usage, and its pace
```

- **Type:** for execution, the type that names the task's work, or `execute` when none is closer.
- **Level:** the task's `complexity` for execution, `normal` when unset. For a review, the level triage set.
- **Reviewer:** `--apart-from` takes the model that executed the work, so that another maker's model reviews it. When that leaves no model you can use, run it again without `--apart-from`.
- **Candidates:** the listed models whose `REACHABLE` is `yes` or `unknown` and that `delegate_task` can run. A `NOTE` is an owner's instruction about that model.

Choose among the candidates by usage first, then by cost:

1. **Usage.** Prefer a model whose provider is behind pace, then on pace, then ahead of pace, as long as enough is left to finish the work. What a provider has left at its reset is lost, and one that runs out early stops all the work that needs it. A row of `session-quota` that names model families, such as Fable, counts only for those models. When several rows count for a model, the one furthest ahead of pace decides. A model with no current reading counts as on pace.
2. **Cost.** Of the models still equal, take the cheapest. The list is in that order.

`orchestrator_capabilities` gives the provider instance and the name of the effort option to pass for the model. Where another instruction names a type and a level, such as for an escalation or a lens, the rest of the choice is the same.

When `delegate_task` cannot run the model the operator named, the lookup fails, or there are no candidates, do not dispatch: any other model is one that nobody asked for or trusted with the work. Report what failed where your role reports what stops it:

- **A pass of an epic** logs the hold on the epic task and notifies the operator. An escalation needs the same lookup, so it cannot settle this.
- **A reviewer** records the lens as [missing](../../review/references/lenses.md#missing-lenses).
- **Anyone else** hands off as [blocked](../../executing/SKILL.md#being-blocked).

## Ask Broam

This applies when you have the tool `request_start`: [Broam](https://github.com/wyrd-company/broam/blob/main/docs/user/agent-tools.md) then keeps the epic to its budget. Once a dispatch is ready to go, call `request_start`, and then do what its answer says. Ask for each `delegate_task`, an escalation included. A message to a session that exists needs no start.

- **`request_id`:** make it from the record: the epic, the task, the role and a number, such as `checkout-task-12-review-2`. A later pass then asks for the same start instead of dispatching the task twice. A new round, a new attempt and each of several at once, such as a council's members, take the next number.
- **`work_type`:** the delegate's step from the [types of work](../../budgets/references/types.md#steps).
- **`models`:** name the cheapest of [the candidates](#the-model) from each provider, in the list's order, and leave usage to Broam, which weighs it: you do not need `session-quota`. With Broam, a model that shows `no, until` a time is a candidate too, even when all of them do: Broam waits for the first limit to reset. Name such models last, because the first one is where the work goes when Broam does not answer. One with a plain `no` is no candidate. When the dispatch needs one particular model, such as one the operator named or a council member's, name that one alone. Use T3 Code's names from `orchestrator_capabilities`, which calls `claude` `claudeAgent`.
- **`models` for a review:** leave out every provider that did part of the work, because Broam may later move the thread to any model you name. `--apart-from` takes one, and Broam may have moved the executor too, so check which providers its thread ran on. Only when that leaves no candidate, those that show `no, until` a time included, does the lookup's exception for a reviewer apply. Then log that the review comes from the builder's provider. For a follow-up round, name only models that post under the identity it needs.

Broam's answer names no effort. Pass the one that the picked entry has in the list for this dispatch's own type and level.

When the answer says to wait, finish the rest of the pass first, other dispatches included. Then call `wait_for_start` for as long as the latest answer has the work open within ten minutes or says to ask again in a minute. When it opens later or at no known time, log the hold on the epic task with the request ID, the opening time, and the start and `last_answer` that the answer names, wake a pass at that time, or within an hour when there is none, as [the pass](../SKILL.md#passes) describes, and end this one. The next pass asks again with the same request ID.

When the answer is an error, correct what it names and ask again. If you cannot, or if Broam does not answer and the model it tells you to begin with shows `no`, log the hold and notify the operator: an escalation would need a start too.
