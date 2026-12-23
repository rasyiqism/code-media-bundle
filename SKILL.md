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
1. Setelah user memilih tool/template, **simpan preferensi itu otomatis** dan scaffold project dengan helper (preferred):
   ```bash
   bash ./scripts/new-project.sh <template-name> [new-project-dir] --goal "<tujuan>" --notes "<opsional>"
   ```
   Script ini otomatis:
   - menyalin template ke folder project baru
   - membuat folder project yang dibutuhkan (`assets/`, `out/`, plus `frames/` atau `input/` sesuai jenis template)
   - menyimpan preferensi project di `<new-project-dir>/project.media.json`
   - menyimpan preferensi terakhir di `.code-media-bundle/preferences.json` (lokal, di-ignore git)
   - jika folder tujuan tidak diisi, project otomatis dibuat rapi di `./projects/my-<template>-project` **relative ke current working directory** (bukan lokasi bundle). Ini penting kalau user sedang kerja di folder media/project lain.
2. Read the template `README.md`, install deps, run dev/render.
3. Keep first version small (one scene / one shot / one mechanic), then iterate.
4. For video: confirm fixed fps/resolution and a working `mp4` output (frames -> ffmpeg). Use `scripts/ffmpeg/*` presets for encode/resize/audio/slideshow.
5. Jika user hanya memilih tool tapi belum menentukan nama folder, biarkan default script agar project tersimpan rapi di `projects/` pada folder kerja saat ini (atau `CODE_MEDIA_PROJECTS_DIR` bila user menetapkan base folder project).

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

## Kategori & ranking (ringan/mudah -> berat)

Gunakan ini untuk auto-pick. **Ringan/mudah** = cepat setup, RAM/CPU rendah, dependency sedikit. **Berat** = install besar, render lama, butuh GPU/RAM tinggi.

### Kategori (pemetaan cepat)
- **Web/Motion Graphics (dari nol):** Remotion, Motion Canvas, HyperFrames-style HTML/CSS, p5.js, R3F+Remotion.
- **Footage/CLI automation (video existing):** FFmpeg, Auto-Editor, Editly, MoviePy, Whisper+FFmpeg (caption), PyAV/VidGear/MLT/GStreamer.
- **3D/Math/Edukasi:** Three.js/Babylon/PlayCanvas, Blender bpy/headless, Manim, (lanjutan: VapourSynth/AviSynth+).
- **Game/Interactive:** Phaser, Godot, Three.js/Babylon/PlayCanvas game starter, Unity/Unreal.
- **AI Agent workflow:** Agent Skills (Remotion/HyperFrames/FFmpeg) + MCP server (Kinocut/FFmpeg MCP/video-editor MCP). Verifikasi command/docs resmi sebelum install.
- **Cloud JSON-to-video:** Shotstack, Creatomate, JSON2Video, Plainly (tanpa kelola render infra sendiri).

### A) Motion graphic / animasi dari nol
| Rank | Tool | Level | Kenapa | Template |
|---|---|---|---|---|
| 1 | FFmpeg slideshow | Ringan | CLI saja, tanpa engine animasi | `scripts/ffmpeg/slideshow.sh` |
| 2 | p5.js | Ringan | JS sederhana, preview browser | `templates/motion-p5js` |
| 3 | HyperFrames-style HTML/CSS | Ringan | HTML/CSS murni, mudah diedit agent | `templates/motion-hyperframes` |
| 4 | Motion Canvas | Sedang | Perlu Node+TS, ada editor | `templates/motion-motion-canvas` |
| 5 | Remotion | Sedang | React+Node+Chromium render; kuat tapi setup lebih berat | `templates/motion-remotion` |
| 6 | Manim | Sedang-Berat | Python+ffmpeg; LaTeX bisa menambah beban | `templates/motion-manim` |
| 7 | R3F + Remotion (3D motion) | Berat | React+3D+render video | `templates/3d-r3f-remotion` |

### B) Edit footage existing (cut/merge/resize/caption)
| Rank | Tool | Level | Kenapa | Template |
|---|---|---|---|---|
| 1 | FFmpeg | Ringan | Paling cepat, standar industri, deterministik | `templates/footage-ffmpeg` |
| 2 | Auto-Editor | Ringan-Sedang | CLI simpel, tapi butuh analisis audio/video | `templates/video-auto-editor` |
| 3 | Editly | Sedang | Node+FFmpeg, enak untuk JSON spec | `templates/video-editly` |
| 4 | MoviePy | Sedang | Python mudah, tapi lebih lambat dari ffmpeg | `templates/video-moviepy` |
| 5 | Whisper + FFmpeg (caption) | Sedang-Berat | Transkripsi berat (tergantung model/CPU/GPU) | `templates/video-captions` |
| 6 | PyAV/VidGear/MLT/GStreamer pipeline custom | Berat | Fleksibel tapi setup/debug kompleks | (pakai saat perlu) |

