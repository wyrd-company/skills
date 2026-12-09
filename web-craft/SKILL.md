---
name: web-craft
description: >
  Use when building or fixing expressive motion on a web page: animation and choreography, gestures, scroll-driven sections, page transitions, GSAP timelines, an authored product demo, or a Canvas, shader or 3D scene. Covers easing and springs, frame-budget diagnosis, GSAP setup and cleanup, CSS scroll timelines and View Transitions, scroll showcase patterns, faux product UI framing and cursor stories, Canvas 2D loops, and Three.js and React Three Fiber setup and performance. Not for deciding what moves or which mechanism to use (`designing`), the rules the built page is held to (`standards`), or reviewing someone else's work (`review`).
---

# Web craft

This skill is how to build expressive web motion and rendering well. What moves, and which mechanism carries it, is decided before you start, in the interaction thesis that [designing](../designing/references/marketing-ux.md#interaction-thesis-before-code) produces. The rules the result is held to, such as budgets, fallbacks, pause controls and proof, are in the [marketing UX standard](../standards/references/marketing-ux.md) and the [interface standard](../standards/references/interface.md). This skill does not repeat them.

## Before you write code

1. **Know what the motion is meant to be.** New or still-open showcase motion, scroll storytelling, an authored demo or a creative effect needs an approved interaction thesis: what moves and why, the mechanism, and what a phone, a reduced-motion visitor and a browser without script see instead, picked by the judge from rendered directions. If it has none, stop and run the whole procedure in [designing](../designing/references/marketing-ux.md#interaction-thesis-before-code), including the two or three rendered alternatives and the judge's pick, before writing production code. Building without it is how a page ends up with three competing effects. A fix to motion whose behaviour is already settled, such as a drawer whose drag stutters, works from the existing design and needs no new thesis.
2. **Read the installed versions,** from the lockfile, not from memory: the React major, `motion`, `gsap` and `@gsap/react`, `three`, `@react-three/fiber` and `@react-three/drei`, and the framework (Astro, Next.js). Several APIs below exist only from a given version, and a pattern for the wrong major fails silently.
3. **Extend the project's tokens.** When the project already names easing curves, durations or springs, in `DESIGN.md` or its CSS, use and extend them. A second, parallel set of tokens drifts from the first.
4. **Read the reference for the mechanism:** the one the approved thesis picked or, for a fix to settled motion, the one the existing motion uses:

| Mechanism | Read |
|---|---|
| Native CSS or `motion`: entrances, choreography, springs, layout morphs, gestures, animated numbers | [Motion and choreography](references/motion-choreography.md) |
| `gsap`: pinned or scrubbed timelines, `Flip`, split text, SVG draw or morph | [GSAP](references/gsap.md) |
| Scroll storytelling, page transitions, or a showcase section such as chapters, a statement or a reveal | [Scroll and showcases](references/scroll-and-showcases.md) |
| An authored product shot, an animated product demo, or an interactive explainer | [Product demos](references/product-demos.md) |
| Canvas 2D, a shader ground, Three.js or React Three Fiber | [Canvas and 3D](references/canvas-and-3d.md) |

How a platform feature itself is used, such as View Transitions, `@starting-style` or a scroll timeline, and the fallback it needs, comes from [web-platform](../web-platform/SKILL.md). A page that uses more than one mechanism reads each reference it uses. Animation performance is in [Motion and choreography](references/motion-choreography.md#frame-budget); read it whenever something drops frames, whatever the mechanism.

## Every mechanism

- **Animate `transform` and `opacity`.** Neither triggers layout or a repaint. `clip-path` and `filter` are the next cheapest; anything that changes layout, such as `width`, `height`, `top` or `margin`, is the last resort, and needs a reason.
- **Keep per-frame work out of React state.** Drive values through motion values, refs, GSAP or a render loop that writes to the element or the scene. A `setState` per frame re-renders the tree on every frame and drops them.
- **Set up on the client and clean up everything you set up.** Every tween, scroll trigger, observer, listener, animation frame and GPU resource is released when its component unmounts, and, on an Astro site using `<ClientRouter />`, when the page is swapped: run the setup on `astro:page-load` and the cleanup on `astro:before-swap`, since a module script runs only once per full load. Work that outlives its element keeps running against detached nodes and leaks.
- **Build the fallbacks with the effect,** not after it: the reduced-motion version, the phone version and the state without script. Write the effect's final state as the default in CSS, and let script add the motion, so a failed or blocked script still shows the content.
- **Pause what nobody can see.** Stop loops and render frames when the element leaves the viewport or the tab is hidden, using an `IntersectionObserver` and `visibilitychange`.

## Check it as you go

Feel cannot be judged from code. After each piece of motion lands:

- **Watch it slowed down.** Play it at a quarter speed in the browser's animations panel, or record it and step through the frames, at desktop width and at 390px. A wave and a queue, or a soft landing and a jump, look alike at full speed.
- **Interrupt it.** Trigger it again mid-flight, scroll back through it, resize across a breakpoint, and navigate away and back. It must retarget or reset cleanly, never stack or restart from zero.
- **Measure, don't assume.** Record a performance trace on throttled CPU, or better a mid-range phone, and look for dropped frames and long tasks before calling it smooth. A fast laptop hides almost every frame-budget problem.

The proof you hand over is set by [Proving expressive work](../standards/references/marketing-ux.md#proving-expressive-work).
