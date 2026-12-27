<<<<<<< HEAD
<<<<<<< HEAD
# taiyaki

A short Godot game. Move the cat and catch falling taiyaki. There are three levels, and each one is faster than the last.

## Run

You need Godot 4.7.

1. Open this folder in the Godot editor.
2. Press F5.

From a terminal:

=======
<<<<<<< HEAD
# 🐱🐟 Cat Catching Fish
 
A simple, fun game where you control a cat and catch as many fish as you can before time runs out.
 
<!-- Add a screenshot or GIF here -->
<!-- ![Gameplay](./assets/gameplay.gif) -->
 
## How to Play
 
- Move the cat to the fish and catch them.
- Every fish gives you points.
- Avoid the things that hurt you (bones, bombs, etc. — edit this for your game).
- Catch as many as you can before the timer ends.
 
## Controls
 
| Key | Action |
|-----|--------|
| `←` / `A` | Move left |
| `→` / `D` | Move right |
| `↑` / `W` | Move up |
| `↓` / `S` | Move down |
| `Space` | Jump / Catch |
| `Esc` | Pause |
 
*(Change these to match your actual controls.)*
 
## Features
 
- Smooth cat movement
- Different types of fish with different points
- Score and high score tracking
- Increasing difficulty as you play
- Simple, clean art and sound
 
## Getting Started
 
### Requirements
 
- Your engine / language here (e.g. Node.js, Godot 4, Go, Python)
 
### Run the game
 
>>>>>>> 2e93cd4 (third commit)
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
<<<<<<< HEAD

`CHECK_OK` means those paths behaved as expected.
=======
=======
=======
>>>>>>> 019dc75 (Document the menu, levels, sounds, and catch fixes in the README.)
# taiyaki

A Godot 4.7 game. Move the cat and catch falling taiyaki.

The first version was one endless round: fish fell at one speed, a catch added 1 to the score, and there was no menu, no levels, and no sound. The features below are what was added after that.

## New features

- **Title menu.** The game opens on a menu with Start game, Options, and Exit. Options shows the controls. Exit closes the desktop game. The web build hides Exit, because a browser page cannot close itself.
- **Three levels.** Each level falls faster, spawns fish sooner, asks for more catches, and makes the cat quicker.

  | Level | Fall speed | Time between fish | Catches to clear | Cat speed |
  | --- | --- | --- | --- | --- |
  | 1 | 130 | 1.25 s | 5 | 360 |
  | 2 | 200 | 0.90 s | 8 | 420 |
  | 3 | 280 | 0.62 s | 10 | 500 |

- **Goal and win.** The HUD shows the level, how many you have caught out of the goal, and the score. A short banner names the level when it starts. Clearing level 3 shows "You win!" and stops new fish. Press **R** to play again.
- **Misses.** A fish that falls past the bottom plays a miss sound and leaves the screen. A miss does not end the run and does not change the score.
- **Level cleanup.** Fish still on screen are removed when the level changes, so a leftover fish cannot score on the next level.
- **Sound.** Catch, miss, level start, and win are short tones generated when the game starts. Catch randomly uses one of two pitches. No audio files are required.
- **On-screen play.** Fish spawn inside the window, and the cat cannot walk off the left or right edge.
- **Catch fix.** Scoring no longer errors in the middle of a hit. The fish turns its collision off after the physics callback, so one catch adds 1 point and removes that fish.

## Run

You need Godot 4.7. Open this folder and press F5, or run:

```bash
godot --path .
```

## Controls

| Key | Action |
| --- | --- |
| Left / Right | Move the cat |
| R | Play again after you win |

Arrow keys are the default Godot `ui_left` and `ui_right` actions.

## Project

| File | What it does |
| --- | --- |
| `main_menu.tscn` | Title screen and options |
| `main.tscn` / `main.gd` | Spawning, score, levels, and win |
| `player.gd` | Left and right movement |
| `taiyaki.tscn` / `taiyaki.gd` | A falling taiyaki, including catch and miss |
| `sfx.gd` | Generated catch, miss, level, and win sounds |

The Web export preset writes to `index.html/`. Exporting needs the Godot 4.7 web templates.
<<<<<<< HEAD

## Check

This runs a catch, a miss, a level change, a win, and a menu load, then quits:

```bash
godot --headless --path . --script _check.gd
```

`CHECK_OK` means those paths behaved as expected.
>>>>>>> cf5aa8e (third commit)
>>>>>>> 2e93cd4 (third commit)
=======
>>>>>>> 019dc75 (Document the menu, levels, sounds, and catch fixes in the README.)
