## Designs and specifications

A design is reviewed before anything is built on it, when a miss costs least to fix. It is held to the [documentation standard](../../standards/references/documentation.md) as well as to what follows.

- **Its questions are answered.** Check it against its template or the issue: every question it must settle is settled. Before accepting, require the executor to put clarifications that change the contract in the design.
- **Check the specification layout** against [designing](../../designing/references/documents.md#specification-definitions), then run the definition's native validator from its module root and confirm that the invalid fixtures produce their asserted errors.
- **Its assumptions are justified.** A claim about behaviour, performance or a constraint that the design rests on has evidence, or is marked as an assumption to test. Trace a claim about an external system or changed interface through the producers and consumers the design relies on.
- **Its failure modes are named:** what happens on error, under load, at the limits, and with an attacker.
- **It can be built.** An implementer can start without making a design decision of their own: a storage choice, an interface, an error strategy. Each one left open is a finding.
- **Its trade-offs are real.** Where it accepts a compromise as unavoidable, ask whether it is. A finding here proposes the alternative and says what the alternative costs.
- **An interface design names its states and its visual language.** Every state of every view is designed, and a `DESIGN.md` passes `npx @google/design.md lint` with no errors and no contrast warnings ([interface](../../designing/references/interface.md)).
