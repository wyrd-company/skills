# Modernizing a codebase

Read this when asked to find or replace legacy web patterns across a codebase or a folder, with no single feature named.

The CLI's `legacy-scan` matches deterministic rules for about a fifth of the guides. A clean scan says those rules found nothing; it does not say the code is modern.

1. **Scan** the path, from the project's root:

   ```sh
   bash "$skill_dir/scripts/guidance.sh" legacy-scan <path> --json
   ```

2. **Verify each finding** against its `keepWhen` and `dropWhen` rules, and drop the false positives: a deliberate fallback, vendored or third-party code, a helper whose other half is in another file, code that only looks like the pattern.
3. **Report** the verified findings, and the plan when you will change code, with the scan's coverage limit stated. When the request was only to audit, stop here.
4. **Modernize.** For each finding, retrieve its guide with `retrieve`, as in [the steps](../SKILL.md#look-it-up-first), and apply the replacement. Keep an existing library as the fallback where the guide calls for one.
5. **Rescan the changed files.** Each finding you fixed is gone. A finding you dropped, or a fallback you kept, still matches: leave it, and list it in the handoff with its reason. Do not change safe code to bring the count to zero.
