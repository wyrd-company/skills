---
name: workspace-migration
description: Use when moving a repository or project from one workspace to another. Covers Git worktrees, workspace settings, instructions, tasks and memory, T3 Code context, and cutover verification. Not for provisioning a workspace (standards).
---

# Migrate work between workspaces

The destination must be ready to continue the work before the source stops owning it. Treat the checkout, workspace configuration and T3 project as independent state. Use [executing](../executing/SKILL.md) to sequence and verify the change and the [workspace standard](../standards/references/workspace.md) to locate managed settings.

## Inventory both workspaces

- Identify the source and destination by workspace, canonical Git remote, and T3 project root. Find both containers' actual mounts before touching host paths. Prefer the existing destination checkout when it has the same remote.
- Compare Git refs, including local branches, tags, stashes and remote-tracking refs. Use `git worktree list --porcelain` on the common repository and inspect staged, unstaged, untracked and meaningful ignored files in each worktree. Check for detached heads, external T3 worktrees, local Git settings, hooks and symlinks.
- Read the enclosing and repository `AGENTS.md` files and the destination's existing instructions. Identify repository-specific Toha registrations, skill overlays, project tasks, memories, references and archives. Search the workspace's workflow settings and local service configuration for the old path and repository name. Distinguish configuration that assigns ownership from historical references and unrelated projects' dependencies.
- List T3 threads in the old repo project, paging through the results. Check archive and settlement state with thread details when the list omits them. Check any shared project that hosted work on this repo. Record active turns, worktree paths, and linked PRs or watches carried by work in scope. Recheck before cutover because reviews and workspace jobs can open new threads.

## Make the destination usable

- Preserve source refs and worktree state before reconciling the active branch names. A local fetch into a separate ref namespace or a verified Git backup preserves source tips without overwriting different destination branches. Recreate each continuing worktree at its recorded branch and commit with Git, then restore any staged, unstaged, and untracked work. A clean checkout at the same commit proves only committed files. Compare status, index, file contents and applicable worktree settings separately. Preserve a recoverable copy of data outside the active worktrees, such as reflogs or ignored work, when its value is uncertain.
- Merge repository-specific instructions and settings into the corresponding destination layer. Keep the destination's generated structure and existing project choices. Copy the repo's tasks, memories and archived work with their status, history and ownership intact, using the target stores. Preserve shared or historical originals where other work still refers to them. Verify content and disposition before removing a source copy.
- Resolve the destination T3 project by its actual root. Carry project scripts, defaults, tracked folders and other relevant settings across, rebasing absolute paths. Keep workspace-wide settings and provider credentials in their managed home.
- For each non-archived, unsettled repo thread, wait for a stable handoff point and transfer its context. Check the installed `t3_thread_transfer` tool's scope first. If it only forks in the same setup or merges within the same project, use `t3_thread_launch` to start a continuation in the destination with the source thread link, operator intent, decisions, current state, pending work, new paths, and relevant PR or task links. Read the continuation back and verify the destination can access any transcripts or artifacts it relies on. Preserve the moving repository's part of a shared thread in a handoff while leaving its broader work with its original project. Continue authorized PR monitoring in the destination when it was part of the work.

## Switch ownership

1. Recheck that neither workspace gained in-scope edits or live runs after the inventory. Keep a rollback copy or reversible move until destination verification is complete. For linked worktrees, preserve their original path map with the backup so Git can repair the references after restoration.
2. Move automation through the owning configuration. For a route that must have one owner, apply and verify source removal before enabling the destination. For Renovate, review both workspace branches of `workflows`, then check the live `/workflows/local/dependency-updates.yml` in each workspace and apply the supported relay setup. Keep terminal scheduler state with historical records when its thread IDs are source-local. Reconcile any live dispatch or wait before removing its route.
3. Archive the old T3 project with `t3_project_update` after verifying the handoffs. Read back its archive state and confirm the historic threads remain accessible. Remove source template registrations and live paths that could recreate or reopen the checkout. Retire the old repo and repo-owned archive once their destination copies are verified. Keep rollback data outside the active checkout paths.
4. Verify from both workspaces. The destination has the intended repository and worktrees, applicable instructions and settings, and readable work records and threads. The source has no active checkout, project or routing for the moved repo. Confirm unrelated mappings and destination work survived. Report the continuation links, findings that remain open and the location of any retained backup.
