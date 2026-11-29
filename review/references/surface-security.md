## Security fix

The fix is made in the temporary private fork of a draft [GitHub security advisory](https://docs.github.com/en/code-security/security-advisories/working-with-repository-security-advisories/collaborating-in-a-temporary-private-fork-to-resolve-a-repository-security-vulnerability), which keeps it private until the advisory is published. Everything about the fix stays private until then, its evidence included: no public issue, pull request, commit or upload, so not the public assets bucket. Integrations cannot reach that fork, so our GitHub App cannot post a review there, and status checks do not run. The agent review happens in `gitpr` instead:

1. The executor works on a branch of the local clone, never pushed to `origin`, and opens a `gitpr` review against the base the fix will merge into. Reviews follow the [`gitpr`](surface-gitpr.md#gitpr) procedure. `gitpr merge` is not used: the fix merges from the advisory. When the draft advisory and its fork do not exist yet, ask the operator for them.
2. Once the review is accepted, the executor pushes the accepted head to the temporary private fork, with the operator's key, and opens the pull request there as the operator with `gh --as-user pr create`. `--as-user` bypasses the App token and uses `gh`'s own login: check with `gh --as-user auth status` that it is the thread's operator, and when it is not, ask the operator to run `gh auth login` in their own terminal, where the shim passes straight through. Run the checks yourself at that head and put their output in the pull request's description, because none run in the fork.
3. The operator merges from the advisory and publishes it. Publishing deletes the temporary private fork.
4. After publication, and not before, the executor pushes the `gitpr` record to `origin` as the evidence of the review:

   ```bash
   git push origin "refs/gitpr/pr/$ID/*:refs/gitpr/pr/$ID/*"
   ```

   Put the instructions for retrieving it where the fix is described after publication, such as the advisory:

   ```bash
   git fetch origin "refs/gitpr/pr/$ID/*:refs/gitpr/pr/$ID/*"
   git show "refs/gitpr/pr/$ID/meta:pr.yaml"
   ```

   `gitpr show $ID` reads it too.

### Standard paths in the review record

The record holds the worktree path and the repository root. The operator allows them in this record, as an exception to the [merge gates](merge.md#merge): they are the workspace's standard paths and identify no one.
