# Closing and merging

## When the review closes without you

When you find the pull request was merged or closed while you were still working, or the review ended the work rather than asking for changes: do not push, merge or reopen. Leave your local commits where they are. Report which commits the review did not include and whether each looks covered already. Then stop. Whoever dispatched the work decides what happens to the rest. A review round that rejects with findings is not this: [triage it](review-rounds.md#triage-review).

## Merge

By default you do not have merge authority.

If you have been granted merge authority perform the merge.

- SSH fast-foward merge GitHub PRs so they close as merged.
- `gitpr merge`

Do not change the branch between approval and merge: a rebase or a late commit means the merged change is not the reviewed one.
