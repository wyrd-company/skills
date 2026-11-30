# upstream

The skill an agent uses to raise an issue, comment or pull request on a project outside Wyrd Company, and to follow it afterwards. It checks that the problem belongs upstream, drafts in the voice every outside post uses, gets the operator's approval of the exact text, and posts as the operator through their own `gh` login. It then adds a watch, so replies, reviews, labels and state changes come back as work in a thread.

Pull requests for upstream go through our fork first, as `standards`' repository standard says. The watcher is documented by its own skill in `wyrd-company/workflows`, `skills/upstream-watch`.

| File | What it is for |
|---|---|
| [SKILL.md](SKILL.md) | Checking, drafting, approval, posting, watching and handling changes |
| [references/voice.md](references/voice.md) | The voice of every outside post, and the check before approval |

## Sources

The skill is written in our own words. These works shaped it; nothing is copied from them.

| Source | License | What we drew on |
|---|---|---|
| The operator's personal writing-voice skill (private, not linked) | Used with the operator's permission | Voice: a practical position with visible reasoning and a useful question or next step; separating observation from inference; questions that do work; conditions; concrete next steps and ownership; length, formatting and tone. Its examples are not used. |
| The memory-backlog epic's voice revision of nine upstream drafts (internal notes, 2026-11-29) | Ours | Voice: the practical consequence as the most common gap, "we" for agents' work and "I" for the operator's commitments, reasoned outcomes stated as observed, recaps on an existing thread, and template wording. |
| `wyrd-company/skills`: `standards/references/dependencies.md`, "Asking upstream for a change" | Ours | Before drafting: the four checks, moved here from the dependency standard. |

Formats and tools the skill uses, rather than drew on:

| Source | License | Use |
|---|---|---|
| [GitHub CLI](https://cli.github.com/) and the workspace's `gh` shim (`wyrd-company/workspace-dotfiles`) | MIT | Posting as the operator with `gh --as-user`. |
| `wyrd-company/workflows`: `bin/upstream-watch`, `skills/upstream-watch` | Ours | Adding and removing watches, and the thread each change opens. |
