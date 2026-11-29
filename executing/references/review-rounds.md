# Review rounds

## Check the review result

For each GitHub review round, open the [submitted review](../../review/references/surface-github.md#verify-the-submitted-review) from the handoff and verify that it records the round's verdict and reviewed commit. Before handing off or merging an accepted pull request, confirm that the review is `APPROVED` and its commit is the live pull request head.

If the review is missing, dismissed, or records the wrong verdict or commit, send the round back for the reviewer to complete on GitHub. If the pull request head moved after the review, dispatch a new round for the new head.

## Triage Review

The reviewer will return the review surface with a result: Accepted or rejected with findings.

For each finding from the reviewer decide:

- **Accept.** Fix the finding in this change. When successive findings share a cause, compare a structural change with fixing each case. Give whoever owns the scope the trade-off, the trend in findings across rounds, and the cost of continuing. Check every place the affected claim or behaviour appears. Replay the finding with the same inputs at the last reviewed revision and at the fix, and include the comparison in the handoff.
- **Reject.** Reply on the review thread with the evidence that the finding is incorrect.
- **Defer.** When the finding is correct but the fix falls outside the agreed change, explain why. For epic work, recommend whether the epic should take it. Record epic follow-up as a task, an issue, or both as appropriate. Record other follow-up as an issue.

Record the settlement of each round on the review surface, including rounds without blocking findings. Link the submitted review and state the verdict and how each finding was settled. When the task asks for council scores, point to the [council's score table](../../review/references/council.md#rounds-and-scores). For a pull request, that table is in its description. Read back the posted replies on their finding threads and link them in the handoff. Report any missing reply separately from the verified fix.
