# Homelab, workspace services and Cloudflare

## Join an existing homelab

The homelab repository owns host inventory, service roles and their Apply workflow. Use the infrastructure repository named by the operator. For a deployment managed from a `homelab` Ansible checkout, read its README, `docs/external.md`, `inventory/hosts.yml` and the relevant `host_vars`. Submit tracked configuration through that repository's normal PR and preview/apply workflow. Follow its external runbook for changes made in service interfaces or the secret store.

1. Pick the Menagerie host and verify the workspace network and ingress. For a new workspace domain, match the template's Caddy routes with the host's DNS, TLS and login policy for that domain. Test a permitted login and confirm the access policy covers the intended audience.
2. Reconcile the organization's GitHub Apps, Deck bot and workspace grants, and webhook route in their owning systems. In the homelab inventory, look for Menagerie's `menagerie_github_apps`, Deck's `deck_bots` and `deck_keys`, and Trowel's `trowel_github_orgs`. Use [GitHub Apps and webhooks](github.md) and [Discord and Deck](discord.md) for provisioning. Verify service reads and the workspace binding after applying both the repository changes and the external configuration.
3. If the selected host is new to that deployment, follow the infrastructure repository's host enrollment procedure before adding the workspace. Confirm its inventory entry, SSH access, container network, Wyrwood host agent and workspace ingress are working.

The existing-deployment path changes the selected homelab configuration and uses the four upstream-tracking workspace forks for workspace changes. A separate deployment needs its own inventory and service ownership.

## Prepare the workspace host

Use the deployment runbook and `workspace-template/docs/devcontainers.md`, **Provisioning** and **Wyrwood**, to check the host's Menagerie template, network and ingress, and the pilot's backup registration and credential. If the target organization owns a private backup or template repository, check the host service's credential for that resource independently of the workspace Apps. On a multi-organization Menagerie host, associate the intended credential on each template and backup registration.

Before creating the pilot, provision the host's checkout of `<org>/memory` at `/workspaces/.shared/mnemonic-vaults/<org>` using the lowercase target owner for the folder. Confirm it tracks the new organization's private `main` and is accessible to the container user. Check the other bind-mount and network prerequisites in the selected template's **Host prerequisites**.

Ask the host or service administrator to set the pilot's Menagerie policy selection and check that it applied to the Wyrwood binding. Include the needed organization App signing grants, human SSH operator policies and emails, Deck client key, Xolotl key, and only the service credentials the pilot uses. For a manually hosted workspace, follow the template's manual socket and binding steps before lifecycle commands run. Confirm the effective source of secrets and Git credentials without printing their values.

## Bring up a separate homelab

1. Start with an organization-owned infrastructure repository and inventory. Use the existing homelab roles and runbooks as references when authorized to reuse them. Select host access, network, DNS, certificates, identity provider, ingress and backup storage for the new deployment. Confirm which resources it owns and which shared services it may consume.
2. Bring up the base host and container runtime, OpenBao and Wyrwood, and the approved ingress and identity services. Then provision or connect Menagerie, Xolotl, NATS and Trowel, and Deck. Use each deployment's install runbook and record its administrator, config source, and backup or recovery owner. Before starting the pilot, verify host prerequisites, secret delivery, service connectivity and backup destination from the intended deployment.
3. Where a dependency is missing, record its owner and the access or setup required. Continue with independent GitHub and Discord steps while the infrastructure work proceeds.

## Cloudflare when in scope

- For an existing webhook ingress, confirm its hostname and TLS from the deployment and use the organization's registered route. Changing a GitHub owner alone may only require adding a receiver route.
- For a new hostname or ingress, confirm the Cloudflare account, zone, hostname, allowed audience and origin service. Use the existing Tunnel, DNS and Access configuration path with an authorized administrator. GitHub requires an endpoint it can call. Retain signature verification at Trowel and exercise an actual delivery.
- For a Worker or Pages deployment, read the project's deploy configuration and run `wrangler whoami` to confirm the account. Follow the project's documented deploy command and target environment. When CI deploys, use the project's scoped deploy credential and the repository's secret configuration. Check the deployed route and actual request handling. See [Wrangler account commands](https://developers.cloudflare.com/workers/wrangler/commands/general/#whoami).
