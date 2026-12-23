# Tool Options Catalog (Code-Driven Media)

Use this as the complete menu. Pick based on **output goal + PC specs + installed tools**.
For AI coding agents (OpenCode/Claude Code/Antigravity/Cursor), prefer stacks with clear CLI/API and deterministic outputs.

## 1) Motion Graphic / Explainer Video (2D, code-first)

| Tool | Type | Strength | PC spec | Notes |
|---|---|---|---|---|
| Remotion | React/TS, CLI render | Best for product/UI/typography/data-driven motion | Low-Mid (8GB+ ok) | Needs Node.js + ffmpeg/Chromium. Template: `templates/motion-remotion`. |
| Motion Canvas | TS, editor+code | Great for animated diagrams/explainers | Low-Mid | Needs Node.js. Template: `templates/motion-motion-canvas`. |
| HyperFrames-style (HTML/CSS/GSAP) | HTML/CSS/JS | Lightweight web animation, easy for agents to edit | Low | No React build step. Template: `templates/motion-hyperframes`. Verify official HyperFrames skill/docs before using vendor-specific CLI. |
| Manim (Community) | Python, CLI | Math/technical explainer videos | Low-Mid | Needs Python + ffmpeg (LaTeX optional). Template: `templates/motion-manim`. |
| p5.js + ffmpeg | JS canvas | Simple creative coding motion | Low | Lightweight, manual capture pipeline. Template: `templates/motion-p5js`. |
| FFmpeg only | CLI | Slides/text overlays/simple compositions | Very low | No animation engine; for assembly/simple effects. `scripts/ffmpeg/slideshow.sh`. |

## 2) 3D Video / Animation

| Tool | Type | Strength | PC spec | Notes |
|---|---|---|---|---|
| Three.js + Vite (headless capture) | JS/WebGL | **Lightest/fastest** for code-driven 3D video | Low-Mid (iGPU ok) | Needs Node + ffmpeg. Template: `templates/3d-threejs-vite`. |
| Babylon.js + Vite (headless capture) | JS/TS engine | More built-in features (PBR, inspector, physics/camera tools) | Low-Mid | Needs Node + ffmpeg. Template: `templates/3d-babylon-vite`. |
| PlayCanvas (engine) + Vite | JS/WebGL engine | Engine-style runtime, good for interactive-to-video scenes | Low-Mid | Needs Node + ffmpeg. Template: `templates/3d-playcanvas-vite`. |
| React Three Fiber + Remotion | React/TS | Declarative 3D scenes + video timeline | Mid | Heavier than plain Three.js. Template: `templates/3d-r3f-remotion`. |
| Blender headless (`bpy`) | Python + DCC engine | **Most capable** for real 3D animation/cinematic | Mid-High (GPU helps) | Needs Blender + ffmpeg. Template: `templates/3d-video-blender`. |
| Godot 4 Movie Maker (headless) | Game engine CLI | Game-style scenes/cinematics, lighter than Unreal | Mid | Good when project may become interactive. |
| Unreal Engine (Movie Render Queue) | AAA engine | Highest-end cinematic realism | High (strong GPU, 32GB+ recommended) | Heavy install/build; not for low-spec PCs. |

## 3) Edit Existing Footage / Batch Processing

| Tool | Type | Strength | PC spec | Notes |
|---|---|---|---|---|
| FFmpeg | CLI | Cut/trim/concat/resize/encode/subtitles/audio mux | Very low | Default for footage editing. Template: `templates/footage-ffmpeg`. |
| Editly | Node.js + FFmpeg (JSON/JS spec) | Declarative edits: clips, titles, transitions, audio | Low | Good for agent-generated edit specs. Template: `templates/video-editly`. |
| MoviePy | Python | Scripted edits/compositing with simple syntax | Low-Mid | Slower than raw ffmpeg for heavy jobs. Template: `templates/video-moviepy`. |
| Auto-Editor | Python/CLI | Auto-remove silence/dead air; export timelines | Low-Mid | Template: `templates/video-auto-editor`. Useful for podcasts/screen recordings. |
| PyAV | Python bindings to FFmpeg libs | Low-level/high-performance frame processing | Mid | Use when MoviePy is too slow. |
| Whisper + FFmpeg | Python/CLI | Transcribe speech to SRT and burn captions | Low-Mid (GPU optional) | Template: `templates/video-captions`. |
| VidGear | Python | Streaming/real-time video processing | Mid | Niche; for pipelines/capture/transform. |
| MLT/Melt | CLI/XML timeline engine | Scriptable timeline rendering (Kdenlive/Shotcut engine) | Low-Mid | Good for XML-driven automation. |
| GStreamer | Pipeline framework | Real-time/streaming pipelines | Mid | Powerful but complex. |

