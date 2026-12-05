# Move workflow ownership

## Prepare route changes

Search both workspaces' `/workflows/local`, `/etc/trowel/conf.d`, `/etc/caddy/conf.d`, `/etc/vector/conf.d`, and local setup scripts for the old path and canonical repository name. Check the dependency update, checkout update, release watch and upstream watch settings. Distinguish a route that assigns work to a checkout from an unrelated service or a historical reference. Record each changed route, its owning configuration and how to restore it.

- **Dependency updates.** Follow the installed `/workflows/main/skills/dependency-updates/references/setup.md`. Prepare pull requests for `dependency-updates.yml` on the participating `workspace/<name>` branches. The mapping value names the destination repository's T3 project. Preserve review history that refers to source-local thread IDs with the migration record and identify active reviews or waits to reconcile at cutover.
- **Checkout updates.** Use `/workflows/main/bin/workspace-checkouts list` to inspect the effective registry, including globs in `/workflows/local/checkouts.yml`. Prepare changes to explicit paths and check that shared globs still match the intended checkouts. Keep migrated dirty work in its own worktree if the destination's main checkout is registered for auto-updates, since the checkout updater reports dirty or diverged checkouts as failures.
- **Other routes.** Prepare the changes in the owning workspace configuration and identify the command or service that applies each one.

## Apply and verify the cutover

Start this step after destination verification, recovery preparation and cutover authorization in [the main procedure](../SKILL.md#verify-switch-and-retire). Apply prepared changes in source-removal-first order for routes that require one owner. If a checkout glob is removed by retiring the checkout path itself, regenerate its subscription after moving that path into recovery and confirm the effective registry.

- **Dependency updates.** Reconcile active reviews or waits. Merge and apply the workspace branch changes in order. Verify the source handler ignores the repository and the destination reads the new mapping. Use `/workflows/main/bin/dependency-updates trowel` to apply its relay. Follow the setup reference for catch-up or let the daily run pick up work. Choose a test that avoids queuing unrelated reviews.
- **Checkout updates and other routes.** Apply the prepared changes through their owning services. Regenerate or verify subscriptions using the documented commands. Confirm the running applications read the changed configuration and the old subscriptions or watches are gone. Record the result for each route.
