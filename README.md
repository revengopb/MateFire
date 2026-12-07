# Mate Fire — Android starter

An original, classic-inspired mobile battle-royale game prototype built with **Godot 4.x**.

## Included in this ZIP

- `project.godot` — Godot project configuration
- `scenes/main.tscn` — startup scene
- `scripts/main.gd` — LTmateeeee splash, loading screen, login UI and guest demo
- `.github/workflows/android-check.yml` — checks the project on GitHub Actions

## Open the project

1. Download and extract this ZIP.
2. Install Godot 4.4.1 or a compatible Godot 4.x version on a computer.
3. In Godot, choose **Import** and select the extracted `project.godot`.
4. Press **F6** or **F5** to run the prototype.

## GitHub upload

Upload the contents of this ZIP into the root of `https://github.com/revengopb/MateFire` (not the ZIP file itself). Keep the folder structure unchanged.

## Current stage / important limitations

This is the **first UI prototype**, not a complete battle-royale game.

- Google, Facebook and Apple buttons are placeholders. Real authentication requires provider developer-console setup, secure OAuth configuration and server-side token verification.
- Guest mode currently opens a local demo screen. It does not yet create a secure account or cloud-save progress.
- There is no 3D map, player movement, shooting, multiplayer, store, diamonds, Luck Royale, payment or top-up backend yet.
- The project uses original placeholder UI and does not include Garena/Free Fire logos, characters, maps, sounds or other proprietary assets.

## Android APK

An Android APK export needs the matching Godot Android export templates and Android SDK/JDK setup. This starter workflow performs a project validation check only; it does **not** claim to produce an APK yet. We will add the APK export workflow after the Android export configuration is prepared.