## 4) Game

| Tool | Type | Strength | PC spec | Notes |
|---|---|---|---|---|
| Phaser 3 | 2D web game | Fast to start, web-native | Low | Needs Node. Template: `templates/2d-game-phaser`. |
| Godot 4 (2D) | 2D engine | Lightweight, editor + script, exports widely | Low | Template: `templates/2d-game-godot`. |
| Godot 4 (3D) | 3D engine | Lightweight, open source, exports widely | Low-Mid | Template: `templates/3d-game-godot`. |
| Unity | 2D/3D engine | Large ecosystem | Mid-High | Heavier editor/builds. |
| Unreal Engine | 3D AAA | High-fidelity 3D | High | Overkill for small/low-spec projects. |
| Three.js (game starter) | Web 3D code (WebGL) | Lightest code-first web 3D | Low-Mid | Template: `templates/3d-game-threejs`. |
| Babylon.js (game starter) | Web 3D engine (WebGL/WebGPU) | More built-ins than Three.js | Low-Mid | Template: `templates/3d-game-babylon`. |
| PlayCanvas (engine) | Web 3D engine | Engine-style component/entity workflow | Low-Mid | Template: `templates/3d-playcanvas-vite` (adapt to game loop/input). |
| Raylib | C/C++/bindings | Very light code-first games | Low | Great for low-spec dev machines. |
| Bevy | Rust ECS | Code-first, performant | Mid (compile times) | Needs Rust toolchain. |

## 5) 3D Asset / Modeling (scriptable)

| Tool | Strength | PC spec | Notes |
|---|---|---|---|
| GeoMeshy | Procedural 3D assets as code (Rust) | Low | Template: `templates/3d-asset-geomeshi`. |
| Sculta | Headless Rust 3D modeling for AI agents | Low | Good for code/agent-generated CAD-like assets. |
| OpenSCAD | Parametric CAD script | Low | Precise mechanical parts. |
| CadQuery / build123d | Python parametric CAD | Low-Mid | Scriptable CAD, exports STEP/STL etc. |
| Blender | Full DCC (model/rig/animate/render) | Mid-High | Use headless CLI when possible. |
| FreeCAD | Parametric CAD app + Python | Mid | Heavier, GUI-first but scriptable. |

## 6) AI Agent Integrations (skills / MCP)

Use these to make coding agents safer and more accurate. **Verify package names/commands in official docs before running.**

| Integration | Type | Use when | Example (verify first) |
|---|---|---|---|
| Remotion skills | Agent skills | Building Remotion videos with an agent | `npx skills add remotion-dev/skills` |
| HyperFrames skills | Agent skills | HTML/CSS/GSAP video generation via agent | `npx skills add heygen-com/hyperframes` |
| FFmpeg skill | Agent skill | Agent needs FFmpeg command guidance | `npx skills add kajisho5/ffmpeg-skill` |
| Kinocut MCP | MCP server | Safe FFmpeg/clip edits with validated operations | `uvx --from kinocut==2.4.0 kino --mcp` |
| FFmpeg MCP server | MCP server | FFmpeg operations exposed as MCP tools | `npx @ash_j1997/ffmpeg-mcp-server@latest setup` |
| Blender MCP / video MCP servers | MCP server | Agent controls Blender/editor timeline | Check project docs; config varies by agent |

Other agent-video workflows to evaluate (docs/fit vary): **Video-Use** (cari repo kanonis terbaru), **OpenFilm**, **OpenMontage**, **Concat** (nama umum; verifikasi repo), **Sequence**, MCP video-editor bridges (CapCut/OpenCut/Blender). Prefer tools with dry-run, explicit output paths, and non-destructive edits.

Safety notes:
- Prefer skills for code-generation guidance; prefer MCP for tool-constrained media operations.
- Never let an agent overwrite source footage; write outputs to `out/` or a new file.
- Use dry-run/preview flags when available.

## 7) Cloud Rendering API (JSON-to-video)

Use when you don't want to manage local rendering infrastructure.

| Tool | Notes |
|---|---|
| Shotstack | JSON timeline API for cloud rendering. |
| Creatomate | Template + JSON/API automation. |
| JSON2Video | JSON/script to MP4 with voiceover/subtitle options. |
| Plainly | Render After Effects templates via API. |

Tradeoff: fast integration, but adds vendor lock-in, cost, and data/upload constraints.

## 8) Support Tools

| Tool | Use |
|---|---|
| ffmpeg | Encode frames -> mp4/webm/gif, audio mux, resize presets, slideshow |
| Node.js + npm/pnpm | JS/TS toolchains (Remotion/Three/Phaser/Babylon/PlayCanvas/Motion Canvas) |
| Python | Manim/Blender scripts/CAD/MoviePy |
| uv/uvx | Run Python MCP tools/packages (e.g. Kinocut) when available |
| Puppeteer/Playwright | Headless browser frame capture |
| Rust + cargo | GeoMeshy/Sculta/Bevy toolchains |
| Git | Version project assets/code |

