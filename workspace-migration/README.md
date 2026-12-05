# Workspace migration

Use this skill to move a repository or project between existing workspaces while preserving the work that people and automation must be able to resume.

| File | What it is for |
|---|---|
| [SKILL.md](SKILL.md) | Inventory, destination verification, T3 context transfer and cutover |

## Sources

The skill is written in our own words from the workspace migration procedure.

| Source | License | Use |
|---|---|---|
| [Workspace standard](https://github.com/wyrd-company/skills/blob/e121d0d446280c93347565d6709aa5867db96b8b/standards/references/workspace.md) | Same repository | Workspace layout and the managed homes of repository configuration and instructions |
| [Dependency update setup](https://github.com/wyrd-company/workflows/blob/f897afc886f003d0c3eec93b66904d437f720787/skills/dependency-updates/references/setup.md) | No license specified | Route ownership, workspace branch settings and applying the relay |

The procedure uses Git worktree and ref commands, plus the installed T3 Code project and thread tools.
