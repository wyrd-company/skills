# Motion and choreography

Read this when building entrances, choreographed groups, springs, layout morphs, gestures or changing values with native CSS or `motion`. Which parts move, their roles and the duration ranges for showcase and control motion are set in the [marketing UX standard](../../standards/references/marketing-ux.md#expressive-motion-and-choreography); this reference is how to build them.

## Easing and spring tokens

Name these once, in the project's CSS or `DESIGN.md`, and use the names everywhere. The browser's built-in `ease-out` and `ease-in-out` are too weak to carry an expressive entrance.

```css
:root {
  --ease-out: cubic-bezier(0.23, 1, 0.32, 1);        /* entrances, exits, responses */
  --ease-in-out: cubic-bezier(0.77, 0, 0.175, 1);    /* an element moving or morphing on screen */
  --ease-drawer: cubic-bezier(0.32, 0.72, 0, 1);     /* an edge-attached sheet or drawer */
}
```

| The motion | Curve |
|---|---|
| Something entering or leaving | `--ease-out` |
| Something already on screen moving or changing shape | `--ease-in-out` |
| Colour or a hover state | `ease` |
| Constant motion (a marquee, a progress bar) or time passing (a hold-to-confirm fill) | `linear`, because any other curve misreports how much is left |

A drawer the visitor opens is a control: it keeps the [routine motion limit](../../standards/references/interface.md#motion) of 300ms or less with `--ease-drawer`. Give the curve a longer run, around 500ms, only in a first-impression or explanatory sequence.

- **Never `ease-in` on an entrance.** It starts slowly at the moment the visitor is watching, so a 200ms `ease-in` feels slower than a 200ms `ease-out`.
- **Take a curve you lack from a curated set,** such as [easing.dev](https://easing.dev/), rather than writing a bezier by eye.
- **Springs, in `motion`, come in two forms.** For a gesture release, a value that follows the pointer, and anything that can be redirected mid-flight, use a physics spring, such as `{ type: "spring", stiffness: 400, damping: 40 }`. It starts from the element's current velocity, so a flick or a reversal carries straight on. Critical damping settles without overshoot from rest, but a fast release toward a nearby target can still carry the element past it before it settles back, as momentum should. A `{ type: "spring", duration: 0.5, bounce: 0 }` spring is easier to time but ignores the velocity it inherits; keep it for motion that starts from rest and is not redirected, such as a showcase entrance. A panel opened by a button is a control: give it a physics spring or a transition that settles within the [routine motion limit](../../standards/references/interface.md#motion), so it stays quick and retargets if it is closed mid-opening.
- **Overshoot sparingly:** `bounce` 0.1 to 0.3, or a little less damping on a physics spring, only for playful products and for an element let go after a drag, since the visitor threw it; when a button closes it, it settles without overshoot. A small element needs a little more bounce than a large one for the overshoot to show. When a spring feels wrong, raise its damping before anything else.

## Interruption

- **Use transitions or springs for anything a visitor can trigger twice,** such as toggles, toasts, tabs and hover states. A transition retargets from the current value; a `@keyframes` animation restarts from its first frame and jumps.
- **Use a spring for anything the pointer can redirect,** such as a value that follows the cursor without holding it, or an element let go after a drag. It keeps its velocity when retargeted, so a reversal mid-flight is seamless. An element held under the pointer is the exception: it tracks 1:1, as [Gestures](#gestures) says.
- **Exit the way you entered.** A sheet that rose from the lower edge drops back to it, and a swipe that dismisses it runs along the same axis.

## Building a choreographed group

Before the code, list every moving element in the order it starts, and check the list against the standard's limits:

| Element | Role | Starts | Duration | Motion | Relationship |
|---|---|---|---|---|---|
| Headline | Lead | 0ms | 600ms | fade, 16px rise | — |
| Lede | Support | 120ms | 500ms | fade, 10px rise | Overlaps the headline |
| Primary action | Support | 200ms | 500ms | fade, 6px rise | Overlaps the lede |
| Eyebrow | Decoration | 0ms | 400ms | opacity alone | Starts with the headline |
| Hero frame | Static | — | — | — | Carries its children |

- **Taper the stagger and cap it.** Equal gaps read as mechanical, and a long list must not keep its last item waiting. In CSS, write the delays out so each gap is shorter than the one before, and let everything after the first few share the last delay. The `both` fill keeps a waiting item in its first frame rather than showing its end state early:

  ```css
  .item { animation: rise 0.5s var(--ease-out) both; animation-delay: var(--delay, 0ms); }
  .item:nth-child(2) { --delay: 140ms; }
  .item:nth-child(3) { --delay: 260ms; }
  .item:nth-child(4) { --delay: 360ms; }
  .item:nth-child(n + 5) { --delay: 440ms; }   /* the cap: the rest arrive together */
  ```

  In `motion`, `delayChildren: stagger(0.14, { ease: "easeOut" })` tapers the gaps; cap a long list by staggering its first few children and giving the rest the last delay. `from: "center"` or an index orders the wave by importance.
- **An element that leaves stops taking space at once,** so its neighbours close the gap while it fades: `AnimatePresence mode="popLayout"`, or `position: absolute` on the leaving element without a library.
- **Swapping views in one container is a crossfade,** also `popLayout`. Animate the container's measured height with the same duration and easing family as the swap, and scale the duration with the size of the jump (for example `clamp(0.15s, Δheight / 500, 0.27s)`), so a small change does not flicker and a large one is not rushed.
- **Two dense views in a container that changes both width and height** read as chaos when both are visible. Use `mode="wait"`; to keep a crossfade, render the active view twice, one copy that only enters and an absolutely positioned copy that only exits, scaled toward the container's next size.
- **A shared layout animation you cannot steer** (`layoutId`) is moved by animating its parent: the children ride along.
- **Direction follows the action.** Forward moves content left and back moves it right. An element already leaving has stale props, so hand it the new direction through `custom`, set on `AnimatePresence` as well as on the element; otherwise it exits the old way.
- **Reach for `useAnimate` when a sequence spans several elements and several triggers,** such as a hover, a press and an idle timer, and each step must `await` the one before. Stop what is still running before the next step starts, and track whether a step has finished in a ref, since a state update re-renders mid-sequence.
- **An idle attention loop** first runs after a few seconds of quiet, repeats seldom, halts the moment the visitor acts, and restarts only once whatever the visitor triggered has settled.

## Gestures

A gesture has two phases, and the [marketing UX standard](../../standards/references/marketing-ux.md#expressive-motion-and-choreography)'s spring rule applies to the second. While the pointer holds the element, the element is the pointer; when it lets go, a spring finishes the motion.

- **While held, track 1:1.** Drive position from a motion value (`useMotionValue`) or a direct `transform` write. A spring or a transition here makes the element trail the finger.
- **Derive linked values from the gesture,** never animate them separately, so they stay in step when the visitor reverses: `const opacity = useTransform(y, [0, height], [1, 0])`.
- **Resist at the edges** (`dragElastic` about 0.2) rather than stopping dead.
- **Release with a physics spring seeded by the gesture's velocity,** as [Easing and spring tokens](#easing-and-spring-tokens) describes, and dismiss on distance or speed: `info.offset.y > threshold || info.velocity.y > 500`. Testing distance alone misses a short, fast flick.
- **Snap back quickly** when the gesture does not pass the threshold.
- **Set `touch-action`** for the axis the gesture owns, so native scrolling does not fight it, and give targets at least 44 by 44px.
- **Test on a real phone,** over the dev server's local address. A trackpad does not behave like a finger, and a 60Hz monitor hides roughness a 120Hz phone shows.
- **For a drawer or bottom sheet, use [Vaul](https://vaul.emilkowal.ski/)** rather than building the gesture, focus trap and dismissal yourself.

## Changing text, numbers and drawings

- **Change only what changed.** A status word that changes rolls in its own slot; a button whose label changes keeps the button and crossfades the label while its width eases. Reserve the footprint of the longest state first.
- **Roll numbers with [NumberFlow](https://number-flow.barvian.me)** rather than re-rendering text or interpolating per frame, which blurs digits and shifts their width.
- **Draw an SVG stroke** with `pathLength="1"`, `stroke-dasharray: 1` and an animated `stroke-dashoffset` from 1 to 0, or `motion`'s `pathLength`. Morphing one shape into another is [GSAP](gsap.md#svg)'s.
- **Sync accents to the beat that causes them,** such as a press, an impact or a settle: lines around an icon burst in the last fifth of its move, not on an arbitrary delay.

## Frame budget

A frame has 16.7ms at 60Hz and about 8ms at 120Hz, which most phones now run. Work in this order when something drops frames, and name the cause before changing code:

1. **What is animated.** Layout properties first, then `box-shadow`, `border-radius` and `color`, which repaint every frame. Swap down: `scale()` for size, `translate()` for position, `opacity` for visibility, and `filter: drop-shadow()` for an animated shadow. Expand `transition: all` into the properties it really animates, and list them by name instead.
2. **Whether the page is busy at the time.** JavaScript animation runs on the main thread, and loses frames during navigation, hydration or data loading. CSS animations and the Web Animations API can run on the compositor: move motion that plays during busy work there.
3. **React re-rendering per frame.** Look for `setState` in `requestAnimationFrame`, pointer, scroll or drag handlers, and write to a ref or motion value instead.
4. **An inherited custom property.** A CSS variable set on a parent and read by children's `transform` recalculates every descendant's style each frame, and gets worse as content grows. Set `transform` on the moving element itself.
5. **The `motion` version.** Its `x`, `y`, `scale` and `rotate` shorthands run on the main thread before version 14.2; on those versions, animate a full `transform` string. Layout animations (`layout`, `layoutId`) and values driven per frame by a motion value always run on the main thread.
6. **Blur.** Keep an animated `blur()` under 20px; 2 to 5px softens a crossfade.
7. **A one-pixel shift at the start or end.** Only now add `will-change: transform`, on the moving element alone. Browsers already promote animated `transform` and `opacity`, and each extra layer costs GPU memory.

## Primitives to reach for

Hand-rolled versions of these are where focus handling, digit widths and touch physics go wrong. Use the one the project already has; adding a new dependency follows the [dependencies standard](../../standards/references/dependencies.md).

| Need | Primitive |
|---|---|
| Springs, layout morphs, exits, gestures | [motion](https://motion.dev) |
| Accessible dialogs, popovers, menus and selects to animate | [Base UI](https://base-ui.com) |
| Toasts | [Sonner](https://sonner.emilkowal.ski) |
| Command menu | [cmdk](https://cmdk.paco.me) |
| Drawer or bottom sheet | [Vaul](https://vaul.emilkowal.ski/) |
| Animated numbers | [NumberFlow](https://number-flow.barvian.me) |
| A lightweight 3D globe | [Cobe](https://cobe.vercel.app) |
| A live, streaming chart | [Liveline](https://github.com/benjitaylor/liveline) |
| Social and Open Graph images from HTML and CSS | [Satori](https://github.com/vercel/satori) |
| Highlighted code in a demo | [Shiki](https://shiki.style) |
