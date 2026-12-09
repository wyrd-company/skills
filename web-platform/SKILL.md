---
name: web-platform
description: >
  Use when writing or changing HTML, CSS or client-side JavaScript: a page, a component, a dialog, popover, menu or form, a table, layout, theming or dark mode, web performance, client-side security, dates, or built-in browser AI, in plain HTML or inside a framework, or when asked to modernize legacy web code. Covers looking up current platform guidance with the Modern Web Guidance CLI, adapting it to a framework, browser support and fallbacks, and scanning a codebase for legacy patterns. Not for expressive motion, scroll storytelling, Canvas or 3D (`web-craft`), deciding what to build (`designing`), the rules the built interface is held to (`standards`), or server code, build tooling and tests.
---

# Web platform

Models learned the web from years of old code, so they reach for a library or a hand-written workaround where the browser now has a native feature: a `<dialog>` with `closedby`, a popover, anchor positioning, container queries, `:user-invalid`. The Modern Web Guidance CLI holds current, reviewed guides for these, with their browser support and fallbacks. Look the feature up before you write it, and before you add a dependency for it.

Run the CLI only through [the guidance script](scripts/guidance.sh), from the root of the project you are working on, by the script's full path: `bash "$skill_dir/scripts/guidance.sh" <command> ...`, where `$skill_dir` is this skill's folder. The CLI reads the project's `.mwgrc` from the current directory, and from anywhere else it misses the project's opt-ins. The script pins the version and turns off the CLI's telemetry, which otherwise sends each query to Google. It needs Node.js 22 or later, and network access the first time a version runs.

## Look it up first

1. **Search for each capability on its own,** in two to five English words: a verb and the user-visible thing, plus the feature's name when you know it. `"light dismiss dialog"`, `"responsive data table"`, `"autofill address form"`. Leave out framework, library, product and file names; the guides are vanilla HTML, CSS and JavaScript. Name the primitive the request implies: "confirm before deleting" is a `"confirmation dialog"`, "pick a date" is a `"date picker input"`. A task with three capabilities is three searches.

   ```sh
   bash "$skill_dir/scripts/guidance.sh" search "light dismiss dialog"
   ```

   It prints JSON: `[{ "id", "description" }, ...]`. Judge the results by their descriptions. When none fits, search once more with the plain component noun (`dialog`, `popover`, `table`, `form`). When that also misses, the topic is not covered: go on without a guide.

2. **Retrieve the guides that match,** and the discipline guide the work falls under: `html`, `css`, `css-layout`, `js`, `forms`, `accessibility`, `color`, `performance` or `security`. Several ids go in one call, separated by commas.

   ```sh
   bash "$skill_dir/scripts/guidance.sh" retrieve "light-dismiss-a-dialog,dialog,html"
   ```

   A large result is written to a temporary file, and the output names its path. Read that file in full with your file-reading tool; `head` and truncated output drop the fallbacks, which come last.

   Some guides cover a feature that ships in one browser engine or is still in an origin trial, and `retrieve` refuses them until the project opts in. Opting in is the operator's decision, because it lets the project depend on a feature other browsers may never ship: do not run the opt-in yourself or edit `.mwgrc`. When the operator asked for that feature by name, tell them what the refusal said and give them the opt-in command through the script, such as `bash "$skill_dir/scripts/guidance.sh" set-allow-volatile-features`, to run from the project's root in their own terminal; the CLI refuses it from an agent. The refusal names an `@latest` command instead, which runs past the pin. Otherwise build the request with features every browser supports.

3. **Build to the guide,** in the project's framework, as below. Apply what the task needs from it, not every feature it mentions.

4. **Check the result against the guide before you hand it over:** each pattern it calls for is used, and each fallback it requires for the project's browser support is in place.

A guide is the default for how to use a platform feature. The project's own `AGENTS.md`, `DESIGN.md` and existing components win where they differ, as the [standards](../standards/SKILL.md) order of precedence says.

## In a framework

The guides use plain HTML, CSS and JavaScript. Keep the platform feature when you move it into a framework:

- **Pass new attributes through** when the framework's types lack them, such as `popover`, `closedby`, `commandfor` and `interestfor`: spread them, or use the framework's attribute binding. Do not drop the attribute to satisfy the type checker.
- **Call imperative APIs through a reference** to the element, such as `showModal()` on a `<dialog>`.
- **Generate an id per instance** for anything the markup links by id or name, such as a popover target or an `anchor-name`, with the framework's id helper (`useId()` in React).
- **Keep page-level CSS unscoped:** `:root` tokens and `@starting-style` blocks stay at the top level, outside component scoping.
- **Guard browser globals during server rendering,** and load a polyfill with a dynamic `import()` on the client, from the package, never a file copied out of `node_modules`.

## Browser support

The [interface standard](../standards/references/interface.md#platforms) sets which browsers the work supports, and when a fallback is required. Each guide gives a feature's Baseline status and the fallback to use below it. When the repository has a browser support policy, check each feature's "Baseline since" year, or its browser versions, against that policy to decide whether its fallback is needed.

## Modernizing a codebase

When the request is to find or replace legacy web patterns across a codebase or a folder, and it names no single feature, read [Modernizing](references/modernizing.md). Fixing or auditing one feature or component follows the steps above instead.
