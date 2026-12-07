# Workspace services and Cloudflare

## Existing deployment

Use the deployment runbook and `workspace-template/docs/devcontainers.md`, **Provisioning** and **Wyrwood**, to check the host's Menagerie template, network and ingress, and the pilot's backup registration and credential. If the target organization owns a private backup or template repository, check the host service's credential for that resource independently of the workspace Apps. On a multi-organization Menagerie host, associate the intended credential on each template and backup registration.

Before creating the pilot, provision the host's checkout of `<org>/memory` at `/workspaces/.shared/mnemonic-vaults/<org>` using the lowercase target owner for the folder. Confirm it tracks the new organization's private `main` and is accessible to the container user. Check the other bind-mount and network prerequisites in the selected template's **Host prerequisites**.

Ask the host or service administrator to set the pilot's Menagerie policy selection and check that it applied to the Wyrwood binding. Include the needed organization App signing grants, human SSH operator policies and emails, Deck client key, Xolotl key, and only the service credentials the pilot uses. For a manually hosted workspace, follow the template's manual socket and binding steps before lifecycle commands run. Confirm the effective source of secrets and Git credentials without printing their values.

## New deployment

Inventory who will operate the container host, ingress and certificate or identity provider, OpenBao and Wyrwood, Xolotl, NATS and Trowel, Deck, and backup storage. Reuse approved services if they can meet the organization's access and isolation requirements. Where a new instance is needed, use that service's install runbook and establish its administrator, deployment source and backup or recovery owner before connecting the pilot. Treat unprovisioned services as named dependencies and continue with the independent GitHub and Discord setup.

## Cloudflare when in scope

- For an existing webhook ingress, confirm its hostname and TLS from the deployment and use the organization's registered route. Changing a GitHub owner alone may only require adding a receiver route.
- For a new hostname or ingress, confirm the Cloudflare account, zone, hostname, allowed audience and origin service. Use the existing Tunnel, DNS and Access configuration path with an authorized administrator. GitHub requires an endpoint it can call. Retain signature verification at Trowel and exercise an actual delivery.
- For a Worker or Pages deployment, read the project's deploy configuration and run `wrangler whoami` to confirm the account. Follow the project's documented deploy command and target environment. When CI deploys, use the project's scoped deploy credential and the repository's secret configuration. Check the deployed route and actual request handling. See [Wrangler account commands](https://developers.cloudflare.com/workers/wrangler/commands/general/#whoami).
