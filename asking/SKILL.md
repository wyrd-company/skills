---
name: asking
description: >
  Use when you need a person to decide many things at once, or to choose, sort, rank, allocate, tune or mark up something they have to see, and when someone asks for a form, picker, wizard, triage board or other page whose answers they paste back to you. Covers when a page earns its place over a plain question, designing the answer before the page, fitting the interaction to the decision, the text the page hands back, building it for the thread, and acting on what comes back. Not for whether a decision needs a person at all (`executing`), a page that only explains (`reporting`), designing a product's own forms (`designing`), or reaching someone outside the thread (`contact`).
---

# Asking

An answer page is an interactive HTML page that a person decides on. It turns their decisions into text, and they paste the text into the thread. You build it for one set of questions and throw it away afterwards, so its shape can fit those questions exactly.

## When a page earns its place

When the person asks for a page, build one, however few the questions. Otherwise use the first of these that fits:

1. **A question in your reply,** when there are one or two questions that can be judged from words alone, or when each answer decides what you ask next and you have to think in between.
2. **The harness's question prompt,** when it has one and there are a few separate questions, each with a few short options that can be judged from words alone.
3. **An answer page,** when any of these is true:
   - the same question applies to many items;
   - they have to see, compare or try the thing to judge it;
   - the answer is itself a structure: an order, a grouping, a split, a set of values, or marks on a text or a diagram;
   - which questions apply depends on earlier answers, and you can write every branch now.

Ask only what is the person's to decide. [Executing](../executing/SKILL.md#when-to-decide-and-when-to-ask) says which decisions those are. Settle the rest yourself and leave it off the page.

## Design the answer first

Before you write any HTML, write the text you want back to a file, `answer.md`, beside where the page will go. Fill it in with one plausible set of answers that uses every kind of answer the questions allow, such as a choice, a blank, an "Other" and a note. Then read it as the agent that receives it, with nothing else to go on. If that agent would have to ask again before acting, change the questions. You build the page to produce this file, and check it against it.

Then settle, for each question:

- **The options, by what each one makes you do.** "Put on hold: I add a reminder and change nothing else" can be decided on. "Hold" cannot.
- **A way out of your options:** an "Other" choice with a note, and room for a note wherever a choice may need a reason or a condition.
- **What a blank means.** A blank is undecided. It never means yes. An answer that needs a note and has none, such as "Other", is undecided too. When the page opens on a whole proposal of yours, such as an order or a set of values, nothing is blank: handing the text back accepts the proposal with the person's changes, and the text says which parts they changed.

## Gather what the decision needs

Research every item before you build, so the person can decide without leaving the page. Drop an item that no longer needs a decision, and say so in your reply. Each item shows:

- **what it is,** in one plain line. A name is not enough: people misremember which thing a name belongs to, and then decide about the wrong one;
- **the facts the choice turns on,** read from their source now, with a link for a closer look;
- **your recommendation and its reason,** when you have one.

Preselect an answer only when a fact settles it, such as "close" for an issue that is already fixed, and show that you chose it and why. Say so where you could not check a fact. Everywhere else, mark your recommendation beside the option and leave the choice empty, because a preselected answer that nobody noticed looks the same as a decision. A button that accepts your recommendations for a group is fine: pressing it is a decision.

## Fit the interaction to the decision

Start from what the person has to do with the items, not from a form. A long column of cards with radio buttons is one shape among many, and it is often a poor one: it hides the other items while they judge this one, and it gets very tall.

