# Android export and release checklist

## Current status
No APK has been built or signed yet. The repository does not contain a release signing key or a completed Android export preset.

## Requirements
- Godot 4.x editor and matching Android export templates.
- Android SDK / build tools and Java configured in Godot Editor > Editor Settings > Export > Android.
- A unique application ID, app name, version, icon, and required permissions.
- A release keystore created and stored privately. Never commit the keystore or its passwords to GitHub.
- A configured Android export preset with the signing values supplied locally.

## Export procedure
1. Open the repository folder in Godot.
2. Resolve all script and scene errors shown by the editor.
3. Install matching export templates.
4. Configure Android SDK paths and verify the setup in Editor Settings.
5. Create an Android preset in Project > Export.
6. Set the package identifier and app metadata.
7. Configure release signing locally; keep credentials outside the repository.
8. Export a debug APK for initial device testing.
9. Test install, touch controls, orientation, performance, pause/resume, and offline behavior on real devices.
10. Build and sign the release artifact only after tests pass.

## Release gate
Do not describe the game as Android-ready until a real APK installs and passes device testing. Do not upload signing secrets to GitHub or share them in chat.