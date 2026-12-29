---
name: catch-up
description: >
  Use when an operator asks to catch up or catch them up on an existing thread, branch, task or pull request, or wants to resume an older thread and decide whether its work is still needed. Covers checking live repository, GitHub and task state, deciding whether to drop or continue, closing and cleaning up obsolete work, checking conceptual fit before rebasing, and writing a scannable status summary. Not for ongoing implementation work (`executing`), claiming or logging active kanban-md tasks (`task-ownership`), writing standalone explanations or briefs (`reporting`), general resource teardown (`ledger`), or raising and replying on outside projects (`upstream`).
---

# Catch Up

Bring the operator back up to speed on an older thread quickly, or clear the thread out cleanly when the work is no longer needed.

## Scope and authority

A "catch up" request authorizes reading live state and acting on work owned by this thread:

- **On Drop:** close open pull requests and obsolete issues that this thread's work opened in repositories your organization owns; post a brief handoff comment on an organization-owned pull request that supersedes ours; log and finish or archive a standalone `kanban-md` task owned by this thread; stop watching the pull request; clean up resources tracked for this thread in `ledger`; and settle the thread once every step succeeds.
- **On Continue:** check conceptual fit against the target branch, rebase and update this thread's branch when every guard in [updating a pushed pull request branch](../executing/SKILL.md#updating-a-pushed-pull-request-branch) holds, and summarize where things stand.

Leave everything outside that boundary alone and report it to the operator:

- **Someone else's pull request:** do not merge, close or push to a pull request owned by a teammate or another active thread, because you do not own their work.
- **Outside projects:** do not close, comment on or rewrite history on a repository your organization does not own; follow [upstream](../upstream/SKILL.md) to draft any post for the operator's approval and leave the thread unsettled until they approve.
- **Tasks held elsewhere or belonging to an active epic:** do not archive or drop a `kanban-md` task claimed by another active thread or sitting on an active board under `epics/`; report the live state so the holder, epic orchestrator or operator decides. When the epic is already finished or archived and only this thread remains, you may clean up this thread's own leftovers and settle.
- **Approved pull requests and shared branches:** do not rewrite or force-push an approved pull request or a branch carrying someone else's commits, because doing so invalidates the review or overwrites their work; follow [updating a pushed pull request branch](../executing/SKILL.md#updating-a-pushed-pull-request-branch) and report the live state instead.
- **Unrecoverable local work and user edits:** do not discard staged, unstaged or untracked edits in a worktree, nor local commits that lack a verified recovery ref (such as a retained branch or a pull request head ref, including a closed pull request) as [removing a worktree and its branch](../ledger/references/worktree-cleanup.md) defines; keep them in place and leave the thread unsettled so the operator decides what to keep.
- **GitHub comments:** in repositories your organization owns, `gh` posts as the agent's GitHub App, so write direct comments without an extra attribution callout. On outside projects, [upstream](../upstream/SKILL.md#draft) sets the voice and footer.

## 1. Verify live state

Check the real sources before deciding; do not rely on what earlier turns remembered.

