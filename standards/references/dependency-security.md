# Dependency security

Read this when configuring or reviewing release cooldowns, install scripts, vulnerability checks or license audits for dependencies.

## Supply-chain security

- **Enforce a 3-day release cooldown.** Require newly published package versions to soak for 3 days before Renovate proposes them or a package manager installs them (for example `minimumReleaseAge: "3 days"` in Renovate and `minimumReleaseAge: 4320` minutes in pnpm), so fresh account-takeover and typosquatting releases are caught upstream before landing. Bypass the cooldown only for an urgent security fix, naming the advisory in the pull request.
- **Disable install lifecycle scripts by default.** In JavaScript and TypeScript repositories, block arbitrary `postinstall` execution (`ignore-scripts=true` or pnpm's `onlyBuiltDependencies` allowlist) and allow only packages that compile native code.
- **Audit vulnerabilities and licenses in CI.** Run offline license and policy checks (such as `cargo deny` license rules) in `task check`, and run live vulnerability audits (`cargo audit`, `pnpm audit`, `pip-audit`, or `osv-scanner`) in CI when a manifest or lockfile changes and on a scheduled workflow so a newly published advisory does not block unrelated pull requests. When an advisory is unreachable in the repository, record a scoped, time-boxed ignore with the reason and review date rather than suppressing the check globally.
- **Record third-party licenses for included code or assets.** Any vendored or bundled third-party code or asset carries its license file in `LICENSES/` ([repository](repository.md#license)).

## Enforcement

| Rule | Enforced by |
|---|---|
| 1-day npm cooldown | Organisation Renovate preset ([`renovate.json`](../assets/repository/renovate.json)) |
| 3-day cross-ecosystem cooldown | Repository Renovate and package-manager configuration and pull request review (tracked for the organisation preset in [wyrd-company/.github#27](https://github.com/wyrd-company/.github/issues/27)) |
| Blocked install lifecycle scripts | Repository package-manager configuration (`.npmrc` or `pnpm-workspace.yaml`) |
| Licenses and dependency policy | `task check` / CI (`cargo deny` and ecosystem policy checks) |
| Known vulnerabilities | CI on manifest or lockfile changes and on a scheduled workflow (`cargo audit`, `pnpm audit`, `pip-audit`, `osv-scanner`) |
