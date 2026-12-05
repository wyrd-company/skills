---
name: workspace-migration
description: Use when moving a repository from one workspace to another. Covers Git worktrees, repository settings and instructions, task and memory records, T3 Code context, and cutover verification. Not for provisioning a workspace (standards).
---

# Move a repository between workspaces

Run the cutover from a thread outside the source repository, so the migration can finish after its checkout is moved and project archived. Use [executing](../executing/SKILL.md) to sequence the change and the [workspace standard](../standards/references/workspace.md) to find managed configuration.

## Record and prepare both sides

1. Confirm the two workspace identities, the canonical Git remote, and the intended destination path. Use authorized SSH or workspace execution to inspect the files on each side. On a shared container host, use `docker inspect` to map container paths to host mounts. Use linked T3 environments for project and thread operations. If either filesystem is inaccessible, report the missing access before attempting the cutover.
2. Keep one migration record outside the source checkout, in the task log or a private directory accessible from the destination. Give each item a source, a destination or disposition, and the evidence that verifies it. Record every ref and object ID, worktree path, branch, HEAD and status (including staged, unstaged and untracked files), where its preserved data lives, and any meaningful ignored files. Include instructions, template registrations, Git settings, hooks, project records, T3 projects and threads, and each automation route. Recheck the source against the inventory immediately before retiring it.
3. Reuse the existing destination checkout when its remote matches. Otherwise use the workspace standard's repository template. Follow [Preserve Git and worktrees](references/git.md) to import refs, worktrees and local changes. Merge repository-specific `AGENTS.md` instructions, local settings and overlays into their equivalent destination layers, keeping the destination's template structure. Move repository-owned tasks, memories, references and archives with their history and statuses. Keep shared records where other work uses them and link them from the destination.
4. Follow [Hand off T3 projects and threads](references/t3.md). Follow [Move workflow ownership](references/workflows.md) for paths and applications to check.

## Verify, switch and retire

1. Before removing source routes or paths, reconcile every item in the migration record. Compare Git IDs, status, patches and file contents as described in the Git reference. Read the destination's effective `AGENTS.md` chain. Load task and memory records through the tools that normally read them, and compare archives by file list and content. Read back destination T3 settings and continuations. Verify the existing destination work and unrelated configuration survived.
2. Make rollback possible from outside the source workspace. Keep a private copy or reversible move outside both active checkout paths, with the old path map, registrations and settings. Record its location, owner, restore commands and retirement criterion in the migration record and use [ledger](../ledger/SKILL.md) to track the resource. Follow the workspace backup policy. If no policy covers it, hand the backup to the destination owner and keep it until they release it. If unique work cannot be verified in the destination or the backup, leave its source in place and report the gap.
3. Apply and verify the automation cutover. When a route requires one owner, verify source removal before enabling the destination. If destination verification fails, disable the new route before restoring the old one. Restore original paths and repair linked Git worktree references before re-enabling source automation that needs them.
4. Archive the old repo's T3 project and confirm the historic threads remain readable. Remove its source Toha entry and any other active registration that would recreate the checkout. Retire the source checkout and repository-owned archive once their verified copies are ready. Recheck both workspaces against the migration record and confirm there is no source checkout with the moved Git remote and no active source route or project for it. Report the verified destination, continuation links, and backup location.
