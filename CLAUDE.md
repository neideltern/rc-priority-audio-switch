# Priority Audio Switch (Raycast extension)

Read fully before changing code.

## What it is
A standalone Raycast extension (author `Neideltern`, slug `priority-audio-switch`), forked from the Store extension
"Set Audio Device" (`benvp/audio-device`) and rebuilt around **per-direction priority lists**: the best connected
device is used, and a manual choice is kept until a device connects or disconnects.

User's examples (they are the unit tests in `tests/decide.test.cjs`, repo root):
- Output: Wireless headphones = 1, Speakers = 2, Wired headphones = 3.
  No wireless → speakers. Manual switch to wired headphones is kept. When wireless connect → they take over.
- Input: Desktop mic = 1, Wireless headphones mic = 2, Mac mic = 3.
  When wireless headphones connect, macOS switches input to their mic → switch back to the best available (desktop mic).
- If a **hidden** device becomes current → switch to the best available by priority; with no ranked or Switch on
  Connect device, to any visible device (a hidden device never stays current).

## Repository layout
- `extension/` is the extension. Run npm commands there. `npm run publish` copies that whole folder and ignores
  `.gitignore`, so nothing that must not ship may live in it.
- Repo root: this file, `TODO.md` (open work and release checklist), `UPSTREAM.md`, `docs/` (screenshot plan in `docs/screenshots.md`, Store PR text in
  `docs/extension-details.md`), a repo `README.md` with install-from-source steps, the full `LICENSE`, and the
  development-only parts the Store must not get: `tests/`, `tools/` (`copy-icons.js`, the release script) and a
  root `package.json` with `npm test` and `npm run copy-icons` (own `npm install`).
- Code paths below are relative to `extension/`.

## Code map (`src/`)
- Commands: `set-output-device.tsx` / `set-input-device.tsx` (the device list), `auto-switch.ts` (background,
  `interval: "1m"`), `cycle-output-device.ts` / `cycle-input-device.ts` (no-view, hotkey).
- `audio-device.ts`: the only place that talks to macOS, through the Swift package. `getDeviceState`, `getDevices`,
  `getDefaultDevice`, `setDefaultDevice` (output also moves system sounds when the "System Sounds" preference is on),
  `getAllVolumeInfo`, `setVolume`, `toggleMute`, `transportLabel`, `errorMessage`.
- `auto-switcher.ts`: one background run for both directions: `decide()` → switch → store snapshot, then restore
  pinned volumes.
- `cycle-device.ts`: Cycle commands.
- `device-list.tsx`: the list (connected devices, ranked devices that are not connected, hidden devices); re-reads devices and volumes every 2 s while open.
- `device-store.ts`: list state the user changes (priorities, Switch on Connect, hidden, pinned volumes, names and icons), with optimistic updates through `usePromise().mutate`. Actions change state only through it.
- `device-actions.tsx` (select, hide, mute, pin), `priority-actions.tsx` (Switch on Connect, top/raise/lower,
  Set Priority… form), `customize-device.tsx` (name and icon).
- `device-accessories.ts`: right-hand accessories (volume or pinned badge, priority number / bolt / dashed circle).
- `device-preferences.ts`: everything in LocalStorage, keys `<name>_<input|output>`: `hiddenDevices`,
  `showHiddenDevices`, `priorities`, `snapshot`, `connectModes`, `deviceMeta`, `pinnedVolumes`.
- `switch-lock.ts`: one switch at a time per direction across processes (lock file in `supportPath`, `wx` flag).
  `applyPriorities` uses `runIfFree` (skipped while another switch runs); Select Device and Cycle use `runExclusive`
  (wait up to 5 s, so the manual choice is applied last).
- `launch-auto-switch.ts`: runs the background command once after a change; tells the user to turn on Background
  Refresh when it fails.
