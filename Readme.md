# Starship

<p align="center">
  <strong>Your desktop. A new universe.</strong><br>
  A native macOS wallpaper experience by <a href="https://pixelated.website">Pixelated</a>.
</p>

<p align="center">
  <a href="https://starships.pixelated.website">Website</a> ·
  <a href="https://starships.pixelated.website/download/">Download</a> ·
  <a href="https://github.com/Pixelated2026/Starship/releases">Releases</a> ·
  <a href="https://starships.pixelated.website/blog">Blog</a>
</p>

<p align="center">
  <a href="https://github.com/Pixelated2026/Starship/releases/latest"><img alt="Latest release" src="https://img.shields.io/github/v/release/Pixelated2026/Starship?label=latest%20release"></a>
  <a href="https://github.com/Pixelated2026/Starship/blob/main/LICENSE"><img alt="License" src="https://img.shields.io/badge/license-AGPL--3.0-blue"></a>
  <a href="https://www.apple.com/macos/"><img alt="Platform" src="https://img.shields.io/badge/platform-macOS-lightgrey"></a>
  <img alt="Minimum macOS" src="https://img.shields.io/badge/macOS-13%2B-black">
  <img alt="Architecture" src="https://img.shields.io/badge/architecture-Apple%20Silicon-orange">
</p>

Starship brings motion, atmosphere, and personality to your Mac desktop. Explore a curated wallpaper collection, import your own media, and turn videos into animated desktop backgrounds — all in a native macOS app.

## Editions

| Edition | Channel | Description |
| --- | --- | --- |
| **Starship Snowflake 2026.4** | Stable | The flagship Starship experience. |
| **Starship Bitless 2026.3** | Beta / pre-release | An experimental edition for trying newer ideas and features. |

- **[Download the latest Snowflake release](https://github.com/Pixelated2026/Starship/releases/latest)** — recommended for most users.
- **[Explore Starship Bitless](https://github.com/Pixelated2026/Starship/releases/tag/Bitless-26.3)** — experimental; expect unfinished or changing behavior.
- **[Browse every release](https://github.com/Pixelated2026/Starship/releases)**.

The editions have separate release channels. Bitless is marked as a pre-release on GitHub, so it is not the default stable download.

## Highlights

- **Animated wallpapers** — use video wallpapers on your Mac desktop.
- **Wallpaper discovery** — browse featured content, curated collections, and the Starship gallery.
- **Personal library** — import wallpapers from your Mac and keep them in your own collection.
- **Native playback** — video playback is built around AVFoundation, with hardware decoding where supported.
- **Display-aware playback** — set animated wallpapers across your displays.
- **Playback controls** — manage wallpaper audio from the app or its menu bar menu.
- **Power-aware behavior** — playback lifecycle handling for sleep, wake, and low-power situations.
- **Visual themes** — choose from Midnight, Aurora, Ember, and Monochrome.

Features can differ between Snowflake and Bitless. Consult the release notes for the exact contents of each build.

## Requirements

| Requirement | Support |
| --- | --- |
| Operating system | macOS Ventura 13 or later |
| Processor | Apple Silicon (arm64) |
| Build tools | Xcode Command Line Tools with Swift 6 toolchain |

> **Compatibility note:** The current build script targets `arm64-apple-macosx13.0`. Intel Macs are not currently listed as supported.

## Download and install

### Recommended: download a release

1. Open the [latest Snowflake release](https://github.com/Pixelated2026/Starship/releases/latest).
2. Download `starship.dmg`.
3. Open the DMG and move **Starship Snowflake** to your Applications folder.
4. Launch Starship.

You can also use the [Starship download page](https://starships.pixelated.website/download/) for installation options and guided instructions.

### Installing from Terminal

The website provides an installer for the latest Snowflake build:

```bash
curl -fsSL https://starships.pixelated.website/install.sh | /bin/bash
```

This downloads the published installer and runs it with your user account. Review the [installer source](https://github.com/Pixelated2026/starship-website/blob/main/public/install.sh) before running it if you want to inspect what it does.

### macOS security prompts

Starship releases are currently distributed as ad-hoc-signed builds rather than Developer ID-notarized software. macOS may therefore show a security warning. Use the instructions on the [download page](https://starships.pixelated.website/download/) if you need help.

Only remove quarantine or change signing on software you trust. Ad-hoc signing is not the same as Apple notarization and does not establish a developer identity.

## Build from source

The application source and build scripts are in `starship-main/`. The project uses Swift and Apple frameworks, and the build script uses the macOS SDK supplied by Xcode Command Line Tools.

### 1. Install the command-line tools

```bash
xcode-select --install
```

### 2. Clone the repository

```bash
git clone https://github.com/Pixelated2026/Starship.git
cd Starship
```

### 3. Build the application

```bash
cd starship-main
./Scripts/build.sh
```

The build script creates:

- `starship-main/build/Starship Snowflake 2026.3.app`
- `starship-main/build/starship.dmg`

### 4. Install the local build (optional)

From the repository root, you can use the provided helper script:

```bash
cd ..
./install.sh
```

The helper builds the app and copies it into `~/Applications`. The output app name is currently versioned in the build scripts; if you change the app version, check the paths in both `install.sh` and `starship-main/Scripts/build.sh`.

## Repository layout

```text
.
├── gallery/                 # Wallpaper and video examples
├── starship-main/
│   ├── Starship/             # Swift application source
│   ├── Scripts/build.sh      # App and DMG build script
│   └── Package.swift         # Swift package metadata
├── Starship-Bitless          # Bitless edition submodule
├── install.sh                # Build and install helper
├── app.json                  # Current app version metadata
└── Readme.md                 # Project documentation
```

## Contributing

Issues, ideas, and contributions are welcome. Before opening a pull request:

1. Check the existing [issues](https://github.com/Pixelated2026/Starship/issues) and [contribution guidelines](https://github.com/Pixelated2026/Starship/blob/main/CONTRIBUTING.md).
2. Keep changes focused and explain the problem they solve.
3. Test your changes on a supported macOS version where possible.
4. Include clear reproduction steps for bug reports.

For security-sensitive reports, follow the instructions in [SECURITY.md](https://github.com/Pixelated2026/Starship/blob/main/SECURITY.md) rather than posting details publicly.

## Project links

- **Website:** https://starships.pixelated.website
- **Downloads and installation:** https://starships.pixelated.website/download/
- **Releases:** https://github.com/Pixelated2026/Starship/releases
- **Source code:** https://github.com/Pixelated2026/Starship
- **Blog:** https://starships.pixelated.website/blog
- **Organization:** https://github.com/Pixelated2026

## License

Starship is licensed under the **GNU Affero General Public License v3.0 (AGPL-3.0)**. See [LICENSE](LICENSE) for the full license text.

---

<p align="center">
  <strong>Starship</strong><br>
  Make space for yourself.
</p>
