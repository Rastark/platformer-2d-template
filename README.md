# Platformer 2D Template

A simple 2D platformer template for Level Design students. Build your own levels without writing code!

> Updated for **Godot 4.7.2**. Open it with the 4.7.2 editor (standard build).

---

## Quick Start (5 Steps)

1. **Open Level 1**: Go to `scenes/levels/level_1.tscn`
2. **Build platforms**: Select `TerrainTileMapLayer` and paint tiles
3. **Place enemies**: Drag `slime_enemy_character.tscn` or `ladybug_enemy_character.tscn` from `scenes/enemy_characters/`
4. **Place coins**: Drag coin scenes from `scenes/collectibles/coins/`
5. **Press F5** to test your level!

---

## What Each Scene Does

| Scene | Location | Purpose |
|-------|----------|---------|
| **level_1.tscn** | `scenes/levels/` | The main level - this is where you design! |
| **player_character.tscn** | `scenes/player_character/` | The player (already placed in level) |
| **slime_enemy_character.tscn** | `scenes/enemy_characters/` | Slow patrolling enemy. Touching it kills the player |
| **ladybug_enemy_character.tscn** | `scenes/enemy_characters/` | Slower patrolling enemy with a different sprite. Touching it kills the player |
| **bronze/silver/gold_coin_collectible.tscn** | `scenes/collectibles/coins/` | Coins worth 1, 5, or 10 points |
| **checkpoint_flag_triggerable_area.tscn** | `scenes/triggerable_areas/` | Saves your progress |
| **moving_platform.tscn** | `scenes/platforms/` | Platform that follows a drawn path and carries the player. Uses Kenney's stone pieces from `assets/sprites/platforms/` |
| **crumbling_platform.tscn** | `scenes/platforms/` | Log bridge that shakes when the player lands on it and falls after `CrumbleTimer` runs out. Built with editor signal connections only |
| **saw_hazard.tscn** | `scenes/hazards/` | Saw that patrols a path. Touching it kills the player, like a DeathArea |
| **spikes_hazard.tscn** | `scenes/hazards/` | Static spikes. Touching them kills the player, like a DeathArea |
| **level_1_moving_parts.tscn** | `scenes/levels/` | Level 1 plus one of each moving part (crumbling bridge included) and outlined coins (press F6 to play it) |
| **outline_stroke.gdshader** | `shaders/` | Outline shader, used by `coin_outline_shader_material.tres` in `data/materials/` |

---

## Values You Can Change (Inspector)

### Enemy Character
| Property | What It Does | Safe Range |
|----------|--------------|------------|
| `speed` | How fast the enemy moves | 50-300 |
| `direction` | Starting direction (-1=left, 1=right) | -1 or 1 |

### Collectible (Coins)
| Property | What It Does | Safe Range |
|----------|--------------|------------|
| `score_value` | Points awarded when collected | 1-100 |

---

## How to Create Your Level

### Adding Platforms
1. Select `TerrainTileMapLayer` in the Scene tree
2. Use the TileMap editor at the bottom of the screen
3. Click tiles in the palette, then paint in the viewport

### Adding Enemies
1. Open the FileSystem panel
2. Navigate to `scenes/enemy_characters/`
3. Drag an enemy scene into your level
4. Position it on a platform
5. (Optional) Select it and adjust `speed` in the Inspector

### Adding Coins
1. Navigate to `scenes/collectibles/coins/`
2. Drag a coin scene into your level
3. Position it where players can reach it

### Placing Many Items Fast (Scene Paint, Godot 4.7)
1. Select a coin (or enemy) scene in the FileSystem panel
2. Select `CollectibleManager` (or `EnemyManager`) in the Scene tree
3. Press **B** in the 2D view and click/drag to paint instances

### Adding Moving Parts
1. Drag `moving_platform.tscn` or `saw_hazard.tscn` into your level
2. Right-click it → **Editable Children** to change its path or the `AnimationPlayer` speed
3. Edit the purple path in the viewport: the platform/saw follows it, back and forth
4. For saws and spikes: connect the Area2D's `body_entered` signal to the level root's `_on_death_area_body_entered`, like the DeathArea

### Adding Checkpoints
1. Navigate to `scenes/triggerable_areas/`
2. Drag `checkpoint_flag_triggerable_area.tscn` into your level
3. Position it at a safe location

### Setting the Start Position
1. Find `StartingPositionMarker` in the Scene tree
2. Move it to where you want the player to spawn

---

## Enemy Types

Both enemies share `enemy_character.tscn`: they patrol, turn around at walls and ledges, and kill the player on contact. They only differ in sprite and `speed`.

| Enemy | Speed |
|-------|-------|
| **Slime** | 100 |
| **Ladybug** | 80 |

You can create your own variants by duplicating an enemy scene and changing its sprite and speed!

---

## Tips for Level Design

- **Test often**: Press F5 to play your level
- **Place checkpoints**: Put them after difficult sections
- **Vary enemy placement**: Mix slimes and ladybugs
- **Create flow**: Guide players with coin trails
- **Use height**: Platforms at different levels add interest

---

## Project Structure

```
platformer-2d-template/
├── assets/           # Images and sounds (don't edit)
├── data/             # Animation data (don't edit)
├── scenes/           # Game objects - WORK HERE!
│   ├── collectibles/ # Coins and items
│   ├── enemy_characters/ # Enemy types
│   ├── levels/       # Your levels!
│   ├── hazards/      # Saws and spikes
│   ├── platforms/    # Moving platforms
│   ├── player_character/ # The player
│   └── triggerable_areas/ # Checkpoints
└── scripts/          # Code (don't edit)
```

---

## Controls

| Input Map action | Keys | Gamepad |
|------------------|------|---------|
| `move_left` | **A**, **Left** | D-pad left, left stick |
| `move_right` | **D**, **Right** | D-pad right, left stick |
| `jump` | **Space**, **W**, **Up** | Bottom face button (Xbox A, Sony Cross) |

To add or change a binding, open **Project → Project Settings → Input Map** and press **+** next to the action. No code needed.

---

## Need Help?

- **Game won't start?** Make sure `level_1.tscn` is set as the main scene
- **Player falls through floor?** Check that platforms are on the `Terrain` layer
- **Enemies don't move?** They need to be placed on platforms
- **Coins don't work?** Make sure they're in the `Collectibles` group

---

## Coin Outline

In `level_1_moving_parts.tscn` the coins have an outline, so they stand out as rewards.

- The material is set on **CollectibleManager** (Inspector > CanvasItem > Material).
- Every coin scene has **Use Parent Material** turned on, so any coin you place under CollectibleManager gets the outline.
- Change `line_color` and `line_thickness` in the material's **Shader Parameters**.
- The coins use their own sprites, in `assets/sprites/collectibles/coins/` (from Kenney's New Platformer Pack, CC0, see `assets/sprites/collectibles/License.txt`).

Shader: "2D outline stroke" by hancan, from GDQuest's free shader library, via https://godotshaders.com/shader/2d-outline-stroke/ (MIT). Updated for Godot 4: `hint_color` replaced with `source_color`.