| The person has to | Consider |
|---|---|
| Judge items one by one, with context for each | A [deck](references/interactions.md#deck) |
| Put many similar items into a few classes | A [triage table](references/interactions.md#triage-table), or a [board](references/interactions.md#board-and-map) when the balance between classes matters |
| Choose between things they must see | [Side-by-side alternatives](references/interactions.md#side-by-side-alternatives), whole or part by part |
| Find the right value or combination | A [live configurator](references/interactions.md#live-configurator) |
| Set priorities or divide something limited | A [ranking](references/interactions.md#ranking) or an [allocator](references/interactions.md#allocator) |
| Place items on two scales, such as impact and effort | A [map](references/interactions.md#board-and-map) |
| Answer questions that depend on each other | A [branching questionnaire](references/interactions.md#branching-questionnaire) |
| Respond to a text, a diff, findings or a diagram | [Marking up the thing itself](references/interactions.md#markup) |

Read [Interactions](references/interactions.md) before you choose. It says when each shape fits, what goes wrong with it, and how to combine or invent shapes. Name two different candidates and picture the person using each on the real items, at the real count, on a phone as well as a desktop. Take the one that asks less of them: fewer actions, less to remember, less scrolling. The shapes are starting points. When the decision suggests a better one, build that.

## The text it hands back

- **It stands alone.** The first line says what was decided about, and how many items were answered out of how many. Someone may paste it days later, or into another thread.
- **It speaks as the person,** because they send it as their own message: "I" is the person, and "you" is the agent.
- **It names things exactly.** Each item carries its readable name and the identifier you will act on: a path, a URL, an id. Each answer uses the same words as the page.
- **Its order follows your next step.** Group by answer when you will do one thing for each group. Go item by item when each item has several answers.
- **It tells apart what was decided and what was not.** List the undecided items under their own heading. Mark each answer you preselected that the person left as it was, and each one set in bulk.
- **It keeps notes verbatim,** quoted, beside the item they are about, and separate from anything you wrote. Notes may hold line breaks, quotation marks and Markdown, and none of these may break the structure around them.
- **Markdown is the default.** Use fenced YAML or JSON when a program reads the result, or when the values nest.
- **It includes the reasons behind a value** when the value alone loses them: "compact spacing, 4px" tells you more than `4`.

Show the text on the page as they will paste it, in a selectable box beside a copy button, and rebuild it on every change so it can never be out of date. In a deck or a questionnaire it is the last step, after a review of the answers with a way back to each one.

The text is an answer to act on, blanks and all. When a page takes more than a few minutes, add a second button, "Save for later", whose text opens with "Not finished: act on nothing, and show me the page again with these answers". Without that line, a person's saved progress reads exactly like their decision.

## Build

- **One self-contained file,** with its CSS and JavaScript inline and no build step, in a scratch directory. Look up a browser feature you are unsure of with [web-platform](../web-platform/SKILL.md). The [interface standard](../standards/references/interface.md) sets the floor for accessibility, contrast and touch targets.
- **One state object.** Every control writes to it, and the page and the text are both drawn from it. The identifiers in it are the ones in the text.
- **Native controls first,** styled to fit. They bring the keyboard, focus and screen reader behaviour with them. Anything that can be dragged can also be moved with buttons.
- **Cheap to change.** Any answer can be changed or cleared, and progress shows how many are left. A bulk action says how many items it will change, and can be undone.
- **Fast by keyboard** when there are many items: single keys to choose and move, shown on the page, and ignored while the person is typing a note.
- **A finished look.** Clear spacing, one accent for what is chosen, and an obvious next action. The person should see at a glance what is asked, what they have answered and what is left.
- **Only what the decision needs.** Leave out the introduction, the methodology and the instructions that a clear control makes unnecessary. Keep secrets off the page.

In T3 Code, read [T3 Code](references/t3-code.md) before you build: its inline frame blocks several browser features without a visible error, including the usual way to copy. In a harness that cannot show HTML in the thread, deliver the file through a channel in [reporting](../reporting/SKILL.md#delivery).

## Check

Use the page as the person will, before they do:

- **Answer it as `answer.md` does.** Enter the same answers through the controls, with a line break, quotation marks and a backtick in a note. The whole text it produces matches the file.
- **Put it in every other state it can reach,** and read the text of each: untouched, fully answered, a preset kept and a preset changed, a bulk action and its undo, saved for later. Skip a state the page does not have: a ranking has no blank.
- **Look at it** at phone and desktop widths, in light and dark, at its fullest state as well as its first.
- **Check the console** for errors.

## Hand it over

Say in a sentence what you need decided and that they paste the text back. The page carries the rest.

The answers live only in the open page, and a reload clears them. When the page has "Save for later", say so: they paste that text when they want to go on.

## When the answer comes back

1. **When it opens with "Not finished", act on nothing.** Render the page again with those answers filled in and marked as theirs.
2. **Read it against what you asked.** Every item is accounted for: decided, left at your preset, or undecided.
3. **Compare each note with the facts.** When a note shows that the person had something else in mind, stop on that item, tell them what it is, and ask again. Carry on with the others.
4. **Leave undecided items alone,** and list them in your reply.
5. **Act within what was chosen.** A choice on a page authorizes what its option said, and nothing wider. An action that cannot be undone still follows [executing](../executing/SKILL.md#when-to-decide-and-when-to-ask).
6. **Record the decisions** where the work keeps them, with the person's notes in their own words.
