# Extension details for the Store PR

`npm run publish` opens a draft PR with Raycast's template (Description, Screencast, Checklist).
Paste the Description below, add a screencast, tick the checklist, then mark the PR "Ready for review".

---

## Description

Adds **Priority Audio Switch**: you rank your output and input devices (1–5), and when a device connects or disconnects the extension switches to the best one that is available. A device you pick by hand stays until the next connect or disconnect, so the extension never fights a manual choice.

- Separate priority lists for output and input (AirPods can be #1 for output and #3 for input)
- Switch on Connect: headphones and Bluetooth devices take over when they connect, without a fixed rank
- Moves you back off a device macOS picked on its own, for example the AirPods mic right after they connect
- Cycle Output Device / Cycle Input Device to step through devices with a hotkey
- Custom names and icons per device; ranked devices stay visible while disconnected

**Why a separate extension.** It started as a fork of Set Audio Device (benvp/audio-device) and keeps its device and volume code, credited in the README and `THIRD_PARTY_NOTICES.md`. It replaces the core idea of the original (one default device plus enforcement) instead of adding an option to it, so a separate extension seemed cleaner for both. If you would rather have this as a mode inside Set Audio Device, I'm happy to rework it as a PR there.

**Binaries.** `assets/audio-devices` comes from the npm package `@spotxyz/macos-audio-devices` (MIT) and is copied by `scripts/copy-binary.js`. `assets/sound-control` is built from `swift/sound-control.swift` with `npm run build-sound-control`. Icons are Tabler Icons (MIT), copied by a script in the author's repository.

## Screencast

<!-- Short recording: AirPods connect → output switches to them; switch to the speakers by hand → it stays; disconnect → back to the next priority. -->

## Checklist

- [ ] I read the [extension guidelines](https://developers.raycast.com/basics/prepare-an-extension-for-store)
- [ ] I read the [documentation about publishing](https://developers.raycast.com/basics/publish-an-extension)
- [ ] I ran `npm run build` and [tested this distribution build in Raycast](https://developers.raycast.com/basics/prepare-an-extension-for-store#metadata-and-configuration)
- [ ] I checked that files in the `assets` folder are used by the extension itself
- [ ] I checked that assets used by the `README` are placed outside of the `metadata` folder

Notes for the checklist: every file in `assets/` is used (the two binaries, `extension-icon.png`, and the Tabler SVGs listed in `tools/copy-icons.js` of the author's repository); the README has no images.
