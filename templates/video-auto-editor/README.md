# Footage Auto-Edit Starter (Auto-Editor)

Automatically remove silence/dead air from recordings (talking head, screen recording, podcast video), then optionally render/export.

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
# Basic: auto-cut silence and export mp4
./run.sh input.mp4

# Faster preview export (lower quality), useful for iteration
./run.sh input.mp4 --export premiere
```

## What `run.sh` does
- Runs `auto-editor` on the input file
- Writes output into `out/`
- Keeps source footage untouched

## Useful variants
```bash
# More aggressive silence cutting (tune threshold)
auto-editor input.mp4 --margin 0.2sec --edit audio:threshold=0.04 --output out/input_ae.mp4

# Export timeline for NLE (Premiere/Resolve/FCP depending on format)
auto-editor input.mp4 --export premiere --output out/input_ae.xml
```

Check `auto-editor --help` for the exact options supported by your installed version.
