# Deferred findings

Read this when a reviewer deferred a finding and the epic needs a ruling on what to do with it.

- **A deferred finding.** The reviewer recommends, an escalation decides and the pass logs the ruling on the epic task. When the affected unit has a release tag, compare the affected content with that unit's latest release tag. For a required fix to unreleased content, make the fix a condition of release. Apply the first route that fits.
  - Within the epic's authority, assign a small adjacent defect to an active child when the fix fits its contract and its checks can verify the fix. This includes defects that predate the epic. Explain in the ruling why the child's review can cover the fix.
  - For other fixes the epic's bar requires and its authority permits, assign the fix to an open child whose contract covers it. When none does, write a child with [task-authoring](../../task-authoring/SKILL.md) and make it a prerequisite of the gate that requires the fix.
  - Track remaining findings outside the epic's bar or authority as follow-up issues. Use [Decide](decide.md#return-the-ruling) to record and verify the follow-ups. In the next review, check the recorded outcome and that any published artifacts still match the accepted result.
