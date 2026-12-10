#!/usr/bin/env bash
# Builds a finished, Instagram-ready reel from a reel folder.
# The folder needs: reel.html (+ timing.js) and, for narration, narration.json.
#
#   reels/tools/make-reel.sh reels/005-something
#
# Steps: narration (Kokoro) -> silent render (Playwright) -> mux at Instagram settings.
set -euo pipefail
DIR="${1:?usage: make-reel.sh <reel folder>}"
HERE="$(cd "$(dirname "$0")" && pwd)"
TTS_ENV="${TTS_ENV:-$HOME/.cache/reels/ttsenv}"
TTS_MODEL="${TTS_MODEL:-$HOME/.cache/reels/ttsmodel}"

setup_tts() {
  if [ ! -x "$TTS_ENV/bin/python" ]; then
    python3 -m venv "$TTS_ENV" && "$TTS_ENV/bin/pip" install -q kokoro-onnx soundfile
  fi
  if [ ! -f "$TTS_MODEL/kokoro-v1.0.onnx" ]; then
    mkdir -p "$TTS_MODEL"
    base=https://github.com/thewh1teagle/kokoro-onnx/releases/download/model-files-v1.0
    curl -sSL -o "$TTS_MODEL/kokoro-v1.0.onnx" "$base/kokoro-v1.0.onnx"
    curl -sSL -o "$TTS_MODEL/voices-v1.0.bin" "$base/voices-v1.0.bin"
  fi
}

if [ -f "$DIR/narration.json" ]; then
  setup_tts
  (cd "$HERE" && "$TTS_ENV/bin/python" -I narrate.py "$TTS_MODEL" "$OLDPWD/$DIR/narration.json" \
     "$OLDPWD/$DIR/narration.wav" "$OLDPWD/$DIR/timing.js")
fi

node "$HERE/render.js" "$DIR/reel.html" "$DIR/silent.mp4" 30

# Instagram-safe export: H.264 High 4.1, 30fps CFR, 2s GOP, AAC-LC 48 kHz stereo.
# (24 kHz mono audio made an upload hang at 19.7%; this fixed it.)
AUDIO=()
[ -f "$DIR/narration.wav" ] && AUDIO=(-i "$DIR/narration.wav")
ffmpeg -v error -y -i "$DIR/silent.mp4" "${AUDIO[@]}" \
  -c:v libx264 -profile:v high -level:v 4.1 -pix_fmt yuv420p -r 30 -g 60 -keyint_min 60 -sc_threshold 0 \
  -b:v 6M -maxrate 8M -bufsize 12M -colorspace bt709 -color_primaries bt709 -color_trc bt709 \
  $( [ ${#AUDIO[@]} -gt 0 ] && echo "-af aresample=48000 -c:a aac -profile:a aac_low -ar 48000 -ac 2 -b:a 128k -shortest" ) \
  -movflags +faststart "$DIR/reel-instagram.mp4"
rm -f "$DIR/silent.mp4"
echo "done: $DIR/reel-instagram.mp4"
