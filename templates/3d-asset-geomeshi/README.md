# 3D Asset Starter (GeoMeshy)

Procedural 3D model generation as code (Rust + `.geo`/`.rhai`), no Blender/GPU required.

Repo: https://github.com/LucasLuchetta/GeoMeshy

## Use
```bash
git clone https://github.com/LucasLuchetta/GeoMeshy.git
cd GeoMeshy
cargo run --locked -p geomeshy-cli --bin geomeshy -- build examples/island/island.rhai --out ../out
```

Outputs (typical): preview PNG + GLB/OBJ/STL + HTML viewer/checks.

## When to pick
- Game/scene assets generated procedurally by code/AI
- Need repeatable, reviewable geometry (no black-box 3D generator)
- Low-spec machines (CPU only)

## Notes
- `.geo` for static declarative assemblies, `.rhai` for computed/procedural models.
- Use exported GLB in Three.js/Babylon/PlayCanvas/Godot/Blender pipelines.
