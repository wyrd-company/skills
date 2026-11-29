# Finalize

Read this when the epic pull requests have merged into the default branch, or when acceptance has passed for an epic whose children targeted the default branch. It closes the epic down: it checks that the work is finished, removes what the epic left behind, brings GitHub up to date, archives the board, and stops the schedule.

1. When the Pattern holds release children until after merge, verify that the accepted release input recorded on the epic task has landed on the default branch. Release any remaining holds for those children and dispatch each ready release child with that commit as its required release source. Use the child records to continue review or remediation on later passes. Before cleanup, verify the publication evidence each completed release task calls for and trace it back to the accepted commit. Confirm every child is `done`, or `archived` with the ruling that dropped it in its log, and that every agent has stopped.
2. Delegate the cleanup using the epic's ledger and recorded child thread links. Fast-forward the local default branch, remove the recorded epic worktrees, delete the epic and task branches locally and on the remote, settle the recorded threads, and remove unneeded scratch files and Docker artifacts. Before removing a path, verify any work and evidence it holds are either safe to remove or preserved. Check retained paths for disposable output. Record what remains, where it is and who owns it.
3. Close the issues whose goal is met. On any other, comment with what remains.
4. Bring the GitHub project up to date. Verify any open project conditions from [rulings](decide.md#return-the-ruling) against the live project before recording them as complete.
5. Close the epic task with a final log entry naming the merge commits and pull requests, then [publish the board changes](../SKILL.md#passes).
6. [Archive the board](archive-board.md).
7. Report to the workspace manager that the epic is finished.
8. Delete the schedule. Do this last: this pass is one of its runs.
