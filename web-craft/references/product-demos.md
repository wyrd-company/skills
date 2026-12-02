# Product demos

Read this when building an authored product shot, an animated product walkthrough with a cursor, or an interactive explainer for a marketing page. Whether the page needs one, and the story it tells, are settled in [designing](../../designing/references/marketing-ux.md#opening-narrative-and-proof); the poster, pause and phone rules are in the [marketing UX standard](../../standards/references/marketing-ux.md#budgets-fallbacks-and-restraint).

An authored demo is an illustration of the product, built in HTML and CSS, not a screenshot and not the running product. It reads as the real product, simplified to what the visitor needs, framed on purpose, and everything in it that moves has a cause.

## Plan before building

Write these down first; most of the quality is decided here.

1. **The medium and the slot:** a still, a loop, a sequence that plays once in view, or one on hover; and the size it is seen at. Design at that size and show it at 1:1: about 720 by 340 for a hero beside copy, 900 to 1100 wide for a full-width hero, about 400 by 300 for a feature card.
2. **The story's shape,** from what the product is valued for: how it feels to use (one gesture and its result under the hand), a flow (a few screens as one continuous object), or what the system does (a consequence that lands somewhere else, usually with no cursor).
3. **The beats:** three to five, building to one payoff that is legible at the shown size. A loop runs 10 to 16 seconds.
4. **The real strings:** the title, the thing acted on, what is typed and the result, usually three to seven. Everything else is placeholder.

## The still frame

- **Real words only where the story is;** placeholder bars, of varying widths, everywhere else. Put the bars at the edges, never where the eye lands: a bar on the focal row reads as unfinished.
- **Keep what makes the product recognisable:** its real chrome, its type, its colours and the content that belongs to its domain, such as album art in a music app or avatars in a chat. Use the product's own components and tokens when its code is at hand.
- **One number is big;** the rest are lines.
- **Icons come from one set,** at one size and stroke, the product's own first. Never invent a logo, such as a letter in a coloured square, and never mark an AI feature with sparkles or purple: show what it does.
- **Space follows the story.** The payoff gets the room; no empty band mid-window while the result is pushed into the crop.
- **It is an illustration to assistive technology:** give the stage `role="img"` and an `aria-label` that tells the story in one sentence, and mark its content `inert`, so no visitor tabs into a control that does nothing. Its titles are styled `div`s, never headings, since it sits inside the page's outline.

## Framing

A whole window shrunk into a padded box reads as a pasted screenshot. Frame it as a product shot:

- **One hero object, at most one or two satellites.** A satellite, such as a receipt, a notification or a detail card, straddles the hero's edge about half outside, and covers chrome or margin, never content.
- **Crop 10 to 40% of the hero off the stage.** The hero fills at least two thirds of the stage's width and runs off an edge. Crop only filler: the payoff, the action, what the cursor touches and every real word stay whole.
- **The stage clips everything** (`overflow: hidden`), and one gutter, measured in the final crop, sets every edge distance.
- **Start flat and frontal.** Depth comes from shadow, layering and scale; a tilt or perspective has to beat the straight version at the final size.

| Layout | Hero | Use for |
|---|---|---|
| Corner bleed | Inset about 10% top and left, running 15 to 35% past the right and bottom | A hero demo beside copy |
| Bottom bleed | Inset 8 to 12% on three sides, running past the bottom | Feature cards and bento tiles |
| Wide hero | A 900 to 1100px window inset at the top, running off the bottom | A full-width homepage hero |
| Close-up | The whole window at 1.3 to 1.6 times, chrome and all, the subject row whole | A card about one control |
| Fade crop | A window inset top and sides, fading out with a mask over its last third | When a stage edge would cut it at an arbitrary line |
| Device pair | A desktop window inset top-left, a phone straddling its right edge | One event seen on two devices |

**The phone version is a second design,** not a scaled one: about 358 wide in a 390 viewport, cropped harder around the action, with type at its real size.

## The story in motion

- **Open on a finished screen** that works as a still; the first real content is there before the first beat.
- **The cursor has a reason for every move:** it travels to its next action, carries something or clears the way. It rests on empty surface between beats, aims inside a target but off its words, and never covers what it clicks.
- **Animate relationships, not swaps.** A new row pushes the rows below it; a resizing surface moves size, position and content as one transition, without stretching its text; a button whose label changes keeps the button and crossfades the label. Nothing pops in or out, and solid things such as windows and cards arrive by moving, not by fading through.
- **Feedback runs at the product's real speed;** only storytelling motion is slowed. For storytelling travel, `cubic-bezier(0.45, 0, 0.1, 1)`; for something arriving from nowhere, `cubic-bezier(0.25, 0.8, 0.25, 1)` over 0.8 to 1 second. Stagger groups 40 to 80ms apart.
- **Hold the payoff about two seconds,** and let nothing sit still for more than three.
- **Reset with a cause, or out of sight.** Data never rewinds in view: undo it with a seen action (an undo, a close), remove what the loop added in one quick reverse stagger, or snap it back while hidden. Within about a second of the reset, the next beat begins.

## Building it

- **Measure targets from the elements,** never hard-code coordinates. Mark each target with a `data-target` attribute, read its rectangle relative to the stage when a beat starts, and measure again when a `ResizeObserver` reports a change. Fonts and the compact design move every target.
- **Design at a fixed size and scale the stage** with `transform: scale()` to fit its slot, so the composition holds at every width between breakpoints.
- **Write the story as a cancellable script:** an `async` sequence of steps such as move, click, type and set state, each awaiting the last, all listening to one `AbortController`. Abort it when the stage leaves the viewport, the tab is hidden, the visitor presses pause or the component unmounts; restart at a story boundary, never mid-beat.
- **Render the poster as the default.** The static markup is the resolved payoff state, and the script starts from it. A reduced-motion visitor, a thumbnail, a screenshot and a failed script all see that frame.
- **A React kit can carry the hard parts.** [stageshow](https://github.com/benjitaylor/skills/tree/299140fafd08df55a9c234e610c3f64af3f45531/stageshow) supplies stages, windows, phones, cursors and in-place text and number transitions; adopting it into a site follows the [dependencies standard](../../standards/references/dependencies.md).

## Rehearse it

- **Film a contact sheet:** frames every 250ms across the loop, at the desktop size and the compact size, laid out in a grid, then step the loop's seam at about 60ms.
- **Look for** a word cut by the crop, a cursor over a label, something that appears and then moves, a frame where a surface is empty, a jump where an element hands over, a reset that rewinds data in view, and dead air.
- **Look at the poster alone,** as most visitors will: it must tell the story without the motion.

## Interactive explainers

When the mechanism is clearer tried than described, build a figure the visitor operates instead of a loop.

| Archetype | The visitor |
|---|---|
| Stepped simulation | Advances a process with a Step button, or plays it |
| Parameter exploration | Moves a slider or picks an option and watches the model retune |
| Side-by-side comparison | Switches between variants of one thing in tabs |
| Continuous illustration | Watches a running process, with play and pause |
| 3D rotation | Drags an object to turn it |

- **Each figure pays off what the text just above it set up,** and its caption says what to look for, not what it is.
- **The controls are real, labelled buttons and inputs,** reachable by keyboard; the canvas has a text alternative that states what the figure shows.
- **Draw it with Canvas 2D,** as [Canvas and 3D](canvas-and-3d.md) says. A dependency-free figure loads fast and keeps the island small.
- **On a marketing page, one explainer is usually enough;** an article built around explainers holds three to five.
