# mac-and-windows

The skill an agent uses to run a check on a clean Mac or Windows machine. It covers when a CI runner is enough and when it hides a problem, Macs through [Revyl](https://revyl.com), Windows through `windows-run` on [Modal](https://modal.com), cost, keeping secrets off the machines, and cleanup. It is the counterpart of [boat](../boat/SKILL.md), which covers Linux. `executing` and `review` point to it from proving work.

The workspace installs both commands through `workspace-dotfiles`; see its [Revyl](https://github.com/wyrd-company/workspace-dotfiles/blob/main/docs/revyl.md) and [windows-run](https://github.com/wyrd-company/workspace-dotfiles/blob/main/docs/windows-run.md) documents.

| File | What it is for |
|---|---|
| [SKILL.md](SKILL.md) | Choosing the machine, cost and secrets, running on Windows and on a Mac, evidence and cleanup |

## Sources

The skill is written in our own words. It draws on no other skill. The commands and the state of both machines were checked on 2026-12-23 by installing and running released command-line tools on them.

Formats and tools the skill uses, rather than drew on:

| Source | License | Use |
|---|---|---|
| [Revyl computers](https://docs.revyl.com/computers) and the [Revyl CLI](https://github.com/RevylAI/revyl-cli), version 0.3.97 | Proprietary service, MIT CLI | The Mac commands, their limits and what the image holds. |
| [Modal Windows Sandboxes](https://modal.com/docs/guide/sandbox-windows), read 2026-12-23 | Proprietary | What the Windows machine is and how it is billed. |
| [GitHub-hosted runners](https://docs.github.com/en/actions/reference/runners/github-hosted-runners), read 2026-12-23 | Documentation | That standard runners are free for public repositories. |
