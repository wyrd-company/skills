# Merge a child

Read this when checking a child's merge authority, preparing to merge, or verifying a merge that landed.

Whoever merges follows the [merge gates](../../review/references/merge.md#merge).

The merge goes to the reviewer only when the epic task's **Authority** section delegates merging into the branch the children target. Then the acceptance is the authorization, and the reviewer merges at the moment it accepts, when every precondition holds at once, and adds the merge to **What landed** on the epic pull request, when there is one. Without that authority, the reviewer accepts without merging and hands off. Notify the operator that the merge is theirs: they merge, and close the task, and the merge wakes the next pass. When the children target the default branch, this is a merge into the default branch, and needs authority for that.

- **Check after each merge:** the head of the branch the children target, that nothing is unpushed, and, when there is an epic pull request, that **What landed** was updated.

Accepted and merged: the reviewer has closed the task. Accepted without merging: the operator merges and closes it. The [review](../../review/SKILL.md) skill is the reviewer's side of all this.
