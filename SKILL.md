---
name: code-media-bundle
description: Boilerplate chooser and starter kit for building motion graphics, 3D videos, and games with code. Use when a user wants to start a code-driven creative project but is unsure which stack to pick (Three.js, Remotion, Blender headless/bpy, Phaser, Godot, Unreal, etc.), needs a project scaffold, or asks for a "bundle/boilerplate" for motion graphics, 3D animation video, or 2D/3D game development. Includes PC-spec-based recommendation flow and complete tool options.
---

# Code Media Bundle

Pick the lightest stack that matches the output **and the user's PC specs**, then copy a starter template.

## Workflow (follow this)

### 1) Gather goal (ask max 2-3 questions)
Ask only what's missing:
- **Output?** motion graphic (from scratch) / edit existing footage / 3D video / 2D game / 3D game / 3D asset only
- **Style/complexity?** simple motion-product / explainer / cinematic-character / photoreal / interactive / cut-merge-resize-subtitle
- **Constraints?** must be headless CLI? must avoid Blender? target platform (web/desktop/mobile)? duration & resolution/fps? input footage format?

### 2) Detect PC specs (auto, then confirm if needed)
Run the bundled script when shell access is available:
```bash
bash ./scripts/detect_specs.sh        # Linux/macOS
powershell -ExecutionPolicy Bypass -File .\scripts\detect_specs.ps1  # Windows
```
If it can't run or results are incomplete, ask the user to provide:
- OS (Win/macOS/Linux)
- RAM (GB)
- CPU (cores/model)
- GPU (model/VRAM; or "integrated/none")
- Disk free space
- Installed tools: `node/npm`, `python3`, `ffmpeg`, `blender`, `godot`, etc.

### 3) Select stack automatically using rules
Use `TOOLS.md` for the full catalog. Apply these defaults:

**Spec tiers (rough)**
- **Low:** <=8GB RAM or integrated/old GPU, no discrete GPU, limited disk
- **Mid:** 16GB RAM, modern iGPU or 4-6GB dGPU
- **High:** 32GB+ RAM, 8GB+ dGPU (good for Unreal/Cycles)

**Selection rules**
- Motion graphic (2D/typography/UI):
  - Default: **Remotion** (`templates/motion-remotion`) if Node available.
  - If Python-first / math explainer: **Manim** (`templates/motion-manim`).
  - Diagram/explainer with editor: **Motion Canvas** (`templates/motion-motion-canvas`).
  - Lightweight HTML/CSS/JS (no React build): **HyperFrames-style** (`templates/motion-hyperframes`).
  - Very low-spec / quick: **p5.js** (`templates/motion-p5js`) or FFmpeg slideshow (`scripts/ffmpeg/slideshow.sh`).
- 3D video (product/logo/simple scene, code-first):
  - Default / Low-Mid: **Three.js + Vite frame render** (`templates/3d-threejs-vite`) (**lightest/fastest**).
  - Want more built-in engine features (PBR/inspector/physics/camera tools): **Babylon.js** (`templates/3d-babylon-vite`).
  - Want engine-style component/entity workflow: **PlayCanvas** (`templates/3d-playcanvas-vite`).
  - Want declarative timeline: **R3F + Remotion** (`templates/3d-r3f-remotion`) (Mid).
- 3D video (cinematic/character/real 3D pipeline):
  - Mid: **Blender headless bpy + Eevee** (`templates/3d-video-blender`).
  - High + photoreal: **Blender Cycles** or **Unreal Engine (Movie Render Queue)** (only if already installed / user accepts heavy setup).
  - If user says "no Blender": use Three.js/Babylon/PlayCanvas for simple; be explicit there is no full headless Blender replacement for end-to-end cinematic animation.
- Edit existing footage (cut/merge/resize/subtitle/audio):
  - Default: **FFmpeg** (`templates/footage-ffmpeg`) for deterministic CLI edits.
  - Scripted compositions/templates: **Editly** (`templates/video-editly`, Node) or **MoviePy** (`templates/video-moviepy`, Python).
  - Auto-cut silence/dead air: **Auto-Editor** (`templates/video-auto-editor`).
  - Captions/subtitles: **Whisper + FFmpeg** (`templates/video-captions`) for transcribe + burn SRT.
- 2D game:
  - Default web: **Phaser + Vite** (`templates/2d-game-phaser`) (low-spec friendly).
  - Need editor/desktop export: **Godot 4 2D** (`templates/2d-game-godot`).
- 3D game:
  - Low-Mid / web/code-first: **Three.js** (`templates/3d-game-threejs`), **Babylon.js** (`templates/3d-game-babylon`), or **PlayCanvas** (`templates/3d-playcanvas-vite`) (add game loop/input/physics).
  - Low-Mid / engine editor: **Godot 4** (`templates/3d-game-godot`).
  - High/fidelity: **Unreal/Unity** (only when specs & install allow).
- 3D asset only (no animation/game): **GeoMeshy** (`templates/3d-asset-geomeshi`) for procedural scene assets (CPU-only), **Sculta/OpenSCAD/CadQuery/build123d** for CAD/parts, **Blender** for artistic DCC.

