# Review and merge

Read this when a child has been released for review, a review is waiting its turn, or a merge has landed in the branch the children target.

Every child gets its own independent review, as in [executing](../../executing/SKILL.md). The executor completes the checks it owns, records any outstanding CI in the handoff, releases the task for review and stops. The pass dispatches the review in turn.

Before dispatching a review, the pass verifies that required CI has passed at the live pull request head. Send CI failures to the executor for remediation. Before merging, the actor merging verifies that both the approval and the required CI apply to the live head and that the checks have passed.

The merge goes to the reviewer only when the epic task's **Authority** section delegates merging into the branch the children target. Then the acceptance is the authorization, and the reviewer merges at the moment it accepts, when every precondition holds at once, and adds the merge to **What landed** on the epic pull request, when there is one. Without that authority, the reviewer accepts without merging and hands off. Notify the operator that the merge is theirs: they merge, and close the task, and the merge wakes the next pass. When the children target the default branch, this is a merge into the default branch, and needs authority for that.

- **One active reviewer per target branch.** During remediation or a logged hold, let the next eligible child use the slot. Requeue a task when it is released again or its hold clears, using the pattern's queue order.
- **The merge queue lives in the epic task's log.** After each merge, log the new head and remaining order. When a child reaches the front of the queue, compare its live diff with intervening merges. If it needs a rebase or needs to wire a sibling's changes, send it back to the executor with the current base and the changes to integrate. A reviewer reads the queue and starts final checks once any merge ordered ahead of it has landed.
- **Ordering is yours to prevent.** If X must not merge before Y, do not dispatch X's review. If you miss it, the reviewer approves the change and rejects the review as "rebase expected", so the next round only checks the rebase.
- **Check after each merge:** the head of the branch the children target, that nothing is unpushed, and, when there is an epic pull request, that **What landed** was updated.

A reviewer releases the task in `review` with a `REVIEW ROUND` entry that says the result. Rejected, or approved with a rebase expected: send remediation to the executor's session when its turn comes. Accepted and merged: the reviewer has closed the task. Accepted without merging: the operator merges and closes it. The [review](../../review/SKILL.md) skill is the reviewer's side of all this.

To dispatch the next review, use [dispatch](dispatch.md).
