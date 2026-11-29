---
name: task-ownership
description: >
  Use when you claim a kanban-md task, work on one, block it, hand it off, resume it or close it. Covers what is specific to kanban-md: the claim, the log, the blocked mark, review rounds and finishing. Not for writing a task (`task-authoring`) or doing its work (`executing`).
---

This skill _supplements_ the [executing](../executing/SKILL.md) skill, it does not replace it. It provides you the instructions to manage a _task_ record during execution.

You own a task from the moment you claim it until you release it. While you hold it, keep one thing true: another agent, or a person, can pick the work up from the task record and the git history alone. Your session can end without warning.

People do not read tasks or the board. When people take part in the work (`hitl`), the agent assigned to help claims the task, notifies each of them when their part is needed (a `work` person when the task is ready to start), keeps the log and moves the task through its statuses.

Read the task, the issues it links, its log and the branch history before you start. Read the latest log entries first: they say where the work stopped.

```bash
kanban-md show "$TASK_ID" --dir "$BOARD_DIR"
```

## Claim

Claim the task and put the full thread id in your first log entry, so that anyone can see who holds the task and reach you.

```bash
kanban-md edit "$TASK_ID" --dir "$BOARD_DIR" --claim "$THREAD" --assignee "$OPERATOR" --timestamp --append-body "$BODY"
```

Never take a claim another holder still has. Escalate because this may be a thread race condition.

## Release

Save the state and log under your claim before a standalone release. Run `kanban-md show` and confirm that `Claimed by` names your thread and that the state and log were saved. `edit --release` clears the claim without checking its holder.

```bash
kanban-md edit "$TASK_ID" --dir "$BOARD_DIR" --release
```

Check that the claim cleared and the saved state and log are still present.

## Log

A claim lapses when the task goes without an update. Append each log entry through kanban-md while you hold the claim, so the tool records the update and renews the claim.

```bash
kanban-md edit "$TASK_ID" --dir "$BOARD_DIR" --claim "$THREAD" --timestamp --append-body "$BODY"
```

Confirm that the edit succeeds before committing the board.

Keep the log true. If the work diverged from what an entry says, fix the entry.

## Blocked

Record the reason for stopping and the evidence needed to resume. After the edit succeeds, follow [Release](#release).

```bash
kanban-md edit "$TASK_ID" --dir "$BOARD_DIR" --block "$REASON" --claim "$THREAD" --timestamp --append-body "$BLOCKED_LOG"
```

## Hand off for a review round

Use `handoff` to save the note, move the task to `review` and release the claim in one command.

```bash
kanban-md handoff "$TASK_ID" --dir "$BOARD_DIR" --timestamp --claim "$THREAD" --release --note "$HANDOFF"
```

Check that the note is recorded, the task is in `review` and the claim is clear.

## Pass a task to a named holder

1. **Sender.** Give the receiver the board, task id and your full thread id. If the receiver needs a thread, start it with those details and tell it to wait for your confirmation.
2. **Sender.** Use the same [`handoff --release` command and checks](#hand-off-for-a-review-round) as for a review round. Start the note with `TASK HANDOFF from <sender thread id> to <receiver thread id>`, using both full thread ids, and say where to resume. The marker tells [epic orchestration](../epic-orchestration/SKILL.md#control) the task is waiting for the receiver. Once the note is saved and the claim is clear in `review`, tell the receiver to proceed.
3. **Receiver.** Wait for the sender's confirmation and read the note naming your thread. Use [Resume](#resume) to claim the task, log the claim and move it to `in-progress`. Run `kanban-md show` and continue only when `Claimed by` names your thread. If the sender still holds the claim, wait for the handoff before retrying. If a third thread holds it, leave the claim in place and escalate.

`edit --release` leaves the task in its current column, where other agents can pick it up. The `kanban-md` CLI refuses `edit --release --claim`. An unrestricted `pick` can also claim a task in `review`.

## Receive review

```bash
kanban-md edit "$TASK_ID" --dir "$BOARD_DIR" --status in-progress --timestamp --claim "$THREAD" --append-body "REVIEW ROUND {N} TRIAGE"
```

## Resume

```bash
kanban-md edit "$TASK_ID" --dir "$BOARD_DIR" --status in-progress --timestamp --claim "$THREAD" --append-body "TASK RESUMED by $THREAD"
```

Take the claim, then read the last handoff or blocked entry. Clear the blocked mark only when the blocker has gone, and say in the log what cleared it.

```bash
kanban-md edit "$TASK_ID" --dir "$BOARD_DIR" --timestamp --claim "$THREAD" --unblock --append-body "BLOCK CLEARED:\n${WHAT}"
```

## Finish

Add a final log entry listing what was done. When the task finishes, move it to `done` while you hold the claim, so kanban-md records the time of completion. After the move succeeds, follow [Release](#release).

```bash
kanban-md edit "$TASK_ID" --dir "$BOARD_DIR" --timestamp --claim "$THREAD" --append-body "$FINAL_LOG_MESSAGE" &&
  kanban-md move "$TASK_ID" done --dir "$BOARD_DIR" --claim "$THREAD"
```