## 9) Official repo/source links (reference)

Link GitHub/repo resmi (verifikasi sebelum install; beberapa project punya mirror/kanal rilis berbeda).

| Tool | Repo / source |
|---|---|
| Remotion | https://github.com/remotion-dev/remotion |
| Remotion Skills | https://github.com/remotion-dev/skills |
| Motion Canvas | https://github.com/motion-canvas/motion-canvas |
| HyperFrames (HeyGen) | https://github.com/heygen-com/hyperframes |
| Three.js | https://github.com/mrdoob/three.js |
| React Three Fiber | https://github.com/pmndrs/react-three-fiber |
| Babylon.js | https://github.com/BabylonJS/Babylon.js |
| PlayCanvas Engine | https://github.com/playcanvas/engine |
| p5.js | https://github.com/processing/p5.js |
| FFmpeg | https://github.com/FFmpeg/FFmpeg (mirror; official: https://ffmpeg.org) |
| Editly | https://github.com/mifi/editly |
| MoviePy | https://github.com/Zulko/moviepy |
| Auto-Editor | https://github.com/WyattBlue/auto-editor |
| PyAV | https://github.com/PyAV-Org/PyAV |
| VidGear | https://github.com/abhiTronix/vidgear |
| MLT Framework | https://github.com/mltframework/mlt |
| GStreamer | https://gitlab.freedesktop.org/gstreamer/gstreamer (official; GitHub mirrors exist) |
| Manim (Community) | https://github.com/ManimCommunity/manim |
| Blender | https://projects.blender.org/blender/blender (official; GitHub mirror: https://github.com/blender/blender) |
| VapourSynth | https://github.com/vapoursynth/vapoursynth |
| AviSynth+ | https://github.com/AviSynth/AviSynthPlus |
| Godot | https://github.com/godotengine/godot |
| Phaser | https://github.com/phaserjs/phaser |
| Raylib | https://github.com/raysan5/raylib |
| Bevy | https://github.com/bevyengine/bevy |
| GeoMeshy | https://github.com/LucasLuchetta/GeoMeshy |
| OpenSCAD | https://github.com/openscad/openscad |
| CadQuery | https://github.com/CadQuery/cadquery |
| build123d | https://github.com/gumyr/build123d |
| FreeCAD | https://github.com/FreeCAD/FreeCAD |
| Whisper (OpenAI) | https://github.com/openai/whisper |
| whisper.cpp | https://github.com/ggml-org/whisper.cpp |
| Kinocut MCP | https://github.com/KyaniteLabs/kinocut |
| FFmpeg MCP Server | https://github.com/Ashutos1997/ffmpeg-mcp-server |
| MCP Video Editor | https://github.com/AISEO-VirtualabDigital/mcp-video-editor |
| ClaudeClip | https://github.com/gulkoa/claudeclip |
| OpenFilm | https://github.com/openfilm/openfilm |
| OpenMontage | https://github.com/OpenMontageInc/OpenMontage |
| Sequence | https://github.com/alamkanak/sequence |
| Concat | https://github.com/jub0t/Concat |
| OpenCut (kanonis) | https://github.com/OpenCut-app/OpenCut |
| PilotCut | https://www.pilotcut.com (produk; repo GitHub kanonis belum diverifikasi) |
| CutPilot | https://github.com/Hellotravisss/cutpilot |
| Puppeteer | https://github.com/puppeteer/puppeteer |
| Playwright | https://github.com/microsoft/playwright |

### Alternatif / fork komunitas (verifikasi fit dulu)

| Project | Repo | Kenapa relevan | Catatan |
|---|---|---|---|
| Video-Use (adaptasi) | https://github.com/zeusgromx/video-use-turkish | Workflow edit video dengan AI coding agent (cut/audio/color/subtitle/shorts) | Bukan repo kanonis "video-use" utama; cek lisensi & kompatibilitas |
| OpenCut (fork aktif) | https://github.com/waterblower/opencut | Fork OpenCut dengan aktivitas publik terbaru saat dicek | Beda dari repo kanonis `OpenCut-app/OpenCut` |
| OpenCut (agent-friendly fork) | https://github.com/clawnify/OpenCut | Editor video agent-friendly / eksperimen HyperFrames | Fork/eksperimen; verifikasi fitur MCP/agent |
| OpenMontage (fork) | https://github.com/namxely/OpenMontage | Fork dengan variasi workflow/tools | Pilih hanya jika butuh; kanonis: `OpenMontageInc/OpenMontage` |
| Concat (alternatif/related) | https://github.com/jub0t/Concat | Editor OSS bergaya CapCut + MCP (29k+ stars saat dicek) | Bukan placeholder; tetap verifikasi fitur/keamanan MCP sebelum dipakai |

