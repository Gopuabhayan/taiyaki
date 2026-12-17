# taiyaki

A short Godot game. Move the cat and catch falling taiyaki. There are three levels, and each one is faster than the last.

## Run

You need Godot 4.7.

1. Open this folder in the Godot editor.
2. Press F5.

From a terminal:

```bash
godot --path .
```

The project opens on the menu. Choose **Start game**.

## How to play

- **Left** and **Right** move the cat.
- Catch a taiyaki to score. Missing one plays a sound and the run continues.
- Fill the catch goal to reach the next level.
- Clear level 3 to win. Press **R** to play again.
- **Options** on the menu shows these controls. **Exit** closes the desktop game. The web build hides Exit, because a page cannot close itself.

| Level | Fall speed | Time between fish | Catches to clear |
| --- | --- | --- | --- |
| 1 | 130 | 1.25 s | 5 |
| 2 | 200 | 0.90 s | 8 |
| 3 | 280 | 0.62 s | 10 |

## Project

| File | What it does |
| --- | --- |
| `main_menu.tscn` | Title screen |
| `main.tscn` / `main.gd` | Spawning, score, levels, and win |
| `player.gd` | Left and right movement |
| `taiyaki.tscn` / `taiyaki.gd` | A falling taiyaki, including catch and miss |
| `sfx.gd` | Short sounds generated when the game starts |
| `project.godot` | Window size 480×270, GL Compatibility |

The Web export preset writes to `index.html/`. Exporting needs the Godot 4.7 web templates.

## Check

This runs a catch, a miss, a level change, a win, and a menu load, then quits:

```bash
godot --headless --path . --script _check.gd
```

`CHECK_OK` means those paths behaved as expected.
