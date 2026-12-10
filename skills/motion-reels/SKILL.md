---
name: motion-reels
description: Make vertical motion-graphics tutorial reels (1080x1920 MP4 with AI narration and captions) from HTML. Use when someone wants an Instagram Reel, TikTok or Short explaining a tool or idea.
---

# Motion reels

Turn a topic into a finished vertical video: an HTML page animated by `window.render(t)`, an AI voice, word-by-word captions, rendered frame by frame and exported with Instagram-safe settings. A cover image and a caption ship with every video.

## What you need
- Node with Playwright and Chromium, ffmpeg, Python 3.
- The first run installs the Kokoro voice (`kokoro-onnx`) into `~/.cache/motion-reels`. Set `TTS_ENV` and `TTS_MODEL` to use other folders.

## Workflow
Two approvals: the script first, then the finished video. Nothing is published without the person approving the exact final version.

1. **Research.** Check every feature, button name, plan and price against the product's official docs. If you can't confirm something, leave it out or say it's unconfirmed. Never invent UI labels; if you translate one from a screenshot in another language, say so.
2. **Script.** Write `narration.json`: one entry per scene, with `id`, the spoken `text` and `caps`. `caps` splits the line into caption chunks with `|`; keep each chunk at about 24 characters or fewer and mark one word per chunk as `**bold**`. Aim for 30 to 40 seconds.
3. **Approve the script** before you build anything.
4. **Build.** Copy `template/` into a new folder and edit `reel.html`. Give each narration id a card with `id="sc-<id>"`, or write your own scenes with the same helpers.
5. **Render.** Run `bash scripts/make-reel.sh <folder>`. It writes `narration.wav` and `timing.js`, renders the frames and exports `reel-instagram.mp4`.
6. **Check.**
   - Run `node scripts/stills.js <folder>/reel.html <outdir> 0 5 10 …` and look at the frames.
   - Run `node scripts/gaps.js <folder>/reel.html ".card"`. It lists frames where nothing is clearly on screen. Dips of one or two frames between scenes are fine.
7. **Ship.** Deliver the video, a 1080x1920 `cover.png` (check that it still reads when cropped to 1080x1440), and `caption.txt`.

## Rules that matter
- **Frame 0 carries the hook.** Most viewers decide within the first second. Show the problem or the payoff fully at t=0, with no fade from an empty screen, and put the first caption up at frame 0.
- **The screen is never empty.** Scenes crossfade: the next one starts about 0.16s before the previous one ends.
- **Safe area.** Keep content between y=260 and y=1500. Captions sit at y=1225.
- **Recreated screens are labelled** "Illustrative screens". Never put real personal or work data on screen; rebuild the UI with generic content instead.
- **Captions.** Short lines, one bold word each, white space around them.
- **Honest captions.** State who the feature is for (plans, countries), mark personal experience as such, and add "Full disclosure" when you pay for one of the tools you compare.
- **Rebuilding.** To change only the visuals without new narration, rename `narration.json` before running `make-reel.sh`, then rename it back.

## Files
- `scripts/make-reel.sh`: narration → render → Instagram export (H.264 High 4.1, 30fps, AAC 48 kHz stereo).
- `scripts/narrate.py`: Kokoro voice (60% af_heart + 40% af_kore). Writes `narration.wav` and `timing.js`.
- `scripts/render.js`, `scripts/stills.js`, `scripts/gaps.js`: render, preview frames and empty-frame check.
- `template/`: starter `reel.html` and `narration.json`.
- `references/visual-system.md`: colours, type and layout.