Catatan:
- Tidak semua tool di atas “dimasukkan source-nya” ke bundle; kebanyakan dipakai sebagai dependency/CLI eksternal.
- Unreal/Unity/Shotstack/Creatomate/JSON2Video/Plainly bukan repo source utama yang dibundle (produk/engine/API berlisensi/komersial).

## 10) AI Coding Agents (opsional, untuk menjalankan workflow ini)

Daftar pilihan agent (verifikasi nama/fitur resmi sebelum install; ketersediaan bisa berubah).

### CLI / Terminal
1. Claude Code CLI (Anthropic)
2. OpenAI Codex CLI (OpenAI)
3. Antigravity CLI (Google)
4. Gemini CLI (Google)
5. Qwen Code CLI (Alibaba)
6. Kimi Code CLI (Moonshot AI)
7. OpenCode

### Desktop App
1. Claude Desktop (Anthropic)
2. OpenAI Codex App (OpenAI)
3. Google Antigravity (Google)
4. Qoder (Alibaba)
5. Kimi Code Desktop (Moonshot AI)
6. DeepSeek Harness (DeepSeek)
7. Z Code (Zhipu AI)

### Format skill/command (ringkas, terverifikasi 2026-12-23)
Default portabel: `.agents/skills/<skill-id>/SKILL.md` (`name` + `description` frontmatter).

| Agent | Lokasi/format terverifikasi | Invoke | Sumber / catatan |
|---|---|---|---|
| Antigravity (local PC check) | `~/.gemini/skills/<name>/SKILL.md`, `~/.gemini/config/skills/<name>/SKILL.md`, `~/.gemini/antigravity/builtin/skills/<name>/SKILL.md` (terlihat di PC). Plugin: `~/.gemini/config/plugins/*/skills/*/SKILL.md` | Slash command / model discovery (builtin contoh `/automation`) | Workflows legacy: `.agents/workflows/*.md` atau `~/.gemini/config/global_workflows/*.md`; migrasi ke `.agents/skills/<name>/SKILL.md` / `~/.gemini/config/skills/<name>/SKILL.md` (dari skill `migrate-workflows` bawaan). |
| DeepSeek Harness | `.dsh/skills/` + `.agents/skills/` (project), `<dshHome>/skills` + `<agentsHome>/skills` (user); file `SKILL.md` atau flat `<name>.md` | Auto on-demand (`tool-skill`) / `/name` token (user-invocable) | https://deepseekdocs.com/en/docs/features/skills |
| Qoder | `~/.qoder/skills/{skill-name}/SKILL.md` (user), `.qoder/skills/{skill-name}/SKILL.md` (project, override) | Auto by description / manual `/skill-name` | https://docs.qoder.com/extensions/skills |
| Kimi Code CLI | `~/.kimi-code/skills/` (atau `$KIMI_CODE_HOME/skills`) + `~/.agents/skills`; project `.kimi-code/skills/`, `.agents/skills/`; `SKILL.md` atau flat `.md` | `/skill:<name>` + auto | https://www.kimi.com/code/docs/en/kimi-code-cli/customization/skills.html |
| Z Code | Dilaporkan: `~/.agents/skills/<name>/SKILL.md` (personal) / skills folder di repo (team), `SKILL.md` markdown | Nama folder jadi `/command` + auto by description | https://automata.sale/en/blog/ai-automation/how-to-use-zcode-skills-and-commands/ (pihak ketiga; verifikasi dengan instalasi Z Code). Docs resmi Z Code: https://docs.z.ai/devpack/tool/zcode |

## Quick defaults (when user is unsure)
- Low-spec PC + 3D video: **Three.js template** (720p/30fps). Alternatives: Babylon.js / PlayCanvas.
- Low-spec PC + motion graphic: **Remotion** (Node) / **Motion Canvas** (diagram) / **HyperFrames-style HTML** (lightest).
- Edit existing footage: **FFmpeg** first; **Editly/MoviePy** for scripted compositions; **Auto-Editor** for silence cut; **Whisper+FFmpeg** for captions.
- Mid-spec PC + cinematic 3D: **Blender headless Eevee**.
- High-spec PC + photoreal cinematic: **Blender Cycles** or **Unreal**.
- 2D game: **Phaser** (web) or **Godot 2D**.
- 3D game (low-mid): **Godot 4** or **Three.js/Babylon.js/PlayCanvas** game starter.
- 3D assets (procedural, CPU-only): **GeoMeshy** (or Sculta/OpenSCAD/CadQuery).
