# taiyaki
 
A short Godot game. Move the cat and catch falling taiyaki. There are three levels, and each one is harder than the last.
 
## Run
 
You need Godot 4.7.
 
1. Open this folder in the Godot editor.
2. Press F5.
 
From a terminal:
 
```bash
godot --path .
```
 
The game opens on the menu. Choose **Start game**.
 
## How to play
 
- Catch a taiyaki to score 1 point.
- Fill the catch goal to reach the next level. A banner names each level as it starts.
- Missing a taiyaki plays a sound. It does not end the run or change the score.
- Fish still on screen are removed when the level changes.
- Clear level 3 to win.
- **Options** on the menu shows the controls. **Exit** closes the desktop game. The web build hides Exit, because a browser page cannot close itself.
 
## Controls
 
| Key | Action |
| --- | --- |
| Left / Right | Move the cat |
| R | Play again after you win |
 
Left and Right use Godot's default `ui_left` and `ui_right` actions.
 
## Levels
 
| Level | Fall speed | Time between fish | Catches to clear | Cat speed |
| --- | --- | --- | --- | --- |
| 1 | 130 | 1.25 s | 5 | 360 |
| 2 | 200 | 0.90 s | 8 | 420 |
| 3 | 280 | 0.62 s | 10 | 500 |
 
## Project
 
| File | What it does |
| --- | --- |
| `main_menu.tscn` | Title screen and options |
| `main.tscn` / `main.gd` | Spawning, score, levels, and win |
| `player.gd` | Left and right movement |
| `taiyaki.tscn` / `taiyaki.gd` | A falling taiyaki, including catch and miss |
| `sfx.gd` | Catch, miss, level and win sounds, generated when the game starts |
| `project.godot` | Window size 480×270, GL Compatibility |
 
The Web export preset writes to `index.html/`. Exporting needs the Godot 4.7 web templates.
 
## Check
 
This runs a catch, a miss, a level change, a win, and a menu load, then quits:
 
```bash
godot --headless --path . --script _check.gd
```
 
`CHECK_OK` means those paths behaved as expected.
