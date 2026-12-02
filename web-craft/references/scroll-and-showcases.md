# Scroll and showcases

Read this when building scroll storytelling, a page transition, or one of a page's showcase moments: chapters, a statement, a reveal or an effect ground. How many moments a page gets, and which suit its subject, is decided in [designing](../../designing/references/marketing-ux.md#match-ambition-to-the-subject); native scroll physics, `@supports` fallbacks and the autoplay pause control are rules of the [marketing UX standard](../../standards/references/marketing-ux.md).

## The safe shape of every scroll effect

Write the finished state as the plain CSS, then add the motion inside two guards: one for support and one for the visitor's preference. A browser without scroll timelines, a reduced-motion visitor and a failed script all see the finished page.

```css
.word { display: inline-block; color: var(--ink); }   /* a box view() can measure; the finished state for everyone */

@supports (animation-timeline: view()) {
  @media (prefers-reduced-motion: no-preference) {
    .word {
      animation: ink linear both;                  /* `both`, so scrolling back reverses it */
      animation-timeline: view();
      animation-range: entry 60% cover 45%;
    }
  }
}

@keyframes ink { from { color: var(--ink-faint); } }
```

Give each word or line its own box, as `inline-block` does here. A plain inline span inside a tall paragraph can report its progress as finished from the start, and the effect never plays.

- **`scroll()`** follows a scroller's progress, such as a reading bar on the root: `animation-timeline: scroll(root block)`.
- **`view()`** follows an element's own passage through the viewport, and `animation-range` picks the part that drives it: `entry`, `exit`, `contain` or `cover`, each with a percentage. Tune ranges with the [view-timeline ranges tool](https://scroll-driven-animations.style/tools/view-timeline/ranges/).
- **`timeline-scope`** lets an element animate from another element's timeline, such as a sticky frame driven by the steps scrolling beside it.
- **A time-based effect that runs once in view** is a class added by an `IntersectionObserver`, with a CSS transition, not a scroll timeline. Have script mark the element pending only when motion is allowed and it starts below the fold, so without script it is already in its finished state.

## Native CSS building blocks

