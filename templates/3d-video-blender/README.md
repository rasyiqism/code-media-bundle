# 3D Video Starter (Blender headless, cinematic-capable)

Full 3D animation power, driven by Python script (no GUI).

## Requirements
- `blender` in PATH
- `ffmpeg` in PATH

## Run
```bash
./render.sh ./frames 24 120
# or manual:
blender -b -P scene.py -- --out ./frames --fps 24 --frames 120
ffmpeg -y -framerate 24 -i ./frames/frame_%04d.png -pix_fmt yuv420p out.mp4
```

Edit `scene.py` to change objects, materials, camera, and keyframes.
