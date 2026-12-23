# Video Editing Starter (MoviePy)

Scripted video editing/compositing in Python.

## Prereq
- Python 3.10+
- `ffmpeg`

## Setup
```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

## Run
```bash
python main.py
```

This renders a simple generated clip to `out/moviepy-demo.mp4`.
Replace the generated clip with `VideoFileClip(...)` for real footage edits.

## Notes
- Keep source assets in `assets/`.
- MoviePy is convenient; for heavy batch transforms prefer raw ffmpeg.
