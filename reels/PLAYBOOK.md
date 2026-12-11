# @freeaitutorials: production playbook

Everything we learned making the first reel. Read this before making the next one.

## 1. The account

- **Handle:** @freeaitutorials (was @daily.corporate.life).
- **Spirit:** the millennial "read the tutorial, share everything for free" internet. Knowledge is like a candle: lighting someone else's doesn't dim yours.
- **Motto:** "coisas que eu ensino" (things I teach). Teaching-led, basic to complex: AI at work, Claude, Jira, corporate life.
- **Language:** content in **English**. Conversation with Juliana in Portuguese.
- **Goal:** grow and monetize inside Instagram. Instagram-native actions only.

### Hard rules
- **Nothing ugly.** Quality bar is absolute.
- **Nothing publishes without her approval** of the exact final version: script, video, caption.
- **No names, no employer, no job references.** Not on screen, not in captions, not in the bio.
- **No "comment WORD to get it in your DM".** Give the knowledge in full, for free. Engagement comes from saves and shares.
- **Motion graphics, not animated characters.** Lip-sync dialogue failed before. Don't retry it.
- **No invented facts.** Check every feature, button name, number and price in official docs first. Say "beta" or "rolling out" when the docs say so. Be honest about what is paid.
- **No Claude logo / fake official UI.** Use generic icons, so the page never looks like official Anthropic content.
- **Her voice is not used** (anonymity). Narration is synthetic.

## 2. Visual system

Built from the @automance_ reference ("66 art styles", ~28.3k saves, 9.9k shares).

| Element | Spec |
|---|---|
| Background | Light gray radial gradient: `#FAFAFA` center → `#F0F0F0` → `#E3E3E3` edges |
| Cards | White, radius 36px, long soft shadow `0 40px 90px rgba(0,0,0,.09), 0 6px 18px rgba(0,0,0,.05)` |
| Ink / muted | `#141217` / `#7a7680` |
| Accent (one per frame) | Purple `#820AD1`, lilac surface `#F1E8FA` |
| Success | Green `#2E9E5B` on `#E3F4EA` (check badges) |
| Type | Inter (headings 800, body 400/500). Code: DejaVu Sans Mono |
| Canvas | 1080×1920, 30 fps |
| Safe area | Keep content between y≈260 and y≈1500. Right edge below y≈800 is covered by IG buttons |

### Motion grammar (what makes it look like the reference)
- **Node + wire:** small icon tile, thin black line down to a card.
- **UI cards that act:** prompt box typing with a cursor and a send-button pulse; checklists filling one row at a time; code typed line by line; terminal command typed.
- **Rolling captions:** 2–4 words per chunk, one line, lower third (y≈1225), words blur-in one by one, one **bold** key word per chunk. Chunks are hand-split with `|` so phrases never break badly.
- **Big-number moment:** a huge number (e.g. "30") over the dimmed scene.
- **Numbered steps:** purple pill `01`, `02`… above each step card.
- **The last frame is the saveable one:** a recap card ("What you need") that stays on screen until the end, plus the handle.
- **Scene hand-off:** quick (~0.3s), never an empty frame, never two headlines overlapping. Use `live()` in reel 004 as the template.

## 3. Narration

- **Engine:** Kokoro (open-source TTS) via `kokoro-onnx`, runs locally. Model files come from GitHub releases (Hugging Face is blocked in this environment).
- **Voice (approved):** blend **60% `af_heart` + 40% `af_kore`** = "Heart, a bit deeper". Speed 1.0, `en-us`.
- Write narration in `narration.json`: one entry per line, with `text` (spoken) and `caps` (on-screen chunks split with `|`, `**bold**` key word).
- Spell tricky words phonetically in `text` only (e.g. `f f m peg`), keep the real spelling in `caps`.
- `narrate.py` trims silences and writes `timing.js` (start/end of each line). The animation reads `window.TIMING`, so **visuals follow the voice**.
- No music in the file. Juliana adds trending audio in the Instagram app if she wants.

## 4. Pipeline

```
reels/NNN-slug/
  narration.json   # script (spoken + captions)
  reel.html        # animation: window.render(t) draws frame t
  timing.js        # generated from narration
  caption.txt      # Instagram caption
```

