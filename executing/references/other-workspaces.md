# Work in another workspace

Read this when a request or a task needs changes in a repository that is not set up as a repository folder in this workspace.

Each repository belongs to one workspace, where its bare repository, auto-advancing default branch, `AGENTS.md` chain, references, tasks, memory, and skill overlays live. Do not clone a repository from another workspace into this workspace or `/tmp` to edit it, commit to it, or open a pull request, even for a one-line fix or to save a round trip: working outside its owning workspace misses its local context, leaves stale copies behind, and splits follow-up work across workspaces.

## What stays local

- **In-workspace repositories:** work directly only in repositories already set up in this workspace—repository folders under `/workspace/<project>/<repo>`, this workspace's own workflow branch at `/workflows/local`, project `tasks/` and `memory/` checkouts, and workspace or project skill overlays under `/skills` and `<project>/.skills`.
- **Read-only inspection and reference clones:** reading issues, pull requests, releases, or files through `gh`, or keeping an unmodified read-only clone in `<project>/references/`, is not working on the repository and does not require a thread in another workspace.
- **Sync-managed copies of shared repositories:** checkouts that tooling maintains for reading or building in this workspace—such as `~/.local/share/skills/base` or `/workflows/main`—are not places to edit or open pull requests. Open a thread in the workspace that owns that repository instead.

## Open a thread in the owning workspace

1. **Find the owning T3 environment and active repository project.** Call `t3_environment_links` to list linked T3 environments. For each reachable environment, call `t3_project_list`, paging through `nextCursor` until `nextCursor` is `null`. Select an active project (`archivedAt` is `null` and `deletedAt` is `null`) that matches the target repository by `title`, `workspaceRoot` under `/workspace/<project>/<repo>`, or `repositoryIdentity`. Skip archived projects left behind after a migration.
   - **If no reachable linked environment has an active project for the repository** (for example, the workspace topology is hub-and-spoke so the target workspace is not linked here, a linked environment is unreachable, or the repository is not set up in any linked workspace): stop and report which linked environments were checked and which were unreachable. Do not clone the repository locally as a fallback.
2. **Choose the launch parameters.**
   - **Model selection:** check the target project's `defaultModelSelection` from `t3_project_list`. When it is `null`, call `orchestrator_capabilities` with the target `environmentId` and pass a supported `modelSelection` (`instanceId`, `model`, and any needed `options`); omitting `modelSelection` on a linked project without a default fails the launch.
   - **Workspace strategy:** pass `workspaceStrategy: { "type": "root" }` (or omit `workspaceStrategy`). Do not pass `{ "type": "worktree" }` for a repository folder project, because a repository folder holds a bare clone rather than a working tree.
   - **Top-level thread visibility:** omit `delegatedFrom`. Setting `delegatedFrom` across environments hides the launched thread from the user's sidebar in T3 Code. Name this thread and environment in the message body instead.
3. **Launch the thread with a self-contained brief.** Call `t3_thread_launch` with the target `environmentId`, `projectId`, a clear `title`, the launch parameters above, and a `message` that:
   - follows the agent-to-agent message convention: opens by stating that you are an agent rather than a human operator, and names this thread's `$T3CODE_THREAD_ID`, environment, and registered operator (if any);
   - does not tell the launched thread to run `git operator set --from <this-thread-id>`: Git operator registrations are stored per workspace, so `--from` cannot copy a registration across environments; note that the launched thread will need an operator to register (or a Kynes token when unattended) before committing or pushing;
   - carries everything the other thread needs without relying on this conversation's history or uncommitted local files: the goal, constraints, relevant issue/PR/URL links, and Definition of Done.
4. **Hand off the thread link.** Confirm the launch succeeded and return the launched thread's `link` verbatim to the operator. If work in this workspace depends on that change, record the dependency and wait or mark the local work blocked rather than editing the other repository here.
