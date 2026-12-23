# Motion Graphic Starter (HyperFrames-style HTML/CSS)

Lightweight code-driven motion graphics using plain HTML/CSS/JS (no React build step).
This is an agent-friendly starter inspired by the HTML/CSS/GSAP workflow.

## Run (preview)
Open `index.html` in a browser, or serve locally:

```bash
python3 -m http.server 4173
# then open http://localhost:4173
```

## Render to MP4 (simple capture path)
1. Record the browser tab (or capture PNG frames with your preferred tool).
2. If you have frames, encode with ffmpeg:

```bash
ffmpeg -y -framerate 30 -i frames/frame_%04d.png -pix_fmt yuv420p out.mp4
```

## Customize
- Edit `index.html` for text/layout/colors/timing.
- Keep `W/H/FPS/DURATION` as top-of-file config values when you adapt it.

## Notes
- This template uses plain CSS animations (no external CDN dependency).
- If you want GSAP/HyperFrames CLI integration, add it after verifying the official package/docs.
