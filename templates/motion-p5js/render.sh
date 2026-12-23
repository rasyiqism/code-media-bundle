#!/usr/bin/env bash
set -euo pipefail
# p5.js runs in the browser; frame capture is manual/tool-dependent.
# Suggested workflow:
# 1) Open index.html in a browser and capture frames (or use a browser recorder).
# 2) Encode frames to video:
#    ffmpeg -y -framerate 30 -i frames/frame_%04d.png -pix_fmt yuv420p out.mp4
echo "Open index.html, capture frames, then encode with ffmpeg (see comments in this script)."
