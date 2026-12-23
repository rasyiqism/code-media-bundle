# 3D Video Starter (PlayCanvas)

Code-driven 3D scene (PlayCanvas engine) rendered to frames, then encoded to mp4.

## Run
```bash
npm install
npm run dev
npm run render:frames
npm run render:mp4   # needs ffmpeg
```

Edit `src/main.js`: scene, materials, animation in `renderAtTime(t)`, and `W/H/FPS/DURATION`.
