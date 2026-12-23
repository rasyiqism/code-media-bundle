# Video Editing Starter (Editly)

Declarative video editing with Node.js + FFmpeg via Editly (JSON/JS spec style).

## Prereq
- Node.js + npm
- `ffmpeg` and `ffprobe` on PATH

## Setup
```bash
npm install
```

## Run
```bash
# uses edit.spec.json by default
npm run render
```

## Customize
- Edit `edit.spec.json` to change clips, text, duration, audio, and output.
- Put source media in `assets/` and outputs in `out/`.

## Notes
- This template uses `npx editly` so the spec is the main artifact.
- Keep source files untouched.
