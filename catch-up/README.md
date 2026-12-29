# catch-up

The skill an agent uses when an operator asks to catch up on an older thread, branch, task or pull request. It checks live Git, GitHub, task and ledger state, drops and cleans up work that is clearly merged, superseded or obsolete, or checks conceptual fit, modernizes the branch when safe, and delivers a 15-second plain-language brief so the operator can return to flow.

It adapts the drop-or-continue workflow to our tooling and boundaries: leased pull-request updates and review checks stay in [executing](../executing/README.md), resource teardown goes through [ledger](../ledger/README.md), task records follow [task-ownership](../task-ownership/README.md), outside projects require approval under [upstream](../upstream/README.md), and summaries follow [reporting](../reporting/README.md).

| File | What it is for |
|---|---|
| [SKILL.md](SKILL.md) | Live-state triage, authority boundaries, Drop teardown and settling, Continue conceptual-fit check, rebase and brief |

## Sources

The skill is written in our own words. These works shaped it; nothing is copied from them. Each link is to the commit we read.

| Source | License | What we drew on |
|---|---|---|
| [t3dotgg/tstack](https://github.com/t3dotgg/tstack/tree/b4260d887cf22bd26617cdf86847138577d46414/skills/catch-up): `catch-up` | MIT | The core Drop-versus-Continue triage for returning to an older thread, authorizing closing this thread's own pull requests and obsolete issues on Drop while keeping shared issues open for a teammate's open pull request, posting a handoff comment on a superseding pull request, strict handle-based cleanup when untracked resources exist, settling in T3 Code only when every cleanup step succeeds, and the four-part 15-second brief (what this is, where it stands, what is left, next step). |
| [t3dotgg/tstack](https://github.com/t3dotgg/tstack/tree/b4260d887cf22bd26617cdf86847138577d46414/skills/modernize): `modernize` | MIT | Checking base-branch drift for conceptual conflicts beyond merge conflicts (ownership boundaries, restoring removed behaviour, creating two ways to do the same thing), aborting a rebase when a conflict reveals an architecture disagreement, and verifying intent with `git range-diff`. |

Formats and tools the skill uses, rather than drew on:

| Source | License | Use |
|---|---|---|
| [cli/cli](https://github.com/cli/cli) (`gh`) | MIT | Reading live pull requests, issues, CI and review state, and closing or commenting on organization-owned items. |
| [agynio/gh-pr-review](https://github.com/agynio/gh-pr-review) (`gh pr-review`) | MIT | Listing unresolved pull request review threads. |
| [antopolskiy/kanban-md](https://github.com/antopolskiy/kanban-md) | MIT | Inspecting, logging and archiving standalone task records. |
| `ledger` (`workspace-dotfiles`) | MIT | Listing, handing off and cleaning up thread-acquired resources, worktrees and branches. |
| [T3 Code](https://github.com/pingdotgg/t3code): `t3_thread_read`, `unwatch_pull_request`, `t3_thread_organize` | MIT | Reading compacted thread history, stopping pull-request watches, and settling a thread after a clean Drop. |
