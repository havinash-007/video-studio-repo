#!/usr/bin/env bash
# Usage: setup.sh <workspace>. Installs the three engines and renders a test from each.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
W="${1:-$PWD/video-studio}"; mkdir -p "$W"; W="$(cd "$W" && pwd)"
for c in node npm python3 ffmpeg ffprobe; do command -v $c >/dev/null || { echo "Missing: $c"; exit 1; }; done
CHROME="${CHROME_PATH:-$(command -v google-chrome || command -v chromium || true)}"

echo "== Motion Design Studio"
[ -d "$W/motion" ] || cp -r "$ROOT/engines/motion-design-studio" "$W/motion"
cd "$W/motion"
if command -v uv >/dev/null; then [ -d .venv ] || uv venv -q --python 3.12 .venv; uv pip install -q -p .venv -r requirements.txt
else [ -d .venv ] || python3 -m venv .venv; .venv/bin/pip install -q -r requirements.txt; fi
.venv/bin/python scripts/render.py --still 1.4 --size 540 --out setup-test.png

echo "== Orbital"
[ -d "$W/orbital" ] || cp -r "$ROOT/engines/orbital/assets" "$W/orbital"
cd "$W/orbital"; npm ci --ignore-scripts --silent
[ -f music.mp3 ] || { ../motion/.venv/bin/python synth.py; ffmpeg -loglevel error -y -i score.wav -b:a 192k music.mp3; }
CHROME_PATH="$CHROME" node render.mjs 360 2 0.33 setup-test-

echo "== Remotion"
cd "$W"
[ -d remotion ] || npx --yes create-video@latest --yes --blank --no-tailwind remotion
cd remotion
npx remotion add @remotion/media @remotion/transitions @remotion/effects @remotion/gif @remotion/captions @remotion/google-fonts @remotion/fonts @remotion/three @remotion/media-utils @remotion/lottie @remotion/zod-types zod @remotion/paths @remotion/layout-utils @remotion/rough-notation @remotion/video-matting @remotion/rive @remotion/player @remotion/motion-blur @remotion/shapes @remotion/noise @remotion/whisper-webgpu @huggingface/transformers mediabunny @mediabunny/server
npm i --silent three @react-three/fiber lottie-web maplibre-gl @turf/turf @fontsource-variable/inter @fontsource/anton
npm i --silent -D @types/three
mkdir -p public/fonts; cp ../orbital/*.ttf public/fonts/; cp ../orbital/score.wav public/
if [ ! -f src/SetupTest.tsx ]; then cp "$ROOT"/templates/*.tsx src/; rm -f src/Composition.tsx; fi
if ! npx remotion browser ensure >/dev/null 2>&1 && ! grep -q setBrowserExecutable remotion.config.ts; then
  B="$(find /opt/pw-browsers "$HOME/.cache/ms-playwright" -type f \( -name chrome-headless-shell -o -name headless_shell \) 2>/dev/null | head -1 || true)"
  B="${B:-$CHROME}"; [ -n "$B" ] || { echo "No Chrome found for Remotion"; exit 1; }
  printf '\nConfig.setBrowserExecutable("%s");\nConfig.setChromiumOpenGlRenderer("swangle");\n' "$B" >> remotion.config.ts
fi
npx remotion render SetupTest out/setup-test.mp4
echo "READY: $W"
