# GSAP

Read this when the interaction thesis picked `gsap`: a pinned or scrubbed scroll chapter, a timeline of several steps, a layout change animated with `Flip`, split text, or an SVG drawn or morphed. Smaller motion stays in [CSS or `motion`](motion-choreography.md).

## Install and register

- **Install the public `gsap` package; every plugin is in it,** `ScrollTrigger`, `Flip`, `SplitText`, `DrawSVGPlugin` and `MorphSVGPlugin` included, free for commercial use. A private registry, an auth token in `.npmrc` or a paid membership is outdated advice: none is needed. In React, add `@gsap/react` as well.
- **Register each plugin once, at module level,** before any tween uses it, never inside a component body that re-renders: `gsap.registerPlugin(useGSAP, ScrollTrigger, SplitText)`.
- **Load a heavy plugin with the island that uses it,** so a page without split text does not ship `SplitText`.
- **Run GSAP only in the browser.** Calls during server rendering fail or measure nothing. In React, `useGSAP` runs on the client; in Astro, GSAP lives in a component `<script>` or a hydrated island.
- **Name the project's curves as GSAP eases,** so timelines and CSS share one set: `CustomEase.create("out", "0.23, 1, 0.32, 1")`, then `ease: "out"`.

## Scope and cleanup

Every tween and scroll trigger is created inside a context scoped to the component's root, and reverted with it. Scoping keeps a selector such as `.card` from matching another component's cards; reverting kills the animations and triggers and restores inline styles.

**In React,** use `useGSAP` with a `scope`:

```tsx
const root = useRef<HTMLDivElement>(null);

const { contextSafe } = useGSAP(() => {
  gsap.from(".card", { y: 24, autoAlpha: 0, stagger: 0.08, ease: "out" });
}, { scope: root, dependencies: [items.length], revertOnUpdate: true });

// Animations created later, in an event handler, join the context only through contextSafe
const onOpen = contextSafe(() => gsap.to(".panel", { height: "auto", ease: "in-out" }));
```

A plain `useEffect` works too: create a `gsap.context(() => { ... }, root)` and return `() => ctx.revert()`.

**In an Astro component script or other plain JavaScript,** create the context against the section's element and revert it when the page is swapped:

```ts
let ctx: gsap.Context | undefined;

document.addEventListener("astro:page-load", () => {
  const root = document.querySelector<HTMLElement>("[data-chapters]");
  if (!root) return;
  ctx = gsap.context(() => { /* tweens and scroll triggers */ }, root);
});

document.addEventListener("astro:before-swap", () => ctx?.revert());
```

Without `<ClientRouter />`, every navigation is a full page load: run the setup directly in the script, and the browser discards it with the page.

## Responsive and reduced motion

Wrap setup in `gsap.matchMedia()` so each breakpoint and the reduced-motion preference get their own setup, and GSAP reverts one setup when its query stops matching:

```ts
const mm = gsap.matchMedia(root);

mm.add({
  wide: "(min-width: 641px) and (prefers-reduced-motion: no-preference)",
  narrow: "(max-width: 640px) and (prefers-reduced-motion: no-preference)",
}, (context) => {
  if (document.documentElement.dataset.motion === "off") return;   // the page's own toggle, which no media query sees
  const { wide } = context.conditions!;
  // wide: pinned, scrubbed chapters. narrow: the light variant, such as one reveal per chapter.
});
// Under reduced motion neither condition matches: nothing is set up and the CSS final state shows.
```

`matchMedia` makes its own context, so do not nest a `gsap.context()` inside it; revert it with `mm.revert()` on cleanup. When the page has its own motion toggle, read it at the top of the setup, as above, and call `gsap.matchMediaRefresh()` after it changes: the refresh reverts every setup and runs it again, so a setup that does not check the toggle reinstalls its triggers.

## ScrollTrigger

