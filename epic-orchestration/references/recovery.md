# Recovery

Read this when the work has stopped moving by itself: a task is blocked, a session died or left its claim behind, a handoff looks incomplete, or a reviewer deferred a finding. It says what to check, what to repair, and what to escalate.

- **A blocked task:** check that its blocked entry names the need and the next step, and leave its work surface as it is. Escalate to write the tasks that remove the block, and record the hold. When it clears, resume the original executor, or dispatch a new one with the last handoff as its starting point.
- **A session that may have stopped.** Treat a completed-run notification as a cue to check the thread's current state, the task's claim and handoff, and the review surface when there is one. Leave a live session's claim in place. When a stopped thread still holds a claim or left an incomplete handoff, read the task log and branch history and check for unpushed work. Escalate when the evidence leaves the next step unclear. Log why the task needs repair. For a complete handoff, set the state it supports and release the stale claim. For an incomplete handoff, repair the claim and then dispatch.
- **A claim released with no handoff,** or a status that contradicts the task's own record: return the task to the state its evidence supports, and log why.
- **A handoff that looks incomplete:** do not dispatch onward until it is complete and the previous agent has stopped.
- **A deferred finding.** The reviewer recommends, an escalation decides and the pass logs the ruling on the epic task. When the affected unit has a release tag, compare the affected content with that unit's latest release tag. For a required fix to unreleased content, make the fix a condition of release. Apply the first route that fits.
  - Within the epic's authority, assign a small adjacent defect to an active child when the fix fits its contract and its checks can verify the fix. This includes defects that predate the epic. Explain in the ruling why the child's review can cover the fix.
  - For other fixes the epic's bar requires and its authority permits, assign the fix to an open child whose contract covers it. When none does, write a child with [task-authoring](../../task-authoring/SKILL.md) and make it a prerequisite of the gate that requires the fix.
  - Track remaining findings outside the epic's bar or authority as follow-up issues. Use [Decide](decide.md#return-the-ruling) to record and verify the follow-ups. In the next review, check the recorded outcome and that any published artifacts still match the accepted result.

To send the next agent, use [dispatch](dispatch.md).