- `priority/` — pure logic, no Raycast imports, unit-tested with `node --test` (`npm test` in the repo root):
  - `decide.ts`: `decide(prev snapshot, now, priorities, hidden, intervalMs, switchOnConnect)` → target or null.
    Reasons: hidden-current, device-removed, device-added, woke-from-sleep (gap > 3 intervals), manual-switch,
    no-change. Unranked devices never win, except Switch on Connect devices when they connect.
    `rankOf` falls back to the name only when the match is unambiguous (same-name devices never share a rank).
    `sameSnapshot`: an automatic run that finds a newer snapshot (manual choice meanwhile) changes nothing.
  - `list.ts`: priority list operations (1–5, `MAX_PRIORITY`), `reconcile` (name fallback when a USB UID changes).
  - `connect-mode.ts`: Switch on Connect (default on for Bluetooth outputs and the headphone jack; input off).
  - `cycle.ts`, `meta.ts` (custom names), `icon-pool.ts` (icon files, default icon by device type and direction).
- A manual switch (list or cycle) calls `recordCurrentDevice`, which stores the full device state so the next
  background run does not undo it.

## Swift package (`swift/`)
- Core Audio access is a Swift package built with `extensions-swift-tools` (Package.swift, `Sources/AudioControl/`).
  `src/audio-device.ts` imports it with `swift:../swift`, so `ray build` / `ray develop` compile it (Xcode 16.3+).
- Functions (`@raycast`, Promise on the TS side): `deviceState`, `setDefaultDevice(direction, id, systemSounds)`,
  `volumes`, `setVolume(direction, id, percent)`, `toggleMute`. A thrown `AudioError` rejects with its message in
  `stderr` (`errorMessage` reads it).
- No binaries in the repo (Store rule). Build output (`swift/.raycast-swift-build`, `swift/.build`) is git-ignored;
  delete it, and `assets/compiled_raycast_swift`, before `npm run publish`.

## Icons
Tabler Icons (MIT) from the root dev dependency `@tabler/icons`, copied by `npm run copy-icons` (repo root) into
`assets/icons/system` (state and action icons, never offered to users) and `assets/icons/devices` (the pool users pick
from, and the defaults). Outline stroke 1.75, `currentColor` → black for tinting. Edit the lists in
`tools/copy-icons.js`, rerun, commit the SVGs. No `brand-*` icons.

## Git and GitHub
- The public GitHub repository starts at version 1.0 as a single commit (no earlier history). The local pre-1.0 history is kept on the branch `archive/pre-1.0` and is never pushed. See `TODO.md`, section 6b.
- Commit author: `Oda <neideltern@icloud.com>` (set in this repository's `git config`). No `Co-Authored-By` trailers or
  other AI attribution in commit messages or PR descriptions.

## Upstream
- raycast/extensions, `extensions/audio-device/`, commit `4cf8ae0ff9f45cd7d803a924b967007516d03ca6` (2026-10-05).
- License: MIT © 2021 Raycast. The root `LICENSE` has the full text (Raycast, benvp, this fork, Tabler Icons). The
  Store folder has no own LICENSE: `extension/THIRD_PARTY_NOTICES.md` keeps the Raycast/benvp and Tabler Icons
  notices. `package.json` license must stay `MIT`.

## Raycast rules that matter here
- Tooling: Node ≥ 22.14; `npm run dev` (stays installed after stopping), `npm run lint`, `npm run build` (in `extension/`), `npm test` (root),
  `npm run publish`, `npx @raycast/api@latest pull-contributions`. Keep `@raycast/api` on the latest version.
- Store: similar extensions are rejected unless the value is different; the case is made in the PR description.
- No committed binaries: native code is the Swift package, compiled by `ray build`.
- No unused assets; Title Case for commands and actions; US English; `CHANGELOG.md` entries with `{PR_MERGE_DATE}`.
- Screenshots: `metadata/`, 2000×1250 PNG, 3–6, no dark mode. Icon: own 512×512 PNG.

## Phase B (optional, personal use only)
Event-driven watcher: a Swift `watch` mode listening to `kAudioHardwarePropertyDevices` and the default device
properties, running `open -g "raycast://extensions/Neideltern/priority-audio-switch/auto-switch?launchType=background"`
as a LaunchAgent. About 1 s latency instead of up to 1 min. Not acceptable for the Store (daemon outside Raycast).
