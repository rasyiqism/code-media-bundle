# Footage Editing Starter (FFmpeg)

Code-driven editing for existing video/audio files (cut, concat, resize, subtitle burn, audio mux).

## Prereq
- `ffmpeg` and `ffprobe`

## Files
- `edit.sh` — example pipeline (trim -> normalize size -> add audio optional)
- `concat.txt` — concat list example

## Common commands

```bash
# 1) Trim a clip
ffmpeg -y -i input.mp4 -ss 00:00:03 -to 00:00:15 -c copy out/trim.mp4

# 2) Resize to 9:16 (1080x1920) with padding
ffmpeg -y -i input.mp4 -vf "scale=1080:1920:force_original_aspect_ratio=decrease,pad=1080:1920:(ow-iw)/2:(oh-ih)/2" -c:v libx264 -crf 18 -preset medium -c:a aac out/vertical.mp4

# 3) Burn subtitles (SRT)
ffmpeg -y -i input.mp4 -vf "subtitles=subs.srt" -c:v libx264 -crf 18 -preset medium -c:a aac out/subtitled.mp4

# 4) Concatenate clips (same codec/size recommended)
ffmpeg -y -f concat -safe 0 -i concat.txt -c copy out/merged.mp4
```

## Run example script
```bash
mkdir -p out
bash ./edit.sh input.mp4
```

Keep source footage untouched; write results to `out/`.
