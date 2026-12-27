# asking

The skill an agent uses when it needs a person to decide something that a question in the thread handles badly: many items at once, things that have to be seen or tried, or an answer that is itself an order, a split or a set of values. The agent builds a throwaway HTML page, the person decides on it, and the page turns the decisions into text that they paste back into the thread.

It teaches the pattern and not a template. The agent designs the answer first, researches each item, and then picks an interaction that fits the decision: a deck, a triage table, side-by-side alternatives, a configurator, a ranking, an allocator, a board or map, a branching questionnaire, marking up the thing itself, or something new.

[reporting](../reporting/README.md) covers pages for a reader who has to understand something; this skill takes over when the person has to answer on the page. Whether a decision needs a person at all is in [executing](../executing/README.md).

| File | What it is for |
|---|---|
| [SKILL.md](SKILL.md) | When a page earns its place, the answer, the items, choosing the interaction, building, checking, and acting on what comes back |
| [references/interactions.md](references/interactions.md) | The shapes a page can take: when each fits and how it goes wrong, combining and inventing them, and smaller controls |
| [references/t3-code.md](references/t3-code.md) | What T3 Code's inline frame blocks, copying from it, height, keys, and driving a page in the preview |

## Keeping the T3 Code facts current

What the frame blocks was tested on T3 Code 0.1.18 on 2026-12-27, with Chrome 158: the frame's attributes were read from the installed client (`sandbox="allow-scripts allow-forms"`, `allow="fullscreen"`), and storage, both ways of copying, dialogs and form submission were tried with real clicks in a frame with the same attributes. The limits on the preview's console messages, and the contrast of the theme's colours against the background, were measured in `html_preview`. That downloads are blocked and that sticky elements do not stick follow from the frame's attributes and its height, and were not tried. Test again when a T3 Code release changes how it shows HTML.

## Sources

The skill is written in our own words. These works shaped it; nothing is copied from them. Each link is to the commit we read.

| Source | License | What we drew on |
|---|---|---|
| [anthropics/claude-plugins-official](https://github.com/anthropics/claude-plugins-official/tree/c9308d8f85c0dd11919e9c9620743e5246980241/plugins/playground): `playground` | Apache-2.0 | Controls beside a live preview, presets as starting points, one state object behind the page and the text, text that is understood without the page, folding secondary controls away, and approving, rejecting or commenting on a document, a diff or a diagram in place. |
| [ThariqS/html-effectiveness](https://github.com/ThariqS/html-effectiveness/tree/1787245d94aa680edf18b52027e3f859032776ba): the custom editors | Apache-2.0 | A throwaway page for one decision that always ends in an export, a triage board that starts from the agent's own placement, and conflicts between settings shown where they happen. |
| [twidtwid/render-as-html](https://github.com/twidtwid/render-as-html/tree/f29208dd20c4c0f3055c9b3152ed1688a6603da7): `render-as-html` | MIT | Stable identifiers through every edit, notes on undecided items kept in the text, and the text shown and selected when copying is refused. |
| Operator threads that used inline forms, such as a page that sorted 16 repositories into six actions | Ours | The pattern itself, presets marked as such, text grouped by action, and showing what each item is: one repository was sorted under the wrong idea of what it held. |

Formats and tools the skill uses, rather than drew on:

| Source | License | Use |
|---|---|---|
| [T3 Code](https://github.com/pingdotgg/t3code): `html_preview` and `html_render`, version 0.1.18 | MIT | Checking a page and showing it inline in a thread. |