- **Attach the trigger to a timeline or a top-level tween,** never to a tween inside a timeline.
- **Choose `scrub` or `toggleActions`, not both.** `scrub: true` ties progress to the scroll position exactly; a number, such as `scrub: 0.5`, lets the playhead catch up over that many seconds, which smooths a trackpad's steps.
- **Pin a wrapper and animate its children.** Animating the pinned element itself fights the pin. Keep `pinSpacing` on unless the layout reserves the space another way, and give the pin a scroll length in proportion to what plays: `end: "+=" + steps * window.innerHeight * 0.8`.
- **Create triggers in page order,** top to bottom. When they are created out of order, for example by islands hydrating at different times, set `refreshPriority` so the refresh still runs top to bottom; pin spacing above shifts the positions below.
- **Refresh after the layout settles.** Resizes refresh automatically; images, fonts and late content do not. Call `ScrollTrigger.refresh()` after `document.fonts.ready` and after content that changes height loads.
- **Reveal many items with `ScrollTrigger.batch()`,** which hands the elements entering at about the same time to one callback, so they share one staggered tween. It still creates a trigger per element; for a list of hundreds, a single `IntersectionObserver` adding a class is lighter.
- **Fake horizontal scrolling** pins a section and moves its track with `ease: "none"`, so position and scroll stay in step. Triggers on elements inside the track take `containerAnimation: track` and cannot themselves pin or snap.
- **Keep the browser's own scrolling.** Smooth-scroll layers, such as `ScrollSmoother` or a `scrollerProxy` over a third-party scroller, replace native scroll physics, which the [marketing UX standard](../../standards/references/marketing-ux.md#scroll-storytelling-and-page-transitions) does not allow.
- **Remove `markers`** before shipping.

## Timelines

- **Build a sequence as one timeline with `defaults`,** and place each step with the position parameter rather than with delays: `"<"` starts with the previous step, `"<0.1"` just after its start, and `"-=0.2"` overlaps its end. A label names a beat that several steps hook onto.
- **Overlap beats** so the sequence reads as one gesture; a timeline where each step waits for the last reads as a queue.
- **Fade with `autoAlpha`,** which also sets `visibility: hidden` at zero so a faded element cannot be clicked or focused.
- **Follow the pointer with `gsap.quickTo()`,** which reuses one tween per property instead of creating a tween on every move.

## Flip

Record, change, then animate from the record:

```ts
const state = Flip.getState(".tile");
grid.classList.toggle("is-expanded");          // or reorder, filter, move to a new parent
Flip.from(state, { duration: 0.6, ease: "in-out", absolute: true, nested: true });
```

`absolute: true` takes the moving elements out of flow during the flip, so a reflowing grid does not jump; `onEnter` and `onLeave` animate elements added or removed by the change.

## SplitText

- **Split after the fonts load,** or use `autoSplit: true` and create the animation inside `onSplit`, returning it, so GSAP rebuilds it when a resize changes the line breaks.
- **Split only what you animate,** such as `type: "lines"` for a line reveal, and use `mask: "lines"` to clip each line for a rise from below.
- **Keep the default `aria: "auto"` on plain text,** which puts the whole text on the element as a label and hides the fragments from screen readers. Never split text that contains a link or another control: the fragments hiding it also hide the link from screen readers while it stays in the tab order. Keep the link outside the split element, or leave that text unsplit.
- **Leave text whole under reduced motion,** and revert the split on cleanup; the context reverts a split made inside it.

## SVG

- **DrawSVG** animates the visible part of a stroke: `gsap.from(path, { drawSVG: 0 })`. The path needs a visible stroke, and a single-segment path draws most reliably.
- **MorphSVG** turns one path into another of a different point count. Convert primitives first with `MorphSVGPlugin.convertToPath()`. When a morph twists or turns inside out, adjust `shapeIndex`; when it kinks midway, try `type: "rotational"`.
- **Move along a path** with `MotionPathPlugin`, `autoRotate` for a heading that follows the curve.
