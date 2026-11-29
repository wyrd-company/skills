# Dispatching parallel siblings

Read this when dispatching children that share a base or an integration seam.

## Siblings in parallel

When siblings run in parallel off one base, they cannot see each other's work, and collide on the same shared surfaces: command wiring, exported names, shared scripts and CI, plugin directories, schemas and fixtures, test tooling and its configuration. Name the surfaces in play in each sibling's prompt.

- When siblings must ship the same file, have an escalation rule one reference commit, and have the others take it with `git cherry-pick`. Two independently written copies conflict; a cherry-picked one drops out at the rebase.
- When one task produces something and a parallel task consumes it, name the task that owns the end-to-end test. Each side's tests pass without the other, so it can merge half-wired.
- For siblings with an integration seam, have each executor release once its own checks pass on its current base. Name the seam in both briefs and assign the wiring to the sibling that lands second. When that sibling reaches the review queue, send it the current base and the merged changes it needs to wire.
