# web-craft

The skill an agent uses to build expressive motion and rendering on a web page well: animation and choreography, gestures, scroll storytelling and page transitions, GSAP timelines, authored product demos, interactive explainers, Canvas 2D, shaders and 3D scenes.

It is the execution layer under two lighter documents. [designing's Marketing UX](../designing/references/marketing-ux.md) decides what moves and which mechanism carries it, in an interaction thesis; [the Marketing UX standard](../standards/references/marketing-ux.md) sets the rules the built page is held to, such as budgets, fallbacks, pause controls and proof. This skill holds the how, one reference per mechanism, so an agent loads only the technique its thesis picked, and work on other surfaces pays nothing for it.

| File | What it is for |
|---|---|
| [SKILL.md](SKILL.md) | What every mechanism needs: the thesis, installed versions, tokens, cleanup, fallbacks and checking feel |
| [references/motion-choreography.md](references/motion-choreography.md) | Easing and spring tokens, interruption, building choreographed groups, gestures, changing values, frame-budget diagnosis and primitives |
| [references/gsap.md](references/gsap.md) | Installing and registering GSAP, scope and cleanup in React and Astro, `matchMedia`, ScrollTrigger, timelines, Flip, SplitText and SVG |
| [references/scroll-and-showcases.md](references/scroll-and-showcases.md) | CSS scroll timelines with fallbacks, native CSS building blocks, page transitions, showcase patterns and effect grounds |
| [references/product-demos.md](references/product-demos.md) | Planning, framing, animating, building and rehearsing authored product demos, and interactive explainers |
| [references/canvas-and-3d.md](references/canvas-and-3d.md) | Canvas 2D sizing, loops and noise, Three.js and React Three Fiber setup, assets and frame cost, and shader grounds |

## Sources

The skill is written in our own words. These works shaped it; nothing is copied from them. Each link is to the commit we read.

| Source | License | What we drew on |
|---|---|---|
| [emilkowalski/skills](https://github.com/emilkowalski/skills/tree/5206a950b715e0cabe7043ea0b2304332b91494e/skills): `animate`, `choreograph`, `gestures`, `animation-performance`, `pick-ui-library` | MIT | Motion: the three easing tokens and when each applies, spring settings and bounce only after a drag, transitions over keyframes for interruptible motion, the timeline table, tapered staggers, `popLayout` exits and view swaps, height-scaled swap durations, the duplicate-view morph, carrying a layout animation through its parent, direction through `custom`, `useAnimate` gating, attention loops, track and release gesture phases, linked motion values, velocity dismissal, the frame-budget diagnosis order, the inherited custom property trap, `will-change` last, and the list of craft primitives. |
| [greensock/gsap-skills](https://github.com/greensock/gsap-skills/tree/aed9cfd3277740755f6bfc1155c7aa645403b760/skills): `gsap-core`, `gsap-react`, `gsap-scrolltrigger`, `gsap-plugins`, `gsap-performance`, `gsap-frameworks` | MIT | GSAP: free plugins from the public package, registration, `useGSAP` with `scope` and `contextSafe`, `gsap.context().revert()` outside React, `matchMedia` for breakpoints and reduced motion, ScrollTrigger placement, scrub, pinning, refresh order, `batch()` and `containerAnimation`, `quickTo()`, Flip, SplitText's `autoSplit`, `onSplit`, `mask` and `aria`, and DrawSVG and MorphSVG settings. |
| [AThevon/genjutsu](https://github.com/AThevon/genjutsu/tree/5e00595ab7495d6bb966639f2f5ff1dbee364389/skills/_jutsu): `css-native`, `canvas-generative`, `threejs-r3f` | MIT | Scroll and showcases: `scroll()` and `view()` timelines with `animation-range`, `both` fill, `@supports` guards, `@starting-style` with `allow-discrete`, `clip-path` reveals and cross-document View Transitions support. Canvas and 3D: DPR-scaled canvases, clamped time steps, pooled particles, seeded fractal noise and flow fields, fading trails, React Three Fiber setup, version pairing with React, `frameloop="demand"`, ref mutation in `useFrame`, instancing, compressed assets, adaptive resolution, selective bloom, disposal and the WebGPU renderer opt-in. |
| [benjitaylor/skills](https://github.com/benjitaylor/skills/tree/299140fafd08df55a9c234e610c3f64af3f45531/stageshow): `stageshow` | MIT | Product demos: planning at the shown size, story shapes, beats and loop length, the real-string budget, restraint, framing rules and layouts, the compact second design, cursor rules, animating relationships, storytelling curves, caused resets, the poster as the resolved state, and contact-sheet rehearsal. |
| [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill/tree/f6b76575f949707b4e3c37cd86cb44b0b98643e8/skills/taste-skill): `references/moments.md`, `references/effects-usage.md`, `references/perf.md` | MIT | Scroll and showcases: the showcase patterns (statement highlight, pinned and photo chapters, a developing photograph, iris, marquee, counter) with their phone and reduced-motion states, moments kept out of cards, and quiet versus focal grounds drawn once when still. Canvas and 3D: the compressed model size. |
| [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills/tree/1a2c79d4e6c4a2283dc2c614b6538cbe1ed5ca62/skills/react-view-transitions): `react-view-transitions` | MIT | Scroll and showcases: `<ViewTransition>` triggered by transitions, unique shared names, `default="none"` and what it turns off, `addTransitionType` for direction, the back button carrying no type, and the nested boundary limit. |
| [analyticalmonk/explain-this](https://github.com/analyticalmonk/explain-this/tree/f64dab456ca23a351fe4d932c4e73bc91d3f2c52/skills/creating-explainers): `creating-explainers` | MIT | Product demos: the explainer figure archetypes, figures that pay off the prose above them, captions that say what to look for, and dependency-free Canvas figures. |

Formats and tools the skill uses, rather than drew on:

| Source | License | Use |
|---|---|---|
| [GSAP](https://gsap.com) | GSAP Standard License | Timelines, ScrollTrigger and plugins, from the public `gsap` package. |
| [motion](https://motion.dev) | MIT | Springs, layout animation, exits and gestures in React. |
| [Three.js](https://threejs.org) and [React Three Fiber](https://r3f.docs.pmnd.rs) with [drei](https://drei.docs.pmnd.rs) | MIT | 3D scenes, shaders and their helpers. |
| [stageshow](https://github.com/benjitaylor/skills/tree/299140fafd08df55a9c234e610c3f64af3f45531/stageshow) | MIT | An optional React kit for authored product demos, adopted into a site rather than copied here. |
| [Base UI](https://base-ui.com), [Sonner](https://sonner.emilkowal.ski), [cmdk](https://cmdk.paco.me), [Vaul](https://vaul.emilkowal.ski/), [NumberFlow](https://number-flow.barvian.me), [Cobe](https://cobe.vercel.app), [Liveline](https://github.com/benjitaylor/liveline), [Shiki](https://shiki.style) | MIT | Craft primitives named in [Motion and choreography](references/motion-choreography.md#primitives-to-reach-for). |
| [Satori](https://github.com/vercel/satori) | MPL-2.0 | The Open Graph image primitive named in [Motion and choreography](references/motion-choreography.md#primitives-to-reach-for). |
