# Code Media Bundle (boilerplate)

Bundled starter kit for code-driven creative projects (motion graphics, 3D video, games). Includes a decision skill, a full tool catalog, a PC-spec detector, and starter templates.

## Includes
- `SKILL.md` — workflow for AI: detect PC specs, ask minimal questions, auto-pick stack, scaffold template.
- `skills/code-media-bundle/SKILL.md` — format folder Agent Skill (symlink) agar bisa dipasang/di-scan sebagai skill folder.
- `TOOLS.md` — **complete tool options** (motion/3D video/footage editing/game/assets/AI-agent integrations/cloud APIs/support) + link repo/source resmi tiap tool.
- `scripts/detect_specs.sh` / `scripts/detect_specs.ps1` — detects OS/CPU/RAM/GPU + tools + auto recommendation (tier).
- `scripts/new-project.sh` — copy template into a new project.
- `scripts/smoke_check.sh` — quick local sanity check (no dependency install/network).
- `scripts/ffmpeg/` — encode/resize/add-audio/slideshow presets.
- `templates/motion-remotion/` — motion graphic (Remotion).
- `templates/motion-manim/` — motion/explainer math (Manim).
- `templates/motion-motion-canvas/` — motion diagrams (Motion Canvas).
- `templates/motion-hyperframes/` — lightweight HTML/CSS motion starter (HyperFrames-style).
- `templates/motion-p5js/` — creative coding motion (p5.js).
- `templates/3d-threejs-vite/` — 3D video ringan (Three.js).
- `templates/3d-babylon-vite/` — 3D video (Babylon.js).
- `templates/3d-playcanvas-vite/` — 3D video (PlayCanvas).
- `templates/3d-r3f-remotion/` — 3D video timeline (R3F + Remotion).
- `templates/3d-video-blender/` — cinematic 3D (Blender headless bpy).
- `templates/footage-ffmpeg/` — edit footage/clip existing (FFmpeg).
- `templates/video-editly/` — declarative video editing (Node.js + FFmpeg).
- `templates/video-moviepy/` — scripted editing/compositing (Python).
- `templates/video-auto-editor/` — auto-cut silence/dead air (Auto-Editor).
- `templates/video-captions/` — transcribe + burn subtitles/captions (Whisper + FFmpeg).
- `templates/2d-game-phaser/` — 2D game (Phaser).
- `templates/2d-game-godot/` — 2D game (Godot 4).
- `templates/3d-game-threejs/` — 3D game starter (Three.js FPS-style).
- `templates/3d-game-babylon/` — 3D game starter (Babylon.js).
- `templates/3d-game-godot/` — 3D game starter (Godot 4).
- `templates/3d-asset-geomeshi/` — procedural 3D assets (GeoMeshy, CPU-only).

## How AI should use this
1. Run spec detection:
   ```bash
   bash ./scripts/detect_specs.sh
   ```
2. Ask goal (motion graphic / 3D video / game) + any hard constraints.
3. Pick automatically from `SKILL.md` rules + `TOOLS.md` (or give 1 recommended + 1 lightweight alternative).
4. **Siapkan/install tool yang dibutuhkan** untuk pilihan user (sesuai OS/spek), lalu install dependency project. Untuk install sistem (`sudo`/aplikasi besar), minta konfirmasi dulu kecuali user sudah minta setup otomatis penuh.
5. Setelah user memilih tool, jalankan scaffold:
   ```bash
   bash ./scripts/new-project.sh <template-name> [new-project-dir] --goal "tujuan"
   ```
   Ini otomatis menyimpan preferensi pilihan user (`project.media.json` di dalam project + `.code-media-bundle/preferences.json`) dan membuat folder project (`assets/`, `out/`, `frames/`/`input/` sesuai template). Jika `new-project-dir` tidak diisi, project dibuat rapi di folder `projects/` **di lokasi kerja saat ini** (mis. kalau kamu jalanin dari `/media/.../VIDEOKU`, maka project dibuat di `/media/.../VIDEOKU/projects/...`). Bisa dioverride dengan `CODE_MEDIA_PROJECTS_DIR`.

## Quick check
```bash
bash ./scripts/smoke_check.sh
```


## Quick pick
- Low-spec PC + 3D video: **Three.js** (`templates/3d-threejs-vite`, 720p/30fps)
- Web 3D lebih lengkap: **Babylon.js** (`templates/3d-babylon-vite`) / **PlayCanvas** (`templates/3d-playcanvas-vite`) / **R3F+Remotion** (`templates/3d-r3f-remotion`)
- Motion graphic: **Remotion** / **Motion Canvas** / **HTML/CSS (HyperFrames-style)** / **Manim** / **p5.js** (pilih sesuai stack & spek)
- Edit footage existing: **FFmpeg** (`templates/footage-ffmpeg`) / **Editly** (`templates/video-editly`) / **MoviePy** (`templates/video-moviepy`) / **Auto-Editor** (`templates/video-auto-editor`) / **Captions** (`templates/video-captions`)
- Cinematic 3D (mid-spec): **Blender headless Eevee** (`templates/3d-video-blender`)
- 2D game: **Phaser** (`templates/2d-game-phaser`) atau **Godot 2D** (`templates/2d-game-godot`)
- 3D game (low-mid): **Three.js** (`templates/3d-game-threejs`) / **Babylon.js** (`templates/3d-game-babylon`) / **Godot 4** (`templates/3d-game-godot`)
- Aset 3D prosedural (CPU-only): **GeoMeshy** (`templates/3d-asset-geomeshi`)

## Use a template
```bash
cp -r templates/3d-threejs-vite my-video
cd my-video
npm install
npm run dev
```
