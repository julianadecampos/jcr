# motion-reels: a Claude skill for tutorial reels

A [Claude skill](https://code.claude.com/docs/en/skills) that turns a topic into a vertical motion-graphics video: an HTML animation, an AI voice, word-by-word captions and an Instagram-ready MP4, plus a cover and a caption.

## Install (Claude Code)
```bash
git clone https://github.com/julianadecampos/jcr.git
mkdir -p ~/.claude/skills && cp -r jcr/skills/motion-reels ~/.claude/skills/
```
Then ask Claude for a reel ("make a 35-second reel explaining X"), or type `/motion-reels`.

## Requirements
Node with Playwright, ffmpeg and Python 3. The voice model downloads on the first run.

## License
The skill's own files are under the MIT license (see `LICENSE`). The voice, font and tools it uses keep their own licenses, listed in `THIRD_PARTY.md`.
