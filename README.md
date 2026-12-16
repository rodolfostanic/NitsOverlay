<h1 align="center">
  <img src="assets/icon.png" width="96" alt="NitsOverlay" />
  <br>
  NitsOverlay
</h1>

<p align="center">
  <strong>English</strong> · <a href="README.pt-BR.md">Português (Brasil)</a>
</p>

A lightweight macOS utility that displays the current screen brightness in **nits** and **percentage (%)** in sync with the native system brightness HUD.

> [!IMPORTANT]
> The nits calculation (`1–600 nits`) is calibrated specifically for MacBook Pro models with **Liquid Retina XDR (Mini-LED)** displays rated at **600 nits SDR** (1600 nits HDR peak), such as the 14-inch MacBook Pro (M4 Pro, 2024). On other Mac models with different brightness curves or peak SDR nits, the displayed nits value may be inaccurate.

## Screenshots

| Brightness Pill | Settings Interface |
| :---: | :---: |
| ![Brightness Pill](assets/hud.png) | ![Settings Interface](assets/settings.png) |

## Features

- **Synced with the native HUD**: appears and fades out together with the macOS brightness pill (`MenuBarAgent`) in the top-right corner of the MacBook display.
- **Zero idle CPU usage**: reacts directly to brightness keys via `CGEventTap` (including `0%` and `100%`).
- **macOS 27 (Liquid Glass) UI**: minimal settings window that appears in the Dock only while open and keeps running in the background when closed.
- **Launch at login**: silent background startup via `LaunchAgent` (`~/Library/LaunchAgents`).
- **Bilingual interface**: automatically adapts to English or Portuguese based on your macOS system language.

## Requirements

- macOS 26+ (tested on macOS 27)
- Xcode Command Line Tools (`swiftc`)

## Installation & Usage

1. Clone the repository and run the build script:
   ```bash
   git clone https://github.com/rodolfostanic/NitsOverlay.git
   cd NitsOverlay
   ./build.sh
   ```
   The app will be compiled, signed, and installed to `/Applications/NitsOverlay.app`.

2. In the settings window, click **Authorize** to grant **Input Monitoring** permission (*System Settings > Privacy & Security > Input Monitoring*), required to detect brightness key presses.

3. Click **Done** (or close the window) to hide the app from the Dock and keep it running in the background. To reopen settings, simply launch `NitsOverlay.app` again.

## Project Structure

- `NitsOverlay.swift` — main application source (HUD, key monitoring, SwiftUI settings window, and `AppDelegate`)
- `generate_icon.swift` — CoreGraphics vector generator for `AppIcon.icns`
- `build.sh` — build, `.app` bundle packaging, and code-signing script
