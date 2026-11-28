## Description

Adds **Priority Audio Switch**: you rank your output and input devices (1–5), and when a device connects or disconnects the extension switches to the best one that is available. A device you pick by hand stays until the next connect or disconnect, so the extension never fights a manual choice.

- Separate priority lists for output and input (AirPods can be #1 for output and #3 for input)
- Switch on Connect: headphones and Bluetooth devices take over when they connect, without a fixed rank
- Moves you back off a device macOS picked on its own, for example the AirPods mic right after they connect
- Cycle Output Device / Cycle Input Device to step through devices with a hotkey
- Pinned volume per device, set back when it changes
- Custom names and icons per device; ranked devices stay visible while disconnected

**Why a separate extension.** It started as a fork of Set Audio Device (benvp/audio-device) and keeps parts of its code, credited in the README and `THIRD_PARTY_NOTICES.md`. It replaces the core idea of the original (one default device plus enforcement) instead of adding an option to it, so a separate extension seemed cleaner for both. If you would rather have this as a mode inside Set Audio Device, I'm happy to rework it as a PR there.

**No binaries.** Core Audio access (device list, default device, system sounds, volume, mute) is a Swift package in `swift/` built with [extensions-swift-tools](https://github.com/raycast/extensions-swift-tools), so `ray build` compiles it from source. Icons are Tabler Icons (MIT); every file in `assets/` is used.

**Source and tests.** Development repository with the unit tests for the priority logic: https://github.com/neideltern/rc-priority-audio-switch

**Update after the automated review.** All ten Greptile findings are addressed in the latest push; the replies are in the review comment.

## Screencast

<!-- Drag the video file here. -->

## Checklist

- [x] I read the [extension guidelines](https://developers.raycast.com/basics/prepare-an-extension-for-store)
- [x] I read the [documentation about publishing](https://developers.raycast.com/basics/publish-an-extension)
- [x] I ran `npm run build` and [tested this distribution build in Raycast](https://developers.raycast.com/basics/prepare-an-extension-for-store#metadata-and-configuration)
- [x] I checked that files in the `assets` folder are used by the extension itself
- [x] I checked that assets used by the `README` are placed outside of the `metadata` folder
