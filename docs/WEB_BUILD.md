# Web build and iPhone testing

## What the automated workflow does
The GitHub Actions workflow `.github/workflows/godot-web.yml` installs the pinned Godot 4.3 toolchain and matching export templates, imports the project in headless editor mode, exports the `Web` preset, checks for the HTML entry point and WebAssembly output, and uploads the result as an artifact named `mega-challenge-web`.

The workflow runs on pushes to `main` and `ci/web-export`, pull requests targeting `main`, and manual workflow dispatch. It does not publish a public website or change hosting settings.

## Download and test
1. Open the repository's **Actions** tab.
2. Open the latest **Godot validation and Web export** run.
3. Wait until the job completes successfully.
4. Download the `mega-challenge-web` artifact and extract the ZIP.
5. Serve the extracted folder from an HTTPS static host or a local HTTP server. Do not open `index.html` as a file URL; browser WebAssembly loading requires a web server.
6. Test on desktop and iPhone Safari. Check touch controls, viewport scaling, audio, pause/resume, and performance.

A successful export proves that the project passed the automated import/export steps. It does not prove that gameplay is bug-free or that it runs well on every phone. A real-device playtest is still required.

## Current limitations
- The artifact is not automatically deployed. Public hosting must be configured and approved separately.
- iPhone Safari can run an exported web build, but cannot run the Godot editor.
- Online multiplayer is not implemented.
- This workflow does not build an Android APK.
