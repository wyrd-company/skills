# Workspace migration

Use this skill to move a repository between existing workspaces while preserving the work that people and automation must be able to resume.

| File | What it is for |
|---|---|
| [SKILL.md](SKILL.md) | Inventory, destination verification and cutover |
| [Preserve Git and worktrees](references/git.md) | Ref and worktree transfer, recovery copies and proof |
| [Hand off T3 projects and threads](references/t3.md) | Cross-workspace project settings, active context and PR watches |
| [Move workflow ownership](references/workflows.md) | Finding, changing and verifying automation routes |

## Sources

The procedure comes from the author's walk-through of a live repository migration.

| Source | License | Use |
|---|---|---|
| [Workspace standard](https://github.com/wyrd-company/skills/blob/e121d0d446280c93347565d6709aa5867db96b8b/standards/references/workspace.md) | Same repository | Workspace layout and the managed homes of repository configuration and instructions |
| [Dependency update setup](https://github.com/wyrd-company/workflows/blob/f897afc886f003d0c3eec93b66904d437f720787/skills/dependency-updates/references/setup.md) | No license specified | Single workspace ownership and updates through pull requests to workspace branches |
| [Checkout updates](https://github.com/wyrd-company/workflows/blob/f897afc886f003d0c3eec93b66904d437f720787/README.md#checkout-updates) | No license specified | Registry matching, fast-forward behavior and relay regeneration |

| Tool | Use |
|---|---|
| Git | Refs, bundles, worktrees, index and patch inspection |
| T3 Code | Linked environments, project settings, thread handoffs and PR watches |
| Toha | Repository template registration |
| Docker and SSH | Identify workspace mounts and reach the files through authorized access |
