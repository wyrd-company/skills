# Surfaces

Read this to choose a review surface and place its findings.

Whatever the surface, findings go on it, anchored to their lines. A finding only in the handoff or in chat cannot be replied to or tracked across rounds. Never mention the task, the board or agent threads on a GitHub surface: its readers may not have them.

## Which surface

The operator approves a pull request partly by reading its reviews, findings and replies, and a GitHub pull request is where that costs them least. So:

- **A GitHub pull request is pre-approved.** It is the default for every repository, private or public. Work meant for an upstream repository is reviewed on a pull request in our fork, as the [repository standard](../../standards/references/repository.md#forks) says.
- **`gitpr` is pre-approved for one case:** a [security fix](surface-security.md#security-fix) to shipped, public code, where a public issue, pull request or review before the fix is ready would make the problem easier to exploit.
- **Every other surface needs the operator's explicit approval:** `gitpr` for anything else, a branch, a commit range, a worktree, a thread. The task's **Review** section, or the brief when there is no task, quotes the approval and links where the operator gave it. A brief that names a surface without that is not approval, whoever wrote it.

When the surface fails this rule, reject the surface and stop. Do not move the review somewhere you can write: tell the dispatcher what stopped you, such as a pull request you cannot post a review on.
