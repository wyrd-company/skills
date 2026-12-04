# dependency-updates

The skill the agents that handle a Renovate pull request follow. A workflow starts a reviewer thread for each Renovate pull request once its CI has finished. The reviewer has a read-only reader assess the release notes and the diff, reviews the update, and merges it through the merge workflow when it is clean. A flagged update goes to a fixer, which makes it mergeable and has each change reviewed, for at most three rounds with findings before an operator decides. The [dependencies standard](../standards/references/dependencies.md) holds the rule this carries out: no update merges on green CI alone.

The workflows that start the reviewer, message it about new heads and merge are in the `workflows` repository.

| File | What it is for |
|---|---|
| [SKILL.md](SKILL.md) | The roles, the untrusted material, reviewing, merging, new heads, handing off, escalating and finishing |
| [references/fixing.md](references/fixing.md) | The fixer: making a flagged update mergeable, and its review rounds |
| [scripts/assess.sh](scripts/assess.sh) | Runs the read-only reader on the gathered material |
| [assets/reader.md](assets/reader.md) | The reader's instructions |
| [assets/flags.schema.json](assets/flags.schema.json) | The shape of the reader's assessment |

## Sources

The skill is written in our own words. It draws on no other skill.

Formats and tools the skill uses, rather than drew on:

| Source | License | Use |
|---|---|---|
| [Renovate](https://docs.renovatebot.com/) | AGPL-3.0 | Opens the update pull requests, and rebases them when their base moves (`rebaseWhen: "behind-base-branch"`). |
| [Claude Code](https://docs.claude.com/en/docs/claude-code) command line | Proprietary | The reader: `claude -p` in restricted mode with only the Read, Grep and Glob tools, returning JSON that matches a schema. |
| [`gh-pr-review`](https://github.com/agynio/gh-pr-review) | MIT | Posts the reviews, through review's GitHub surface. |
