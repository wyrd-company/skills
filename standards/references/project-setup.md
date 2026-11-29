# Project setup

Read this when making project and repository folders, adding worktrees, registering T3 Code projects or working with skill overlays.

## Projects and repositories

`/workspace` holds project folders, and a project folder holds repo folders. Make each with its Toha template, which `workspace-ansible` installs. Never make one by hand.

- **Project folder:** `toha apply project <folder>` in `/workspace`. It checks out the project's `memory` and `tasks`, and registers the folder as a T3 Code project named `$WORKSPACE_NAME <folder>`, such as `Toolchain apps`. Then give that T3 project an icon that fits it: a Lucide icon, or an emoji or a monogram when no Lucide icon fits. Set it with the T3 tool `t3_project_update` (`projectIcon`).
- **Repo folder:** `toha apply repo <repo>` in a project folder. It makes a bare clone, a `main` worktree (`fork` for a fork) and `worktrees/`, and registers the repo folder as a T3 Code project named for the repository. When `main` ships an icon, the template records it as `iconPath` in the repo folder's `t3.json`, and T3 Code shows it. When it does not, give the T3 project an icon as for a project folder.
- **Additional worktrees:** When adding a worktree from the bare repository, pass an absolute checkout path under the repo folder's `worktrees/`. A relative path can put the checkout in Git's administrative directory. From the checkout, run `git rev-parse --git-common-dir` and confirm it names the intended bare repository. Before pushing a task branch, check that the push updates the intended remote branch.

Both templates call `ensure-t3-project`, which registers a folder only when no T3 project has it yet. Run it to repair a folder made before the templates did this; its options are in the header of `/usr/local/bin/ensure-t3-project`. A T3 project belongs to the project folder or the repo folder, never to a worktree inside one.

## Skill overlays

Use a [skill overlay](instructions.md#skill-overlays) for instructions that hold for this workspace or one project and are needed only when that skill is used.

| Scope | Folder |
|---|---|
| Workspace | `/skills/`, the read-write mount of `${localWorkspaceFolder}/skills` on the host, created by `workspace-template` |
| Project | `<project>/.skills/`, created by `workspace-ansible`'s project template; projects are the immediate folders under `/workspace/` |

The project folder is `.skills/` because its sibling `skills/` may be a repository named `skills`. A top-level `AGENTS.md` in an overlay folder gives agents that folder's instructions; it is not included in the build. The [build contract](https://github.com/wyrd-company/skills/blob/main/CONTRIBUTING.md#building-overlays-the-interface-for-skills-sync) owns the overlay layout, merge rules, ignored metadata and validation.

After editing an overlay, run `skills sync`. It updates the clean base clone at `~/.local/share/skills/base`, builds the base followed by `/skills/`, then each existing `/workspace/*/.skills/` in project-path order, and publishes the shared view. Every project's overlay is included, so keep each rule scoped to its project. The [standards skill](../SKILL.md) gives the order of precedence when instructions conflict.

Codex and Pi read `~/.agents/skills/`, a generated real directory. Claude Code's per-skill links point into that same view. Each sync replaces edits to the view, including edits through Claude's links. Make shared skill changes in worktrees of `~/.local/share/skills/base`, keeping its `main` clean for fast-forward updates; make local changes in the overlay folders above. The dotfiles' [Skills guide](https://github.com/wyrd-company/workspace-dotfiles/blob/main/docs/skills.md) owns sync discovery, publication, failure recovery and migration.
