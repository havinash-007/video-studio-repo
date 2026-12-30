---
name: video-skill
description: Turn a rough video idea into a finished MP4. Use when the user gives an idea for a video, reel, ad, promo, product film, kinetic typography, 3D or motion graphics piece.
---

# Video Skill

The user gives an idea. Write the production prompt yourself, then carry it out and deliver a playable MP4. Do not ask the user to write the prompt.

## 1. Idea to prompt

Ask at most one short round of questions, and only when a wrong guess would waste the render (usually the platform, or a missing real price, offer or logo). Otherwise choose and state the choice. Defaults: 10 seconds, 1080x1920 at 30 fps for Reels or Shorts, 1920x1080 for YouTube, web or a pitch.

Write a prompt covering:
- Premise in one line, and the change the viewer sees
- Format: length, size, fps
- Look: palette with hex values, typeface, material, one visual signature
- Beats: a table of time, picture and movement, on-screen words, sound
- Ending: final frame and call to action
- Facts: only claims, prices and names the user supplied; list anything invented

Show it to the user briefly, then continue to the video without waiting, unless they asked to approve it first.

## 2. Choose the engine

| Idea | Engine | Read first |
| --- | --- | --- |
| Most videos: multi-scene, text, images, clips, captions, charts, maps, 3D | Remotion | engines/remotion-best-practices/GUIDE.md |
| Short product film, app launch, chrome or 3D hero, precise UI motion | Motion Design Studio | engines/motion-design-studio/GUIDE.md |
| Remix of the flying CRT televisions and astronaut film | Orbital | engines/orbital/GUIDE.md |

The direction advice in the Motion Design Studio guide (beats, curves, sound, checks) applies to every engine. Do not reuse its sample storefront or Orbital's scene for an unrelated idea: write a new scene.

## 3. Set up

If the workspace is not ready, run `bash scripts/setup.sh <workspace>` from this skill's folder. It creates `motion/`, `orbital/` and `remotion/` and renders a test from each. It needs Node 22+, Python 3, FFmpeg and Chrome.

## 4. Build and check

1. Prototype the hardest two seconds. Look at stills of the hook, the busiest frame and the ending.
2. Render, then look at frames from the finished file and check size, duration and sound with ffprobe.
3. Send the MP4 with one or two lines: what was assumed, and anything invented.

For changes, edit the existing project, not a new one, and export to a new filename.

## Limits to expect in a cloud workspace

- Sites such as remotion.media, Google Fonts and Hugging Face may be blocked. Use fonts from npm (`@fontsource/*`) or `public/fonts`, and synthesize sound effects with NumPy.
- If Remotion's own browser cannot download, setup.sh points it at an installed Chrome.
- Automatic transcription needs a GPU and a model download. Without them, time captions from the user's script.
- These engines animate with code. They do not generate live-action footage. Voiceover, photos and clips come from the user.
- Orbital at full quality is very slow without a GPU. Draft at 360 wide with 2 samples first and time it.
- Remotion is free for individuals and small teams; larger companies need a license. See engines/remotion-best-practices/remotion-license.