1. **Locate the work.** If the thread was compacted and its goal or linked items are unclear, inspect the thread history (with `t3_thread_read` in T3 Code) and locate its worktree, branch, pull request, issues, `kanban-md` task and `ledger list` entries.
2. **Fetch remote Git state.** Fetch the latest remote target branch — the pull request's actual base branch (such as `main`, an epic branch or a fork branch), not an assumed local branch — without editing the shared default-branch checkout. Inspect the active worktree for staged, unstaged or untracked edits, and check whether local commits exist that are not pushed.
3. **Check live GitHub state.** Inspect any pull request and linked issues on live GitHub, and search recent merged and open pull requests in the same area. For an open pull request, check `state`, `headRefOid` and `latestOpinionatedReviews` through the paginated GraphQL check in [updating a pushed pull request branch](../executing/SKILL.md#updating-a-pushed-pull-request-branch), check live CI (`gh pr view --json statusCheckRollup`, falling back to commit check runs and statuses as [GitHub pull request](../review/references/surface-github.md#check-the-surface) describes) and unresolved review threads (`gh pr-review review view --unresolved`), and note whether the repository is owned by your organization or is an outside project.
4. **Check task and epic state.** When a `kanban-md` task is linked, run `kanban-md show` to check its status, claim holder, latest log entry and whether its board sits under `epics/` and is still active.
5. **Decide whether the work is still needed:**
   - Was this thread's pull request already merged or closed? If so, check whether local commits remain that the merged or closed pull request did not include, consistent with [when the review closes without you](../executing/references/closing-and-merging.md#when-the-review-closes-without-you).
   - Does the problem still exist on the current target branch, or was it fixed, removed or obsoleted by a newer design?
   - Has a teammate or another thread already merged a fix or opened a further-along pull request for the same goal?
   - Is the remaining value still worth the operator's attention?

Choose **Drop** only when live evidence clearly settles that the work is done, superseded or obsolete and no active external holder or active epic blocks unilateral teardown. Choose **Continue** whenever the work is still needed, when dropping is a borderline call, or when any live source could not be verified.

You are ready to act when every reachable surface (Git, GitHub, task, ledger) has been checked live — with any unreachable surface recorded — and you have a clear **Drop** or **Continue** decision.

## 2A. Drop — close, notify, clean up, settle

Run these steps in order. If a step hits a guard or fails, stop that step, record the blocker and finish the remaining safe cleanup without settling.

1. **Close this thread's own GitHub items.** In repositories your organization owns, close open pull requests and obsolete issues opened by this thread's work with a brief closing reason naming and linking the merged or superseding change. When closing in favour of a teammate's or another thread's still-open pull request, leave the shared bug or feature issue open so their pull request can close it. For an outside project, do not close directly; draft the close comment under [upstream](../upstream/SKILL.md) for the operator's approval and note any active upstream watch to remove once confirmed.
2. **Notify on a superseding open pull request.** When closing our organization-owned pull request in favour of a teammate's still-open pull request, post a brief comment on their pull request linking ours, stating ours was closed in favour of theirs, and asking them to let the operator know directly if theirs will not merge. For an outside project, draft that comment under [upstream](../upstream/SKILL.md) instead of posting.
3. **Update a standalone task.** When this thread owns an open standalone `kanban-md` task (not already `done` or `archived`, unclaimed or claimed by this thread, and not on an active epic board): if this thread's pull request merged, record the merged pull request and finish the task as `done` ([task-ownership](../task-ownership/SKILL.md#finish)); if the work was superseded or is obsolete, append the drop reason and evidence links to its log under this thread's claim, archive it under the same claim (`kanban-md archive <id> --dir <board> --claim <thread>`), and release the claim ([task-ownership](../task-ownership/SKILL.md#release)). If the board is Git-backed and a Git operator is registered, commit the board update (and push when the board tracks a remote); otherwise note that the board update still needs committing.
4. **Clean up tracked and thread-owned resources.**
   - Stop watching any pull request this thread watches (`unwatch_pull_request` when in T3 Code).
   - Run `ledger list`. Hand off (`ledger handoff`) any resource another thread or task still needs. If a pull request could not be closed (such as an upstream pull request awaiting operator approval), keep its branch and any resources needed to act on it. Remove the remaining entries through [ledger clean up](../ledger/SKILL.md#clean-up), following [removing a worktree and its branch](../ledger/references/worktree-cleanup.md) for every worktree and branch so dirty user edits and commits without a verified recovery ref are preserved while superseded branches backed by a closed pull request head ref can be removed cleanly.
   - For any thread-started resource missing from `ledger` (such as an older background process, temporary database or container), stop or remove it only by a verified exact handle (exact PID after inspecting its command line, exact container or branch name); never kill or delete by matching a port, generic executable name or glob. Leave shared data, unverified items and dirty worktrees untouched and list them in the receipt.
   - Confirm that no background command or child thread started by this thread is still running, because T3 Code refuses to settle a thread with active background tasks.
5. **Settle or hand back leftovers.**
   - When every close, handoff comment, task update and cleanup succeeded, `ledger list` is empty, and nothing awaits the operator (no dirty files, no unrecoverable local commits, no upstream draft, no active epic hold), call `t3_thread_organize` with `action: "settle"` as your last tool call (when in T3 Code) and post a short receipt listing what was closed, commented on, updated and cleaned up.
   - Otherwise leave the thread unsettled and post a concise report of what finished, what was left untouched and the single action needed next.

## 2B. Continue — check fit, modernize, brief

Leave the thread unsettled on this path. When any live source required for a decision or update could not be reached, skip rebasing and pushing and go straight to step 3, naming which checks were blocked.

1. **Check conceptual fit before rebasing.** When this thread has a branch or pull request, compare the merge-base against the freshly fetched target branch. Inspect commits and merged or open pull requests landed since divergence for conceptual conflicts: changed APIs, types, schemas, invariants or ownership boundaries; deleted, moved or simplified paths; or whether landing this branch would restore removed behaviour or create two ways to do the same thing. Rebasing without Git conflicts does not mean the approach still matches the current codebase. If the goal still holds but the implementation no longer fits, stop before rebasing or pushing and describe the smallest credible rework in the brief.
2. **Modernize the branch when it still fits.** Skip this step when the thread has no branch or pull request, or when a required live source was unreachable.
   - **Check update guards:** Before rewriting or pushing a pull request branch, verify every condition in [updating a pushed pull request branch](../executing/SKILL.md#updating-a-pushed-pull-request-branch) and confirm a Git operator is registered (`git operator`). If any condition fails — the pull request is already approved, targets an outside project, carries someone else's commits, or has no registered Git operator — do not rebase or push; note why in the brief. Also check whether the local branch holds unpushed commits ahead of the verified pull request head (`headRefOid`): if it does, leave that local branch untouched (do not rebase or push it automatically), inspect the unpushed commits, and let the operator decide whether to push or drop them.
   - **Rebase and verify:** Rebase starting from the verified pull request head (`<expected-oid>`) onto the freshly fetched target branch. If the active checkout has uncommitted user edits, is in use, or is the shared default-branch checkout, run the rebase in a disposable worktree recorded in `ledger` and keep that checkout open until the push completes or is skipped. If a conflict exposes a product or architecture disagreement, abort the rebase and report it as rework rather than guessing. Compare pre-rebase and post-rebase commits with `git range-diff` and read the final diff to confirm no intended behaviour disappeared and no landed change was reverted. Run focused checks for the touched area, distinguishing real failures from pre-existing or environment issues; if the checks expose a regression, skip the push and report the failure in the brief.
   - **Push and clean up:** Re-verify the live pull request state (`OPEN`, `headRefOid` still equals `<expected-oid>`, unapproved) and push the verified rebased `HEAD` from that same checkout using the explicit leased push command in [updating a pushed pull request branch](../executing/SKILL.md#updating-a-pushed-pull-request-branch). If the lease is rejected, stop and report what moved rather than overriding it. Remove any disposable worktree through `ledger clean` only after the push finishes or is skipped.
   - **No pull request yet:** When a Git operator is registered and the local branch's worktree is clean, rebase onto the freshly fetched target branch, verify with `git range-diff` and focused checks, and leave dirty local edits untouched.
   - **Task log:** If this thread holds a `kanban-md` task claim and you updated the branch, record the new head and check result in the task log ([task-ownership](../task-ownership/SKILL.md#log)).
3. **Brief the operator.** Pitch the summary to the operator's profile, following [reporting](../reporting/SKILL.md#before-you-write): plain language, lead with the conclusion, describe every pull request, issue or task beside its clickable link instead of using bare numbers, keep observations separate from conclusions, and name anything not checked. Keep it scannable in 15 seconds, with no commit logs or diff play-by-play:
   - **What this is:** one sentence stating the goal and why it remains relevant.
   - **Where it stands:** clickable links to the pull request, issue or task (each described briefly), what exists so far, rebase or rework status, focused check results, and live CI and review state.
   - **What is left:** one to three bullets listing concrete blockers, remaining work or checks that could not run.
   - **Next step:** one concrete action or single decision, leading with your recommendation.

You are done on Continue when every reachable surface has been checked live (with unreachable ones named), any safe rebase has been verified and pushed (or skipped with its reason), and the four-part brief is posted with the thread left unsettled.
