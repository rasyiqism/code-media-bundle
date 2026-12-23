# Motion Starter (p5.js)

Lightweight creative-coding motion.

## Run
Open `index.html` in a browser (or serve locally).

## Render to mp4
Export frames (manually or via a capture tool) to `frames/frame_0001.png...` then:
```bash
ffmpeg -y -framerate 30 -i frames/frame_%04d.png -pix_fmt yuv420p out.mp4
```