- **`@starting-style`** gives an element its first-frame state, so it animates in when it appears, even from `display: none`. To animate `display` or the top layer, add `allow-discrete` to their transitions: `transition: opacity 0.2s, transform 0.2s var(--ease-out), display 0.2s allow-discrete, overlay 0.2s allow-discrete`. With `[popover]` and `<dialog>`, this is an animated overlay with no script.
- **`@property`** registers a custom property with a type, so it can be animated, for example a gradient's angle or a number in `counter()`. Register it with `inherits: false` and set it on the element that uses it: a changing property inherited by a large subtree recalculates every descendant on every frame.
- **`clip-path` transitions** reveal shapes on the compositor: `inset()` for wipes and `circle()` for an iris, between values of the same function.
- **`sibling-index()`** gives each item its position without per-item markup, for delays computed in CSS. Guard it with `@supports`, fall back to `:nth-child()` rules, and keep the delays tapered and capped as [Motion and choreography](motion-choreography.md#building-a-choreographed-group) shows.

## Page transitions

**Between pages of a static site, use the browser's cross-document View Transitions.** Both pages opt in, and the shared elements carry the same name on each page:

```css
@media (prefers-reduced-motion: no-preference) {
  @view-transition { navigation: auto; }
}

.product-card__image { view-transition-name: var(--vt-name); }   /* unique per page, e.g. set inline per card */
::view-transition-group(*) { animation-duration: 0.35s; animation-timing-function: var(--ease-in-out); }
```

- **A browser without cross-document support navigates normally,** so it is a safe enhancement. Check the current support table before promising it to the operator.
- **Each `view-transition-name` is unique on a page.** Two elements with one name cancel the transition. Use `view-transition-class` to style a group of named elements together.
- **On Astro,** prefer the native rule, which needs no script. Use `<ClientRouter />` when the site must keep state across pages, such as a playing video with `transition:persist`; it brings the lifecycle events that [every mechanism](../SKILL.md#every-mechanism) cleans up on.

**Inside a React island,** where the [runtime gate](../../standards/references/marketing-ux.md#scroll-storytelling-and-page-transitions) allows `<ViewTransition>`:

- **Trigger the change in `startTransition`,** or a navigation or `useDeferredValue` that React treats as a transition; ordinary state updates do not animate.
- **Name shared elements uniquely,** such as `photo-${id}`, and only one of a name may be mounted at once. A morph forms only when the old and the new element are both rendered in the same transition; if the new one suspends, it appears in a later, separate transition.
- **Set `default="none"` on named and page-level boundaries,** so every unrelated Suspense reveal does not crossfade, then turn on the props each needs. `default="none"` also turns off `share` and `update` unless set explicitly.
- **Mark direction with `addTransitionType`** (`"forward"`, `"back"`) and map it in `enter` and `exit`. The browser's back button adds no type, so the map's `default` plays there.
- **When a tree mounts or unmounts, only its outermost boundary plays `enter` or `exit`;** boundaries nested inside it play theirs only when they come and go inside a parent that stays. A boundary with a shared name is the exception: deep inside a tree that mounts or unmounts, it still pairs with its match and morphs, ahead of the parent's `enter` or `exit`.

## Showcase patterns

Each pattern gets a section to itself and never sits inside a card. The phone and reduced-motion columns are what ships in those cases.

| Pattern | What happens | Build it with | Phone | Reduced motion |
|---|---|---|---|---|
| Statement highlight | A one-screen statement's words turn from faint to full ink as it scrolls through | Words wrapped in `inline-block` spans in the server-rendered markup, `view()` per word or line, as above | Runs | The statement in full ink |
| Pinned chapters | Two to four steps listed beside one frame that changes with each step | A `position: sticky` frame, an `IntersectionObserver` marking the active step, CSS transitions on the frame; GSAP pin and scrub only when the frame plays a timeline between steps | Each step with its visual beneath it | The same stacked layout |
| Photo chapters | Three to five full-width photographs, each uncovered over the last, with its chapter's title and two lines on a panel | Sticky sections, each new photograph revealed with `clip-path: inset()` on `view()` | Runs when the screen is tall enough, otherwise stacked | Stacked photographs |
| Picture develops | One large photograph emerges once from pale, flat grey: the shadows deepen first and the colour follows, over about 1.6s | A once-in-view class transitioning `filter` from `grayscale(1) contrast(0.6) brightness(1.2)` to `none` | Runs | The photograph as it is |
| Iris | A section on a new ground opens through a growing disc | `clip-path: circle()` from 0% to 75% on `view()` | The section on its own ground | The section on its own ground |
| Scroll-driven product reveal | The product's interface assembles or comes forward as the visitor scrolls | GSAP timeline pinned and scrubbed, or `view()` for a single change | The finished product shot | The finished product shot |
| Marquee | A row of real words (places, formats, trades) moves sideways | A CSS `linear` loop over a duplicated track, with a visible pause button | Wrapped, still row | Wrapped, still row |
| Counter | The proof figures roll up once on entry | [NumberFlow](https://number-flow.barvian.me) on a once-in-view class | Runs | The final figures |

Photographic patterns, statements and counters suit any subject. Product reveals and effect grounds belong to technical and digital subjects, as [designing](../../designing/references/marketing-ux.md#match-ambition-to-the-subject) says.

## Effect grounds

A ground is the surface behind a section: a gradient, a pattern, a canvas or a shader.

- **A quiet ground** is an even field that UI and text sit on, such as a grain gradient or a faint dot grid. It may sit behind a window or a card group.
- **A focal ground** is the page's one live effect, such as a flow field or a shader that expresses how the product works. It is the focal move, so nothing else on the page competes with it, and text never sits on its busy part.
- **Draw a still ground once.** Render it to an image or a single canvas frame and release its WebGL context, so it costs neither frames nor a context.
- **Build a live ground as [Canvas and 3D](canvas-and-3d.md) says,** starting from a poster of itself.
