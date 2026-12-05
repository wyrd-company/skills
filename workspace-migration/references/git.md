# Preserve Git and worktrees

Use this when carrying Git state between the repository folders. Obtain a stable inventory before copying. Use `git worktree list --porcelain` against the common repository, then run `git status --porcelain=v2 --untracked-files=all` in each worktree. List ignored files separately with `git ls-files --others --ignored --exclude-standard -z` and identify the ones that contain work or settings. Keep the entire source Git common directory and worktrees in the private recovery copy when they contain reflogs, unreferenced objects, in-progress operations or other state a ref fetch cannot represent.

## Refs and branches

On a shared host, run Git as the checkout owner with explicit paths to the bare repositories. Confirm both remotes identify the same repository. Fetch source refs into a new namespace named for the source workspace. If the workspaces are on separate hosts, make a Git bundle with `git bundle create <bundle> --all` in the source repository, transfer it through the authorized file channel, and use its destination-local path in place of the source repository.

```bash
git --git-dir="$destination_git" fetch --atomic --no-tags --no-write-fetch-head \
    "$source_repo_or_bundle" "refs/*:refs/migration/$source_workspace/*"
git --git-dir="$source_git" for-each-ref --format='%(refname) %(objectname)'
```

Compare every exported ref's object ID against the destination namespace. This includes the tip of `refs/stash` when present. Record `git reflog show refs/stash` if there is a stash and keep its reflog in the recovery copy. When a worktree's detached HEAD would fall outside the export, preserve it with a temporary migration ref before fetching or creating the bundle. Verify Git connectivity at the destination. Keep stash, patch and local ref contents in the private migration record.

Restore absent branch and tag names from the snapshot. If a destination branch has the same name at a different commit, keep it and restore the source branch as `archive/<source-workspace>/<branch>`. Create the migrated worktree on `archive/<source-workspace>/<branch>` at the recorded source commit. The migration can hand over that local branch for the work owner to resume. Preserve a conflicting tag in the snapshot namespace and record the mapping. Recreate linked worktrees with `git worktree add` from the destination repository at each recorded branch and HEAD. Compare destination and source upstreams and hook or local config settings before carrying them over. Update paths and retain valid destination settings.

## Worktree changes

For a worktree with an ordinary, merged index, capture its staged and unstaged tracked changes separately from that worktree. Store them in the private migration directory.

```bash
git diff --cached --no-ext-diff --binary --full-index > "$staged_patch"
git diff --no-ext-diff --binary --full-index > "$unstaged_patch"
git ls-files --others --exclude-standard -z > "$untracked_paths"
```

Copy the untracked and selected ignored files with their relative paths, modes and symlinks. A tar archive with a NUL-delimited path list works for names containing spaces or newlines. Keep excluded caches out of the active checkout. When the source is in a merge or rebase, has an unmerged index, or has Git index flags or submodule work the patches cannot preserve, retain its full metadata and worktree and resume at a stable point before cutover.

In a clean destination worktree at the recorded HEAD, check and apply the staged patch with `git apply --check --index` and `git apply --index`. Check and apply the unstaged patch with `git apply --check` and `git apply`. Skip empty patches. Restore untracked and selected ignored files after checking for destination collisions. Compare branch mapping, HEAD, porcelain status, staged and unstaged binary diffs, and the copied files' contents, modes and symlinks against the migration record. Verify the recovery copy retains the original Git and worktree paths needed to restore or repair it with `git worktree repair`.