### C) 3D video
| Rank | Tool | Level | Kenapa | Template |
|---|---|---|---|---|
| 1 | Three.js + Vite (frame render) | Sedang-Ringan | Paling ringan untuk 3D code-first | `templates/3d-threejs-vite` |
| 2 | Babylon.js / PlayCanvas | Sedang | Fitur engine lebih banyak, sedikit lebih berat | `templates/3d-babylon-vite` / `templates/3d-playcanvas-vite` |
| 3 | R3F + Remotion | Sedang-Berat | Stack React+3D+timeline | `templates/3d-r3f-remotion` |
| 4 | Blender headless (Eevee) | Berat | Install besar, render 3D nyata | `templates/3d-video-blender` |
| 5 | Blender Cycles | Sangat berat | Butuh GPU/RAM besar, render lambat | (no template default) |
| 6 | Unreal Movie Render Queue | Sangat berat | Install & resource sangat besar | (no template default) |

### D) Game
| Rank | Tool | Level | Kenapa | Template |
|---|---|---|---|---|
| 1 | Phaser (2D web) | Ringan | Setup cepat, Node+browser | `templates/2d-game-phaser` |
| 2 | Three.js game starter (web 3D) | Sedang-Ringan | Code-first, ringan dibanding engine besar | `templates/3d-game-threejs` |
| 3 | Babylon.js / PlayCanvas (web 3D) | Sedang | Fitur engine lebih lengkap | `templates/3d-game-babylon` / `templates/3d-playcanvas-vite` |
| 4 | Godot 4 (2D/3D) | Sedang | Editor+export enak, install sedang | `templates/2d-game-godot` / `templates/3d-game-godot` |
| 5 | Unity | Berat | Editor/build berat | (no template) |
| 6 | Unreal | Sangat berat | Paling berat (disk/GPU/build) | (no template) |

### E) 3D asset (procedural/CAD)
| Rank | Tool | Level | Kenapa | Template |
|---|---|---|---|---|
| 1 | OpenSCAD | Ringan | Parametrik sederhana, fokus CAD | (referensi) |
| 2 | GeoMeshy | Ringan-Sedang | CPU-only, butuh Rust toolchain | `templates/3d-asset-geomeshi` |
| 3 | CadQuery/build123d | Sedang | Python CAD scripting | (referensi) |
| 4 | Blender scripting (asset) | Berat | DCC besar tapi fleksibel | (pakai Blender template/scripts) |

**Aturan cepat:** kalau user tidak yakin / spek low, pilih rank 1-2 di kategori yang sesuai.

## AI coding agents (opsional)
Gunakan agent yang bisa edit file + jalankan command. Pilihan umum (verifikasi nama/fitur resmi):

**CLI / Terminal**
1. Claude Code CLI (Anthropic)
2. OpenAI Codex CLI (OpenAI)
3. Antigravity CLI (Google)
4. Gemini CLI (Google)
5. Qwen Code CLI (Alibaba)
6. Kimi Code CLI (Moonshot AI)
7. OpenCode

**Desktop App**
1. Claude Desktop (Anthropic)
2. OpenAI Codex App (OpenAI)
3. Google Antigravity (Google)
4. Qoder (Alibaba)
5. Kimi Code Desktop (Moonshot AI)
6. DeepSeek Harness (DeepSeek)
7. Z Code (Zhipu AI)

### Format skill/command (ringkas, terverifikasi 2026-12-23)
Gunakan format portabel **Agent Skill** saat ragu: `.agents/skills/<skill-id>/SKILL.md` (frontmatter `name`, `description`).

