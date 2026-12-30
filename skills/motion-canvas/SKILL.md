---
name: motion-canvas
description: Develop, animate, preview, and export TypeScript or JavaScript motion graphics using Motion Canvas (@motion-canvas/core and @motion-canvas/2d). Use for Motion Canvas scenes, timeline animation, signals, generator-based sequencing, camera motion, transitions, animated diagrams, and video exports.
---

# Motion Canvas

Use the official [Motion Canvas documentation](https://motioncanvas.io/docs/quickstart) and [upstream source](https://github.com/motion-canvas/motion-canvas) to resolve version-specific APIs.

## Project setup

- For an existing project, inspect its package.json, vite.config, project entrypoint, scene files, and scene metadata. Keep compatible Motion Canvas package versions and existing exports.
- For a new project, scaffold with `npm init @motion-canvas@latest`. Choose TypeScript and the required exporter. Install dependencies and start the editor using the generated package scripts (normally `npm start`). The editor defaults to port 9000.
- Keep the project's `makeProject` entrypoint and import scene files with the `?scene` suffix.

## Scene authoring

Use Motion Canvas JSX in `.tsx` scene files, a generator function, and references to animate signals.

```tsx
import {Circle, makeScene2D} from '@motion-canvas/2d';
import {all, createRef, easeInOutCubic, waitFor} from '@motion-canvas/core';

export default makeScene2D(function* (view) {
  const circle = createRef<Circle>();

  view.add(
    <Circle ref={circle} size={140} x={-280} fill={'#dbeafe'} />,
  );

  yield* all(
    circle().position.x(280, 1, easeInOutCubic),
    circle().fill('#60a5fa', 1),
  );
  yield* waitFor(0.3);
});
```

- Animate signal values through their tween methods with `yield*`. Use `all` for concurrent tweens, `chain` for sequencing and `waitFor` for intentional holds.
- Use reactive callbacks for derived signals and layout nodes for coordinated geometry. Motion Canvas JSX is its own scene graph.
- Plan the composition, timings, focal points, legibility, and transitions against the user's brief. Keep fonts and assets available locally.
- Use named time events such as `waitUntil` when editing against a timeline. Preserve scene metadata when it controls timing.

## Preview and delivery

- Run the project's type check and build commands. Preview the scenes in the Motion Canvas editor and inspect representative frames, transitions, sizing, and pacing.
- Export through the editor or the project's supported render automation. The built-in exporter produces an image sequence. For direct video export, use `@motion-canvas/ffmpeg` and configure its Vite plugin alongside the Motion Canvas plugin.
- Match the requested resolution, frame rate, duration and audio. Verify the final video with playback or ffprobe, and provide editable project source with the export when requested.

## Official references

- [Quickstart](https://motioncanvas.io/docs/quickstart)
- [Tweening](https://motioncanvas.io/docs/tweening)
- [Signals](https://motioncanvas.io/docs/signals)
- [Flow control](https://motioncanvas.io/docs/flow)
- [Rendering](https://motioncanvas.io/docs/rendering)
- [Video export](https://motioncanvas.io/docs/rendering/video)
