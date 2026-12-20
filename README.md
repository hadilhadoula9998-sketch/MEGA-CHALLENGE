# MEGA CHALLENGE — ميغا تشالنج

An original Arabic-first 3D challenge game prototype built with Godot 4.

## Current prototype
- Single-player arena with simple computer-controlled opponents.
- 90-second race to reach the green finish zone.
- Two jump obstacles on the route.
- Touch buttons for movement and jumping on touchscreen devices.
- Results panel with retry / return-to-menu actions.
- Local win and attempt counters saved on the device.

## Automated Web build
A GitHub Actions workflow validates/imports the Godot project and exports an HTML5 build using the committed `Web` preset.

- Workflow: **Godot validation and Web export**
- Artifact: `mega-challenge-web`
- Trigger: pushes to `main` or `ci/web-export`, pull requests to `main`, or manual dispatch.
- The workflow uploads an artifact; it does **not** publish a public website.

See [docs/WEB_BUILD.md](docs/WEB_BUILD.md) for downloading and testing the build on iPhone Safari.

## Not ready yet
- Internet multiplayer is not implemented; its menu button remains disabled.
- No Android APK has been exported or device-tested.
- A successful CI export is not a substitute for real-device gameplay testing.

## Requirements
- Godot Engine 4.3 for local editing and testing.

## Open the project
1. Download or clone this repository.
2. Open the project folder in Godot.
3. Run the project (F6/F5).

## Documentation
- `docs/ROADMAP.md` — implementation milestones
- `docs/CONTROLS.md` — controls and first challenge
- `docs/ONLINE_MULTIPLAYER.md` — required server architecture and release gates
- `docs/ANDROID_EXPORT.md` — Android setup and export checklist
- `docs/WEB_BUILD.md` — automated browser build and iPhone testing

## Original-work notice
MEGA CHALLENGE uses its own name, setting, characters, visual identity, and gameplay implementation. It is not affiliated with or endorsed by any existing creator or brand.
