# Motion Graphic Starter (Manim)

Python-based explainer/math motion graphics (CLI render).

## Setup
```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
# Manim also needs ffmpeg (and optional LaTeX for Tex)
```

## Render
```bash
manim -ql main.py MainScene   # fast preview
manim -pqh main.py MainScene  # high quality
```

Edit `main.py` to change scenes/animations.
