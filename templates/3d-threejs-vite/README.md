# 3D Video Starter (Three.js, light/fast)

Code-driven 3D scene rendered to frames, then encoded to mp4.

## Run
```bash
npm install
npm run dev            # preview
npm run render:frames  # outputs frames/frame_####.png
npm run render:mp4     # outputs out.mp4 (needs ffmpeg)
```

Edit `src/main.js`: scene objects, animation in `renderAtTime(t)`, and `W/H/FPS/DURATION`.
