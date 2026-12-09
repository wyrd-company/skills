# web-platform

The skill an agent uses whenever it writes HTML, CSS or client-side JavaScript. Models tend to write the web as it was years ago, with libraries and workarounds where the browser now has a native feature. This skill has the agent look each feature up first in the [Modern Web Guidance](https://developer.chrome.com/docs/modern-web-guidance) CLI, which returns current, reviewed guides with browser support and fallbacks, then carry the feature into the project's framework intact.

The CLI is run through one script, which pins its version and turns its telemetry off: by default the CLI sends each search query to Google, and a query can name the project or its feature. The browser support rule itself is in the [interface standard](../standards/references/interface.md#platforms); [web-craft](../web-craft/SKILL.md) points here for the platform features its motion uses.

| File | What it is for |
|---|---|
| [SKILL.md](SKILL.md) | Searching and retrieving guides, adapting them to a framework, and browser support |
| [references/modernizing.md](references/modernizing.md) | Scanning a codebase for legacy patterns, verifying findings and replacing them |
| [scripts/guidance.sh](scripts/guidance.sh) | Runs the CLI at the pinned version with telemetry off |

## Updating the pin

The version lives only in [scripts/guidance.sh](scripts/guidance.sh). Nothing proposes updates to it yet; [wyrd-company/skills#192](https://github.com/wyrd-company/skills/issues/192) tracks adding that. Upstream releases weekly. To move it, pick a release at least three days old, as the [dependency security standard](../standards/references/dependency-security.md) requires, read its release notes, and run a `search` and a `retrieve` through the script.

## Sources

The skill is written in our own words. These works shaped it; nothing is copied from them. Each link is to the commit we read.

| Source | License | What we drew on |
|---|---|---|
| [GoogleChrome/modern-web-guidance](https://github.com/GoogleChrome/modern-web-guidance/tree/583b65a74d801452949eee62242c1e432b804b1e/skills/modern-web-guidance): `modern-web-guidance` | Apache-2.0 | Searching first for a single capability in a short, framework-free query, naming the primitive a request implies, one rephrase before treating a topic as uncovered, retrieving the discipline guide with the use-case guide, reading large results from their file in full, checking the result against the guide, carrying new attributes, refs, per-instance ids, unscoped CSS and client-only polyfills into a framework, Baseline Widely available as the default support line with a recorded policy as the exception, and the scan, verify, report, modernize and rescan flow. |

Formats and tools the skill uses, rather than drew on:

| Source | License | Use |
|---|---|---|
| [modern-web-guidance](https://www.npmjs.com/package/modern-web-guidance) on npm, built from [GoogleChrome/modern-web-guidance-src](https://github.com/GoogleChrome/modern-web-guidance-src) | Apache-2.0 | The CLI and its guide corpus: `search`, `retrieve`, `list` and `legacy-scan`, run at the version pinned in the script. |
| [Baseline](https://web.dev/baseline) | CC-BY-4.0 | The browser support status each guide reports. |
