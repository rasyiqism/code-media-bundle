# Caption / Subtitle Starter (Whisper + FFmpeg)

Workflow for generating subtitles from a video and burning them into an MP4.

This template is designed for AI coding agents: explicit commands, deterministic outputs, no source overwrite.

## Prereq
- `ffmpeg`
- Python 3.10+ (for Whisper-based transcription)
- Optional: GPU for faster Whisper transcription

## Option A (recommended): Python Whisper
```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt

# 1) Generate SRT
./transcribe_whisper.sh input.mp4 out/input.srt

# 2) Burn subtitles into video
./burn_subtitles.sh input.mp4 out/input.srt out/input_captioned.mp4
```

## Option B: whisper.cpp (local/CPU-friendly alternative)
If you already use `whisper.cpp`, generate an `.srt` then run:
```bash
./burn_subtitles.sh input.mp4 out/input.srt out/input_captioned.mp4
```

## Notes
- Keep source media in `assets/` or pass an absolute path.
- Review/edit the `.srt` before burning for best quality.
- For vertical video, use the same burn script; adjust font size in `burn_subtitles.sh` if needed.
