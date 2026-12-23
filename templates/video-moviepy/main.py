from pathlib import Path
from moviepy import ColorClip, TextClip, CompositeVideoClip

# Basic scripted composition starter.
# Swap ColorClip/TextClip with VideoFileClip/ImageClip for real edits.

W, H, FPS, DURATION = 1280, 720, 30, 5
OUT = Path("out/moviepy-demo.mp4")
OUT.parent.mkdir(parents=True, exist_ok=True)

bg = ColorClip(size=(W, H), color=(11, 16, 32), duration=DURATION)
title = (
    TextClip(
        text="MoviePy Starter",
        font_size=72,
        color="white",
        duration=DURATION,
        method="caption",
        size=(W - 200, None),
        text_align="center",
    )
    .with_position("center")
)

video = CompositeVideoClip([bg, title])
video.write_videofile(str(OUT), fps=FPS, codec="libx264", audio=False)
print(f"Wrote {OUT}")
