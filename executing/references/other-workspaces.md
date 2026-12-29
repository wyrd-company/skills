# Work in another workspace

Read this when a request or a task needs changes in a repository that is not set up as a repository folder in this workspace.

Each repository belongs to one workspace, where its bare repository, auto-advancing default branch, `AGENTS.md` chain, references, tasks, memory, and skill overlays live. Do not clone a repository from another workspace into this workspace or `/tmp` to edit it, commit to it, or open a pull request, even for a one-line fix or to save a round trip: working outside its owning workspace misses its local context, leaves stale copies behind, and splits follow-up work across workspaces.

## What stays local

- **In-workspace repositories:** work directly only in repositories already set up in this workspace—repository folders under `/workspace/<project>/<repo>`, this workspace's own workflow branch at `/workflows/local`, project `tasks/` and `memory/` checkouts, and workspace or project skill overlays under `/skills` and `<project>/.skills`.
- **Read-only inspection and reference clones:** reading issues, pull requests, releases, or files through `gh`, or keeping an unmodified read-only clone in `<project>/references/`, is not working on the repository and does not require a thread in another workspace.
- **Sync-managed copies of shared repositories:** checkouts that tooling maintains for reading or building in this workspace—such as `~/.local/share/skills/base` or `/workflows/main`—are not places to edit or open pull requests. Open a thread in the workspace that owns that repository instead.

## Open a thread in the owning workspace

1. **Look up the owning workspace and T3 project in `repo-registry`.** Run `repo-registry lookup <owner>/<repo> --json` (or pass the full remote URL for non-GitHub hosts). The registry returns the canonical `repo`, `workspace`, `environment_domain`, `environment_id`, `project_id`, `project_title`, and `workspace_root`.
   - **If `repo-registry lookup` exits `3` (not registered):** stop and report to the operator that `<owner>/<repo>` is not registered in `repo-registry` (if it already exists in a workspace, that workspace can register it with `repo-registry register` or `repo-registry sync`). Do not guess a project by folder name alone and do not clone the repository locally.
   - **If `environment_id` belongs to another workspace, verify reachability:** call `t3_environment_links` and confirm `environment_id` is listed and `status` is `reachable`. If it is unlinked (for example, in a hub-and-spoke topology) or unreachable, stop and tell the operator which workspace (`workspace` / `environment_domain`) and T3 project (`project_title` / `project_id`) own the repository rather than cloning it locally.
   - **If `environment_id` matches the current workspace** (for example, you started in `/workflows/local` or another project in the same workspace): omit `environmentId` on `t3_thread_launch` and pass `projectId` from the lookup result.
2. **Choose the launch parameters.**
   - **Model selection:** check the target project's `defaultModelSelection` via `t3_project_read` (`environmentId` and `projectId`). When it is `null`, call `orchestrator_capabilities` with the target `environmentId` (omitted when launching locally) and pass a supported `modelSelection` (`instanceId`, `model`, and any needed `options`); omitting `modelSelection` on a linked project without a default fails the launch.
   - **Workspace strategy:** pass `workspaceStrategy: { "type": "root" }` (or omit `workspaceStrategy`). Do not pass `{ "type": "worktree" }` for a repository folder project, because a repository folder holds a bare clone rather than a working tree.
   - **Top-level thread visibility:** omit `delegatedFrom`. Setting `delegatedFrom` across environments hides the launched thread from the user's sidebar in T3 Code. Name this thread and environment in the message body instead.
3. **Launch the thread with a self-contained brief.** Call `t3_thread_launch` with the target `environmentId` (when launching in another workspace), `projectId`, a clear `title`, the launch parameters above, and a `message` that:
   - follows the agent-to-agent message convention: opens by stating that you are an agent rather than a human operator, and names this thread's `$T3CODE_THREAD_ID`, environment, and registered operator (if any);
   - does not tell a thread launched in another workspace to run `git operator set --from <this-thread-id>`: Git operator registrations are stored per workspace, so `--from` cannot copy a registration across environments; note that the launched thread will need an operator to register (or a Kynes token when unattended) before committing or pushing;
   - names the expected target repository (`<host>/<owner>/<repo>`) and instructs the launched thread to check its repository's `origin` remote (for example `git -C <repo>.git remote get-url origin`) before making changes, stopping and reporting to the operator if it does not match;
   - carries everything the other thread needs without relying on this conversation's history or uncommitted local files: the goal, constraints, relevant issue/PR/URL links, and Definition of Done.
4. **Hand off the thread link.** Confirm the launch succeeded and return the launched thread's `link` verbatim to the operator. If work in this workspace depends on that change, record the dependency and wait or mark the local work blocked rather than editing the other repository here.
