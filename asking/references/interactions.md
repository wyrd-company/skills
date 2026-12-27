# Interactions

Read this when choosing what an answer page looks like and how the person works through it. Each shape says when it fits and what goes wrong with it. None is a template: take the idea, and fit it to the items in front of you.

## What decides the shape

- **How many items, and how alike they are.** Up to about seven fit on one view. Beyond that, the person needs a way to work through them, or a way to answer several at once.
- **What they compare.** When an item is judged on its own, give it the whole view. When items are judged against each other, keep them all in sight.
- **How much context each needs.** A line fits in a row. A paragraph, an image or a diff needs a card or a drawer.
- **How long each takes.** Many quick answers call for speed: single keys and bulk actions. A few slow ones call for room to think and write.
- **Where they are.** A phone has one narrow column, no hover and no keyboard. Wide tables, two-pane layouts and dragging need another form there.

## Deck

One item or question on each slide, with its context, and a last slide that reviews every answer and gives the text.

- **Fits** items that each deserve attention, from about 5 to 30, and phones, because the page stays short.
- **Make it quick.** Choosing an answer moves to the next slide unless the person opens a note. Number keys choose, and arrow keys move.
- **Show the whole.** A strip with a mark for each item shows which are answered and jumps to any of them.
- **Goes wrong** when an answer depends on comparing items: the person cannot see the others. Add an overview, or use a table.

Put the controls where they do not move between slides, above content whose length varies or below a box of fixed height, so the pointer stays on them.

## Triage table

One row for each item, a line or two high: its name, the fact that decides it, and the choices on the same line. The person scans down and decides by exception.

- **Fits** many similar items with short facts, where most fall into an obvious class.
- **Bulk actions** do the work: set every item shown, set every item in a group, filter by what is undecided or by a fact.
- **Details open in place:** the reason, the longer context and the note are in a row that expands. When every row needs them open, the items are not alike enough for a table. Use a deck.
- **Past about 20 rows,** show one group at a time, with the count left in each group, and order the groups so the most important comes first.
- **Goes wrong** on a phone. There, turn each row into a compact card with the choices in a wrapping row, and keep the bulk actions.

## Side-by-side alternatives

The candidates rendered next to each other: layouts, wording, diagrams, code, before and after.

- **Fits** anything the person will know when they see it. Render the real thing, with real content, at the size it will be used.
- **Pick parts.** Let them take the header of A and the list of B when the parts can be combined, and show the combination.
- **Let them say why,** with quick marks on each candidate for what to keep and what to drop. The reasons shape the next round more than the pick does.
- **Goes wrong** when the candidates differ in small ways that the eye misses. Mark the differences, or let one control flip between two in the same place.

Label the candidates `A`, `B`, `C` and keep the labels between rounds. Alternatives for a product's interface follow [prototypes](../../designing/references/prototypes.md).

## Live configurator

Controls beside a preview that changes as they move: a layout's spacing, a schedule, a query, a retention policy, a prompt.

- **Fits** values the person can judge by their effect and not by the number.
- **Show the consequence** in the terms they care about: "keeps 90 days, about 40 GB", not only `90`.
- **Start from presets** that are each a sensible whole, and let them adjust from there.
- **Goes wrong** with too many controls at once. Lead with the few that matter, and fold the rest away.

A configurator always shows some value, so here the whole configuration is the answer. Hand back every value, the preset they started from, and which values they changed.

Keep the preview in sight while the controls move. Put them side by side where there is width, and show one group of controls at a time so neither side outgrows the other. On a phone, put the preview above a single open group.

## Ranking

An ordered list, or tiers such as must, should, could and won't.

- **Fits** priorities. Use tiers when only the level matters, and a strict order when the work happens one at a time.
- **Start from your own order,** with a reason for each place, so the person corrects it instead of building it.
- **Draw the cut line** when capacity is limited: "the first four fit in this week", moving as the order changes.
- **For a long list,** ask which of two matters more, a pair at a time, and derive the order. Show it at the end for correction.
- **Goes wrong** when dragging is the only way to move something. Give each item up and down buttons, and "to top".

## Allocator

A fixed total divided between things: budget, time, weights that sum to 100%.

- **Fits** trade-offs where giving to one takes from another.
- **Show the balance:** a stacked bar, and what is left to give or overspent.
- **Say how the total is kept.** Either the others shrink as one grows, or the person sees the overspend and settles it. Allow a value to be locked.
- **Goes wrong** when precision is false. If "a lot, some, none" is what they know, use tiers.

## Board and map

Items as cards that move between columns, or positions on a plane with two scales.

- **Fits** grouping where the balance shows something, such as too much in "Now", and placement on two scales at once, such as impact against effort.
- **Start with your placement,** and show which cards the person moved.
- **Hand back** the group or the quadrant, with positions rounded to what they mean: "high impact, low effort", not `x: 0.83`.
- **Goes wrong** by touch and by keyboard. Selecting a card and then choosing its place works everywhere. On a phone, show one column at a time.

## Branching questionnaire

A question appears only when an earlier answer makes it relevant.

- **Fits** setup and scoping, where most questions do not apply to most answers.
- **Show the path:** what is answered, and roughly how much is left. Changing an early answer keeps the later ones that still apply.
- **Hand back only the path taken,** and say which questions did not apply, so that silence is not read as a blank.
- **Goes wrong** when a branch depends on something only you can find out. End the page there and ask the rest afterwards.

## Markup

The thing itself, with places to respond on it: approve, reject, defer or comment on each finding, each hunk of a diff, each paragraph, each node of a diagram, each region of an image.

- **Fits** review, where a separate list of questions would lose the place each is about.
- **Quiet by default.** Items that need no response need no click, and the text says they were not commented on. When every item needs an answer, show which are left.
- **Quick marks** cover the usual responses, and a note covers the rest. A finding's severity can be overridden where it is shown.
- **Hand back the anchor with the response:** the file and line, or the quoted words. "Third paragraph" stops being true after the first edit.

## Combine and invent

Shapes combine, and the best page is often a pair:

- a deck to decide item by item, with a table to review and correct;
- a table that opens a side-by-side comparison for the few hard rows;
- a questionnaire whose answers set up a configurator;
- alternatives first, then a ranking of the parts worth keeping.

Two views of the same answers share one state, so switching loses nothing.

When none of these fits, ask how the person would settle it at a table with paper: point at a map, draw a line on a timeline, cross out words, put coins on cards. Build that gesture. A picture of the subject can carry the controls: a floor plan, a calendar, an architecture diagram, a dependency graph that shows what else a choice pulls in.

## Smaller controls

- **Confidence** beside an answer, such as "sure" or "leaning", when you will act on the firm ones now and return to the others.
- **"You decide"** as an answer, where the person may not care. It is a decision, unlike a blank.
- **"Tell me more"** as an answer, for an item whose context was not enough. It comes back as a question for you.
- **Consequences that add up:** a running total of the cost, the time or the number of pull requests that the answers so far imply.
- **A conflict shown where it happens,** when two answers cannot both hold, with both named.
- **Chips** for several short tags at once, and a segmented choice where a dropdown would hide a few options.

Draw a chart when the decision turns on quantities, with the `dataviz` skill when it is installed.