**Auto-pick behavior**
- If the user asks to "pilihkan otomatis / choose for me": pick the best default from rules, state assumptions, and proceed.
- If specs are borderline or tradeoffs matter: give 2 options (Recommended + Lightweight alternative) and ask 1 question.
- After the user chooses (or after auto-pick), **prepare/install prerequisites for the chosen stack** based on detected OS, then install project dependencies and run.
- **Safety default:** before running installs, state what will be installed and ask for confirmation when the command needs `sudo`, installs large apps (Blender/Godot/Unreal/Unity), or may change system packages. If the user already asked for fully automatic setup, proceed without an extra confirmation.
- Prefer package managers already present; use `sudo` only when required for system packages.

### 4) Install prerequisites (automatic, based on chosen stack)
Detect OS and install missing tools automatically. Examples:

- Linux (Debian/Ubuntu/elementary): `sudo apt-get update && sudo apt-get install -y ffmpeg python3 python3-pip python3-venv blender`
- macOS (Homebrew): `brew install ffmpeg node python blender godot`
- Windows (winget): `winget install Gyan.FFmpeg OpenJS.NodeJS Python.Python.3 BlenderFoundation.Blender GodotEngine.GodotEngine`

Node/tooling notes:
- If `node/npm` missing, install Node LTS via OS package manager (or nvm/fnm when appropriate).
- Rust tools (GeoMeshy/Sculta/Bevy): install via rustup (`curl https://sh.rustup.rs -sSf | sh -s -- -y`), then `source ~/.cargo/env`.
- Godot/Unreal/Unity: prefer official installers if not in package manager; Unreal/Unity are large (only when user picked them).
- AI agent integrations (optional): verify official docs first. Examples: `npx skills add remotion-dev/skills`, `npx skills add heygen-com/hyperframes`, or MCP setup like `uvx --from kinocut==2.4.0 kino --mcp` (only when user wants agent-skill/MCP workflow).

Project deps (auto):
- Node templates: `npm install` (then `npm run dev` / `npm run render` as needed)
- Manim: `python3 -m venv .venv && . .venv/bin/activate && pip install -r requirements.txt`
- GeoMeshy: `git clone` repo (if missing) and `cargo run --locked -p geomeshy-cli --bin geomeshy -- ...`

### 5) Scaffold and run
1. Copy using helper (preferred) or manual copy:
   ```bash
   bash ./scripts/new-project.sh <template-name> <new-project-dir>
   ```
2. Read the template `README.md`, install deps, run dev/render.
3. Keep first version small (one scene / one shot / one mechanic), then iterate.
4. For video: confirm fixed fps/resolution and a working `mp4` output (frames -> ffmpeg). Use `scripts/ffmpeg/*` presets for encode/resize/audio/slideshow.

## Templates

- `templates/motion-remotion/` — React/Remotion motion graphic. `npm run render` -> `out/video.mp4`
- `templates/motion-manim/` — Manim (Python) explainer/math motion graphic.
- `templates/motion-motion-canvas/` — Motion Canvas editor+code animation.
- `templates/motion-hyperframes/` — lightweight HTML/CSS motion starter (HyperFrames-style), no React build.
- `templates/motion-p5js/` — lightweight p5.js creative coding motion.
- `templates/3d-threejs-vite/` — Vite + Three.js scene + `render.mjs` (Puppeteer frames) + ffmpeg. **Lightest 3D video path**.
- `templates/3d-babylon-vite/` — Vite + Babylon.js scene + headless frame render + ffmpeg.
- `templates/3d-playcanvas-vite/` — Vite + PlayCanvas engine scene + headless frame render + ffmpeg.
- `templates/3d-r3f-remotion/` — React Three Fiber + Remotion 3D video timeline.
- `templates/3d-video-blender/` — `scene.py` animated scene, `render.sh` runs Blender headless + ffmpeg.
- `templates/footage-ffmpeg/` — FFmpeg starter for trimming/concat/resize/subtitle/audio on existing footage.
- `templates/video-editly/` — declarative JSON edit spec (Node.js + FFmpeg) for composing clips.
- `templates/video-moviepy/` — Python scripted editing/compositing starter.
- `templates/video-auto-editor/` — auto-cut silence/dead air for recordings.
- `templates/video-captions/` — transcribe audio to SRT (Whisper) and burn captions with FFmpeg.
- `templates/2d-game-phaser/` — Vite + Phaser minimal playable 2D scene.
- `templates/2d-game-godot/` — Godot 4 minimal 2D scene.
- `templates/3d-game-threejs/` — Three.js FPS-style 3D game starter (WASD/mouse/jump, GLTF hook).
- `templates/3d-game-babylon/` — Babylon.js 3D game starter (WASD/mouse, GLTF hook).
- `templates/3d-game-godot/` — Godot 4 minimal 3D scene (movable player).
- `templates/3d-asset-geomeshi/` — GeoMeshy procedural 3D asset workflow (CPU-only).

## Full tool options
Read `TOOLS.md` for the complete catalog (motion/3D video/game/assets/support tools) with spec guidance. Prefer tools already installed on the user's PC.

## When adapting
- Expose params (text, colors, duration, fps, resolution, seed) at top of main file.
- Keep assets in `assets/`, code in `src/`; deterministic outputs (`frames/`, `out.mp4`).
- For low-spec machines: 720p/30fps, simple materials, Eevee over Cycles, avoid Unreal.