One command builds everything and exports an Instagram-safe file:

```
reels/tools/make-reel.sh reels/NNN-slug     # -> reels/NNN-slug/reel-instagram.mp4
```

- `tools/render.js`: headless Chromium screenshots every frame → ffmpeg.
- `tools/stills.js reel.html <outdir> t1 t2…`: grab stills to review layout.
- `tools/gaps.js reel.html`: reports the emptiest moment (catch blank frames).
- **Export settings matter:** H.264 High 4.1, yuv420p, 30 fps CFR, 2s GOP, AAC-LC **48 kHz stereo**. The first upload hung at 19.7% with 24 kHz mono audio; re-encoding fixed it.

### QA checklist before sending a draft
1. Stills at every scene: nothing outside the safe area, no orphan words, no overlaps.
2. Frames at every scene boundary: no empty frames, no muddy double-exposure.
3. Captions in sync with the voice; one bold word per chunk.
4. Every claim checked against a source; paid/beta stated honestly.
5. Export is `reel-instagram.mp4` (48 kHz stereo).

## 5. Caption + hashtags

- **Formula:** hook line → "Here's the whole recipe, free:" → numbered steps → honest cost line → "Save this…" → 🤖 → 3–5 hashtags.
- Put real keywords in the text (Instagram search reads captions); that matters more than hashtags.
- **Hashtags:** 3–5 specific ones. Avoid giant generic tags (#ai, #viral). Believed limit: 5 per post (not confirmed).
- **Cover:** every reel gets its own `cover.html` → `cover.png` (1080×1920), template in `004-how-this-was-made/cover.html`:
  "FREE TUTORIAL" lilac pill, 2-line title with one purple word, muted subline, 3–4 tilted floating cards from the reel, handle at the bottom.
  Keep everything important inside the centered 1080×1440 band (y 240–1680): the profile grid crops the cover there.
  Render with `node reels/tools/stills.js <reel>/cover.html <outdir> 0`.

## 6. Brand assets

- `brand/avatar-D.png`: profile picture, the candle (recommended). A = flame (looks like Tinder), B = `</>` (generic), C = flame in a tile (too small in feed).

## 7. What failed (don't repeat)

- Portuguese jargon reel (`001`): off-brief.
- Dark `#0D0D10` + orange + cyan "Code-Drawn" batch, Manim pipeline, DejaVu headings: "horrível".
- Promising a DM guide that didn't exist.
- Animated dialogue / lip-sync characters.
- Treating "Project coordinator" as a prompt workflow: it is a real product feature. Always read the docs first.
- Auto-chunked captions (broke phrases like "between" / "on."): hand-split instead.

## 8. Content queue

1. ✅ How this video was made (`004`): posted.
2. **Claude Projects (Chat / Cowork) with the coordinator.** Juliana says this is the Chat/Cowork version, not the Claude Code one, and it changed recently. Re-read the docs fresh, use her desktop screenshots (not on mobile). Notes from the Claude Code docs are in `research/project-coordinator.md`, for contrast only.
3. More to come: AI at work, Jira, corporate life, basic → complex.

## 9. Open items

- Confirm Kokoro's license before naming it as "open-source" again.
- Pushing to GitHub is blocked in these sessions. Download finished files.


## Retention rules (from Instagram data, 10 Dec 2026)
- Average watch time was ~3s and skip rate 72–91%: the first second decides everything.
- Frame 0 must already show the payoff or the problem, fully visible. No fade-in from an empty screen; the first caption is on screen at frame 0.
- Captions close with 🤖 (replaced the candle on 10 Dec 2026: nobody understood it).
- Questions at the end got 0 comments so far; prefer short, easy-to-answer questions.

### Update (11 Dec 2026): visible is not enough
- Reel 014 (Skills) showed its hook at frame 0 and still averaged 1s (95.7% skip). Small UI text does not stop a scroll.
- Frame 0 = a giant headline (cover-size, ~120px, max 2 lines) with the promise or payoff, plus motion in the first 0.3s.
- The first spoken words carry the stake (money, a brand name, a result). Context comes after.
- Best performers so far: brand comparison (Claude vs ChatGPT, 10s avg), money (study apps, most interactions), behind-the-scenes (most views).
