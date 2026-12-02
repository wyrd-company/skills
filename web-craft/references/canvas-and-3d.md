# Canvas and 3D

Read this when building a Canvas 2D figure or ground, a shader, or a Three.js or React Three Fiber scene. The page's limits on live effects, WebGL contexts, pixel ratio and off-screen work are in the [marketing UX standard](../../standards/references/marketing-ux.md#budgets-fallbacks-and-restraint).

## Every canvas

- **Show a poster first.** The element starts as a still image of the effect and swaps to the live canvas once it has drawn a frame, so a slow device, a lost context or a failed script shows a picture.
- **Start it near the viewport.** Mount or initialise the canvas when an `IntersectionObserver` reports it within about one screen, not at load.
- **Pause it off screen,** as [every mechanism](../SKILL.md#every-mechanism) does: cancel the animation frame, or in React Three Fiber set `frameloop` to `"never"`, and resume on return.
- **Under reduced motion, draw one meaningful frame and stop.** Direct manipulation, such as dragging an object to turn it, still works; autonomous motion does not run.
- **Decorative canvases are `aria-hidden="true"`.** A canvas that carries information has a text alternative that states what it shows.

## Canvas 2D

**Size the backing store to the device's pixels,** clamped, and re-apply the transform each time, because assigning `width` resets it. Observe a wrapper whose size the layout sets and that positions its children (`position: relative`), and let the canvas fill it with CSS (`position: absolute; inset: 0; width: 100%; height: 100%`). Without the wrapper's `position`, the canvas fills the nearest positioned ancestor, often the viewport, and no longer matches what the observer measured. Observing the canvas itself, where CSS leaves an axis to its intrinsic size, feeds each new bitmap size back into the observer, and the canvas doubles on every callback.

```js
const ro = new ResizeObserver(([entry]) => {       // entry is the wrapper
  const { width, height } = entry.contentRect;
  const dpr = Math.min(window.devicePixelRatio || 1, 2);
  canvas.width = Math.round(width * dpr);
  canvas.height = Math.round(height * dpr);
  ctx.setTransform(dpr, 0, 0, dpr, 0, 0);    // draw in CSS pixels from here on
  draw();
});
ro.observe(wrapper);
```

**Run the loop on elapsed time, clamped,** so motion is the same at 60Hz and 120Hz, and a tab returning from the background does not jump the simulation forward:

```js
let last = performance.now(), frame = 0;
function tick(now) {
  const dt = Math.min((now - last) / 1000, 1 / 30);
  last = now;
  update(dt);
  render();
  frame = requestAnimationFrame(tick);
}
```

- **Allocate nothing per frame.** Keep particles in preallocated typed arrays or a pool, reuse scratch objects, and set `fillStyle` once per batch of shapes in one path. Garbage collected mid-animation shows as a stutter.
- **Never read pixels in the loop.** `getImageData` stalls the pipeline; sample once and cache what you need.
- **Leave trails by fading,** filling the canvas with a translucent ground each frame, rather than clearing it.
- **Use seeded noise for organic motion,** so the composition is the same on every load: simplex noise from a small library with a seeded random source, with coordinates divided by a scale, and several octaves summed (fractal Brownian motion) for detail. A flow field is a grid of angles from that noise, steering particles with some damping.
- **Move a heavy simulation to a Worker** with `canvas.transferControlToOffscreen()` where it is supported, posting size, pointer and visibility changes to it, and fall back to the main thread where it is not. The page stays responsive while the simulation runs.

## Three.js or React Three Fiber

- **Use plain Three.js for a single scene on a site without React,** such as an Astro island, and React Three Fiber when the site already renders with React.
- **Match React Three Fiber to the React major.** R3F 9 with drei 10 needs React 19; R3F 8 with drei 9 runs on React 18. Read the peer ranges of the exact versions before installing (`npm view @react-three/fiber@9 peerDependencies`), because a newer React minor can fall outside them.
- **Default to the WebGL renderer.** `WebGPURenderer`, imported from `three/webgpu`, falls back to WebGL 2 on its own; opt in to it when a shader or compute need calls for it, and `await renderer.init()` before the first frame.

A React Three Fiber scene starts from:

```tsx
<Canvas dpr={[1, 2]} frameloop="demand" camera={{ position: [0, 1.5, 5], fov: 40 }}>
  <Suspense fallback={null}>
    <Product />
    <Environment preset="studio" />
  </Suspense>
</Canvas>
```

- **Keep the `Canvas` in its own component,** away from the page's changing state: a re-render of its parent can remount the scene, losing its state and reloading its assets.
- **Use `frameloop="demand"` when the scene moves only on input** or on a change, and call `invalidate()` when it does; a continuously animated scene uses the default loop and the off-screen pause above.
- **Animate in `useFrame` by mutating refs,** scaled by `delta`, never with `setState`, and reuse vectors and colours created once with `useMemo` instead of creating them per frame.
- **Wrap anything loaded in `<Suspense>`,** with the poster still showing behind it.

## Assets and frame cost

- **Compress models and textures:** glTF with Draco or Meshopt geometry, for example through `gltf-transform`, and a product model around 2 MB compressed. `useGLTF` decodes Draco and Meshopt on its own; preload such a model with `useGLTF.preload(url)`.
- **Prefer WebP textures,** which the default loader reads. Reach for KTX2 only when GPU memory is the measured problem.
- **KTX2 textures need a transcoder the default loader lacks.** Without one, loading fails with "setKTX2Loader must be called before loading KTX2 textures". Give the page one KTX2 loader, created once the first renderer exists and shared by every scene and preload:

  ```tsx
  let ktx2: KTX2Loader | undefined;                  // one per page, shared by every scene
  const withKTX2 = (gl: WebGLRenderer) => (loader: GLTFLoader) => {
    ktx2 ??= new KTX2Loader().setTranscoderPath("/basis/").detectSupport(gl);   // files from three/examples/jsm/libs/basis/
    loader.setKTX2Loader(ktx2);
  };

  function Product() {
    const gl = useThree((state) => state.gl);
    const { scene } = useGLTF("/product.glb", true, true, withKTX2(gl));
    return <primitive object={scene} />;
  }
  ```

  Its small worker pool lives until the page unloads, on purpose, and the next scene reuses it. Do not dispose it when a scene unmounts: a load still in flight starts a new worker after `dispose()`, which leaks the worker the cleanup meant to stop. A preload needs a renderer too, so it runs from inside a canvas, not at module level.
- **Keep draw calls under about 100.** Draw repeated meshes as one instanced mesh (`<Instances>` or `InstancedMesh`), merge static geometry, and check `renderer.info` or `r3f-perf` while you work.
- **Step quality down under load:** `<AdaptiveDpr pixelated />` and `<AdaptiveEvents />` cut the pixel ratio and pointer picking only while the scene reports itself regressed, down to the `performance={{ min: 0.5 }}` set on `<Canvas>`. Moving the camera does not do that by itself: give drei's `<OrbitControls regress />` its `regress` prop, or call `performance.regress()` (from `useThree`) on each move in your own controls. `<PerformanceMonitor>` can drop effects when the frame rate falls. `<Bvh>` keeps pointer picking fast on dense scenes.
- **Glow only what should glow.** With `<Bloom luminanceThreshold={1} />`, only materials pushed above 1, through an emissive colour with `toneMapped={false}`, bloom. Keep the post-processing stack short.
- **Release GPU memory.** React Three Fiber disposes what it created from JSX; dispose textures, geometries, materials and render targets you made yourself, and, in plain Three.js, dispose the renderer on teardown.
- **Handle a lost context.** Listen for `webglcontextlost` on the canvas and show the poster.

## Shader grounds

- **Draw a ground as one full-screen triangle or quad** with a fragment shader, fed `uTime`, `uResolution` and, when it responds to the pointer, a smoothed pointer position.
- **Render soft grounds below full resolution,** at a pixel ratio of 1 or less, and let the browser scale them: the eye does not miss the detail and the GPU saves most of the work.
- **Render a still ground one time,** keep the frame as an image and release the context, as [Scroll and showcases](scroll-and-showcases.md#effect-grounds) says.
