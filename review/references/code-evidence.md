## Judging the evidence

The handoff's evidence is a claim too. Check it the way you check the code:

- **A test proves what it asserts, nothing more.** A test that greps a template proves the string is there, not that the generated code runs or that the branch is reached. Check that the fixture reaches the disputed boundary and would distinguish a wrong result.
- **A guard is proved when breaking it fails a named test.** Break independent guards separately and confirm which assertion catches each. For a surviving mutation, check whether the fixture reaches the guard and whether another guard masks its effect. Build failures and harness timeouts leave a guard unproved. Read the mutation report when there is one. At `normal` and above, reproduce one guard proof.
- **A claim in prose needs an assertion.** For each sentence the change adds saying the system will or cannot do something, find the test that holds it. If removing the guard leaves the suite green, the guarantee lives only in the prose. At the first high review, check each test-backed requirement, including successful results.
- **A property across an event needs the event.** Survival across a restart, recovery after a crash and expiry over time are proved only by a test that performs the event, with something that held state from before it. Observe the affected resource while the conditions that triggered the event still hold.
- **A skipped check is not a pass,** and a green run at an older head proves nothing about this one. Repeat timing-sensitive checks without the cache and report passes and failures.

Re-run the cheapest check that proves the main Definition of Done line yourself, at `normal` and above. Use the repository's own commands. When the proof needs a clean machine, such as an install, re-run it in a [boat](../../boat/SKILL.md) sandbox. Run state-changing probes in a disposable copy at the reviewed head.