| Agent | Format / lokasi yang terverifikasi | Cara pakai | Catatan |
|---|---|---|---|
| Antigravity (Google, local check) | Folder skill + `SKILL.md` (YAML `name`/`description`). Terlihat di PC: `~/.gemini/antigravity/builtin/skills/*/SKILL.md`, `~/.gemini/antigravity-cli/builtin/skills/*/SKILL.md`, `~/.gemini/skills/*/SKILL.md`, `~/.gemini/config/skills/*/SKILL.md`, `~/.gemini/config/plugins/*/skills/*/SKILL.md` | Slash command / model discovery (contoh builtin: `/automation`; skill migrasi menyebut slash `/<name>`) | Workflows legacy masih terlihat: project `.agents/workflows/*.md` / global `~/.gemini/config/global_workflows/*.md` -> target migrasi `.agents/skills/<name>/SKILL.md` atau `~/.gemini/config/skills/<name>/SKILL.md`. Format "Rules" user-native belum dipastikan publik; aman pakai Skills. |
| DeepSeek Harness | `<root>/<name>/SKILL.md` atau flat `<root>/<name>.md` (1 level). Policy: `disable-model-invocation`, `user-invocable` | Auto on-demand oleh model (`tool-skill`) / token `/name` untuk skill user-invocable | Project: `.dsh/skills`, `.agents/skills`. User: `<dshHome>/skills`, `<agentsHome>/skills`. Nearest same-name layer menang; frontmatter invalid = skill di-drop. |
| Qoder | `{skill-name}/SKILL.md` | Auto by description, atau manual `/skill-name`; `/` untuk daftar skill | User: `~/.qoder/skills/{skill-name}/SKILL.md`. Project: `.qoder/skills/{skill-name}/SKILL.md` (project override). Bisa scaffold `/create-skill` atau `npx skills add ... -a qoder`. |
| Kimi Code CLI | Directory `SKILL.md` (disarankan) atau flat `<name>.md` | `/skill:<name>` manual + auto by description; `/` bisa sisip skill pill | User: `~/.kimi-code/skills/` (atau `$KIMI_CODE_HOME/skills`) + `~/.agents/skills`. Project: `.kimi-code/skills/`, `.agents/skills/`. Vars: `${KIMI_SKILL_DIR}`, `${KIMI_SKILL_NAME}`, `${KIMI_SKILL_ARGUMENTS}`. |
| Z Code | Laporan pihak ketiga: folder skill berisi `SKILL.md` (+ file pendukung) | Nama folder jadi command (`/nama-skill`) + auto trigger via description | Sumber: artikel automata.sale (bukan spec resmi Z Code). Lokasi yang dilaporkan: `~/.agents/skills/<name>/SKILL.md` (personal) / skills folder di repo (team). Verifikasi di instalasi Z Code sebelum mengandalkannya. |
| Claude/Codex/Gemini/OpenCode/Qwen (acuan cepat) | Umumnya `SKILL.md` (Agent Skills) | Slash/explicit + auto tergantung tool | Gunakan path native masing-masing (`.claude/skills`, `.agents/skills`, `.gemini/skills`, `.qoder/skills`, `.opencode/skills`); cek detail di docs resmi saat setup. |

## Link repo/source (verifikasi sebelum install)
- Remotion: https://github.com/remotion-dev/remotion
- Remotion Skills: https://github.com/remotion-dev/skills
- Motion Canvas: https://github.com/motion-canvas/motion-canvas
- HyperFrames: https://github.com/heygen-com/hyperframes
- Three.js: https://github.com/mrdoob/three.js
- R3F: https://github.com/pmndrs/react-three-fiber
- Babylon.js: https://github.com/BabylonJS/Babylon.js
- PlayCanvas: https://github.com/playcanvas/engine
- p5.js: https://github.com/processing/p5.js
- FFmpeg: https://github.com/FFmpeg/FFmpeg (resmi: https://ffmpeg.org)
- Editly: https://github.com/mifi/editly
- MoviePy: https://github.com/Zulko/moviepy
- Auto-Editor: https://github.com/WyattBlue/auto-editor
- PyAV: https://github.com/PyAV-Org/PyAV
- VidGear: https://github.com/abhiTronix/vidgear
- MLT: https://github.com/mltframework/mlt
- GStreamer: https://gitlab.freedesktop.org/gstreamer/gstreamer
- Manim: https://github.com/ManimCommunity/manim
- Blender: https://projects.blender.org/blender/blender
- Godot: https://github.com/godotengine/godot
- Phaser: https://github.com/phaserjs/phaser
- GeoMeshy: https://github.com/LucasLuchetta/GeoMeshy
- Whisper: https://github.com/openai/whisper
- Kinocut MCP: https://github.com/KyaniteLabs/kinocut
- FFmpeg MCP Server: https://github.com/Ashutos1997/ffmpeg-mcp-server
- MCP Video Editor: https://github.com/AISEO-VirtualabDigital/mcp-video-editor
- ClaudeClip: https://github.com/gulkoa/claudeclip
- OpenFilm: https://github.com/openfilm/openfilm
- OpenMontage: https://github.com/OpenMontageInc/OpenMontage
- Sequence: https://github.com/alamkanak/sequence
- Concat: https://github.com/jub0t/Concat
- OpenCut (kanonis): https://github.com/OpenCut-app/OpenCut
- PilotCut: https://www.pilotcut.com (produk; repo GitHub kanonis belum diverifikasi)
- CutPilot: https://github.com/Hellotravisss/cutpilot

Alternatif/fork komunitas (bukan kanonis, verifikasi dulu):
- Video-Use adaptasi: https://github.com/zeusgromx/video-use-turkish
- OpenCut fork aktif: https://github.com/waterblower/opencut
- OpenCut agent-friendly fork: https://github.com/clawnify/OpenCut
- OpenMontage fork: https://github.com/namxely/OpenMontage
- Concat (catatan): repo https://github.com/jub0t/Concat sudah diverifikasi ada; tetap cek fit/keamanan MCP sebelum dipakai

## When adapting
- Expose params (text, colors, duration, fps, resolution, seed) at top of main file.
- Keep assets in `assets/`, code in `src/`; deterministic outputs (`frames/`, `out.mp4`).
- For low-spec machines: 720p/30fps, simple materials, Eevee over Cycles, avoid Unreal.
