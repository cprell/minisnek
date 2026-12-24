# Minisnek

TODO:
- Change button click sounds to new Godot 4.8 -> Add it to theme, like I did with the hslider

## Goals
1) Build a reusable main menu to iterate upon in the future in other projects
- keep it generic as much as possible
- include a pixelart theme
- Start Game (Level 1)
- Start Game (Level 2)
- Exit Game
- Settings (Opens other scene)
	- Game Speed: Slow, Mid, Fast
	- Save and Return button

2) Setup a project structure that I can iterate upon in future projects and use as a github template for all projects
- I want to be able to export "systems" -> group them by folders, include all their local assets. That way you can just copy/paste them (and maybe renew guids in the new project)

3) Correctly set up a base scene with correctly setup tilemap and tileset
- Scene should be inherited from when making a new level
