# ChibiForge Runtime for Godot 4 (MIT)

Lightweight **MIT-licensed** Godot 4 runtime (`0% royalties`) for playing back 2D / 2.5D skeletal character rigs exported from **ChibiForge**.

- Free Web Workbench (no signup): https://chibi.3toolsbox.com/assembler.html
- Desktop app & downloads: https://3toolsbox.itch.io/chibiforge
- Docs, multi-engine runtimes & MCP setup: https://github.com/yun3336/chibiforge

> **Scope note:** This repository contains **only** the MIT-licensed GDScript runtime (`addons/chibiforge/`). The ChibiForge editor/desktop source code is separate and not part of this package.

---

## Features

- Self-contained GDScript solver (`chibi_runtime.gd`): animations, mix/blending, IK, path/transform constraints, physics, and particles without requiring third-party bone-player plugins
- Automatic **2D normal map pairing**: if `character_n.png` (or `<page>_n.png`) exists in `res://chibi/`, the runtime wraps diffuse + normal textures into a `CanvasTexture` for Godot 4 `PointLight2D` lighting
- Multi-page atlas support with trimmed-region restoration and `Polygon2D` mesh deformation / weighted skinning
- Optional fallback: disable `own_runtime` to drive exported scenes via `AnimationPlayer`

---

## Installation

1. Install **ChibiForge Runtime** from the Godot Asset Library (or copy `addons/chibiforge/` into your project's `res://addons/` folder).
2. Enable **ChibiForge Runtime** in **Project → Project Settings → Plugins** (optional; `chibi_runtime.gd` can also be attached directly to an exported character root node).
3. Place your character package exported from ChibiForge at `res://chibi/`:
   - `res://chibi/chibi.json`
   - `res://chibi/chibi.tscn`
   - `res://chibi/character.png` (plus `character_2.png`, etc. for multi-page atlases)
   - `res://chibi/character_n.png` *(optional, auto-paired via `CanvasTexture`)*
   - `res://chibi/sprites/*.png` *(optional, for runtime slot image swaps)*
4. Open `chibi.tscn` and attach `res://addons/chibiforge/chibi_runtime.gd` (or use the copy included inside your exported `res://chibi/` pack).

### Coordinate Note

ChibiForge exports with **Y-up, counter-clockwise rotation**. In Godot 2D (Y-down), set the character instance's `scale` to `Vector2(1, -1)` (or place it under a parent node with `scale.y = -1`).

---

## Public API (`chibi-engine v=1`)

```gdscript
# Playback & state machine
rig.play_anim("walk")
rig.set_state("idle", 0.2)
rig.trigger("attack")
rig.pause()
rig.resume()
rig.stop()
rig.seek(0.5)
rig.advance(dt)

# Outfits, skins & slots
rig.set_outfit("sailor")
rig.set_skin("character_name")
rig.set_slot_visible("hat", false)
rig.set_slot_image("weapon", "sword_alt")

# Parameters, look-at, lip-sync & expressions
rig.set_parameter("head_yaw", 0.5)
rig.clear_parameter("head_yaw")
rig.set_look_target(local_pos)
rig.clear_look_target()
rig.set_lip_level(0.75)     # 0..1, negative clears
rig.set_blink_level(1.0)    # 0..1, negative clears
rig.set_expr("smile")

# Hit testing & cleanup
var hits = rig.hit_names(local_pos)
rig.release()
```

Signal emitted on timeline events:
```gdscript
signal chibi_event(ev_name, frame, int_v, float_v, string_v, cancel)
```

Exported toggles: `player`, `own_runtime`, `ik_on`, `physics_on`, `fx_on`.

---

## License

MIT License — see [LICENSE](./LICENSE) and [addons/chibiforge/LICENSE](./addons/chibiforge/LICENSE).
