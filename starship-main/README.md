# Starship Snowflake 2026.3 — macOS

Native wallpaper app for macOS, built with Swift and AppKit.

## Features
- Cinematic Home, Explore, and Library navigation.
- Featured hero, horizontal carousel, curated cards, and a dedicated wallpaper detail experience.
- Built-in Midnight, Aurora, Ember, and Monochrome themes.
- Browse the Starship GitHub wallpaper collection. Gallery files download only when selected.
- Import wallpapers from your Mac. Imported files are stored in `~/Applications/Snowflake`.
- Set animated video wallpapers across your displays.
- Native AVFoundation looping with hardware decoding where supported.
- Sleep/wake and low-power playback lifecycle handling.
- Control wallpaper volume from the app or the snowflake menu bar menu.

## Build
Build with Xcode Command Line Tools installed. The app targets macOS Ventura (13) and later on Apple Silicon:

```bash
./Scripts/build.sh
open "build/Starship Snowflake 2026.3.app"
```

The build creates `build/Starship Snowflake 2026.3.app` and `build/starship.dmg`.

## Install

From the repository root, build and install into `~/Applications` with:

```bash
./install.sh
```
