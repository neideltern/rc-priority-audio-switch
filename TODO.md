# TODO

Paths in this file are relative to `extension/` unless they start with `docs/` or name a root file (`CLAUDE.md`, `TODO.md`, `UPSTREAM.md`).

## Done

- [x] Remove AI support, Windows support, combos/favourites, Set Volume commands and the volume form
- [x] Enforce is one background command, `auto-switch` ("Enable Auto Switch"), for both directions (1m, Store default). It is launched when a priority or a pinned volume is set; Raycast asks the user to turn on Background Refresh if needed
- [x] Mute and Pin Volume are kept as actions in Input Device / Output Device; a pinned volume is shown as an orange badge with a pin icon; pinned volumes are enforced by Auto Switch
- [x] Action panel order: Select Device / Set as Top Priority — Raise / Lower / Set Priority… — Pin Volume / Mute Device — Customize Device / Hide Device / Show Hidden Devices
- [x] Rename extension to "Priority Audio Switch"; commands "Enable Auto Switch", "Input Device", "Output Device" (package `name` is `priority-audio-switch`)
- [x] Customize Device (⌘E): custom name and icon from a pool (`assets/icons`, Tabler Icons SVGs, outline for others, filled for the current device). Stored per device UID in `deviceMeta_v1_*`
- [x] Priority indicators are numbered circle icons (1–5, tag `P6`… beyond), the priority icon is the rightmost accessory; devices without a priority show `circle-dashed`; a hidden device cannot have a priority (hiding removes it)
- [x] Ranked devices that are not connected stay in the list: dimmed icon, "Not connected", cannot be selected
- [x] State icons (Tabler names): `eye-off` (hidden), `microphone-off` / `volume-off` (muted), `circle-dashed` (no priority), `bolt` / `bolt-filled` (Switch on Connect), `pin` / `pinned-off` (pin actions), `circle-number-1…5` (+ `-filled`); reserved, not offered in the pool
- [x] Active device: no checkmark; green icon tint, filled icons, and the list opens with the current device selected (`selectedItemId`)
- [x] Priorities 1–5 (a full list pushes the last device out, with a toast); "Not Set" instead of "Unranked"
- [x] "Switch on Connect" for devices without a priority: the device becomes current when it connects (over any priority) and stays first until the active device changes; after that the priorities decide, and it is used only when no ranked device is connected, and is part of the cycle after the ranked devices. Default for output: Bluetooth and the headphone jack (built-in port, 3.5 mm adapters); input: off. Set per device in Set Priority…; stored in `connectMode_v1_*`
  - [x] Add `bolt.svg` / `bolt-filled.svg` (Tabler) to `assets/icons/` (falls back to Raycast `Icon.Bolt`)
  - [x] README: describe Switch on Connect and the 1–5 limit

## Open: removals and API limits

- [ ] Move "Background Refresh" for Enable Auto Switch from the command row to the extension settings
  - Blocked by the API: the toggle is built into every command row with an `interval` and cannot be hidden or moved into preferences. Options: keep as is; or add a preference that pauses/resumes switching (the row toggle must still be on once)
- [ ] The greyed-out "Ask …" (AI) row in Raycast settings
  - Already removed from the code (no `tools`, no `ai.yaml`). Most likely a stale registration from an earlier dev build: uninstall the dev extension in Raycast and run `npm run dev` again
- [ ] Disable the Store "Set Audio Device" extension (the original) so two extensions do not switch devices at once

## Open: features

- [ ] Manual enforce as an action in Input Device / Output Device (apply the priorities right now)
- [x] Cycle commands "Cycle Output Device" and "Cycle Input Device" (no-view, one per direction, assign a hotkey to each in Raycast): step through the connected, non-hidden devices that have a priority, in priority order, wrapping around; the change is a manual choice (recorded in the snapshot) and shows a Raycast toast with the new device name
- [ ] Cycle customization: let the user choose which devices take part in the cycle (per direction, stored per device UID). For now it is every device with a priority
  - Where to set it is open: a checkbox in Customize Device, or a toggle action such as "Include in Cycle" / "Exclude from Cycle" in the action panel, plus a marker in the list
  - Open: the default for a device that was never chosen; whether unranked devices can be included
- [x] Final tooltip text for "no priority" (currently a placeholder in `src/device-accessories.ts`)
- [ ] Check visually: dimmed tint for disconnected devices (`rgba` with alpha is an assumption; the API has no opacity), pin icon next to the volume badge (tags cannot hold an icon), numbered icons and their colors
- [ ] Customizations and priorities are keyed by device UID. USB UIDs can change with the port: match by name as a fallback (priorities already do, via `reconcile`)
- [ ] Disconnected devices lose the transport-based icon (AirPods, Bluetooth, …) because the transport type is not stored; store it (or rely on the chosen icon)
- [x] Build the icon pool and set default icons from the device type
  - Define the final pool (names, outline/filled pairs, readable titles) and drop the leftovers (`circle.dotted` has no purpose yet)
  - Default icon chosen automatically from the device: input or output, transport (built-in, USB, Bluetooth, AirPlay, HDMI/DisplayPort, …) and name keywords (AirPods, AirPods Pro/Max, headphones, speakers, microphone). It replaces the upstream PNG mapping in `src/device-icons.ts`, which also resolves the open license question about those PNGs
  - A custom icon from Customize Device still wins over the default; remembered (disconnected) devices should keep their default too, so store the transport type or the resolved icon
- [x] Review the icon pool: titles come from file names ("Airpods Pro"), `circle.dotted` is in the pool without a purpose, decide the final set
- [ ] Optional: detect AirPods by Bluetooth vendor/product ID instead of the name (renamed devices such as "Jane’s Pods" show the generic Bluetooth icon)

## Open: personal build only

- [x] `sound-control` packaging: same as upstream (Swift source in `swift/`, committed arm64 binary in `assets/`, no build script). Identical to upstream commit 4cf8ae0ff9. No universal build needed: Raycast requires Apple Silicon (raycast.com: "macOS Tahoe and Apple Silicon required"), and the Store guidelines say nothing about CPU architectures. If the Swift source changes (e.g. Phase B), rebuild with `swiftc -O swift/sound-control.swift -o assets/sound-control`
- [ ] Phase B (optional): event-driven watcher (see CLAUDE.md). A LaunchAgent outside Raycast is not acceptable for the Store: keep it out of the published extension

## Publish as a standalone extension

The fork is now a separate product (priority mode, cycle, customization; no Windows, AI, combos or volume commands), so it is published as its own extension, not as a PR to "Set Audio Device".

### 1. Store acceptance (do first, it can block everything else)

- [ ] Raycast rejects extensions that are very similar to existing ones. No pre-approval is needed: the case for a separate extension goes into the PR description (text in `docs/extension-details.md`, outside the published folder). `npm run publish` opens a draft PR with the template (Description, Screencast, Checklist); fill it in, then mark it "Ready for review"
- [ ] Optional, as a courtesy: tell the upstream author (benvp) and the recent maintainers (pavzagor, mateus_badalotti) about the fork
- [x] Check that the title "Priority Audio Switch" and the slug `priority-audio-switch` are free in the Store (checked Nov 2026; only the original Set Audio Device overlaps)
- [ ] Be ready for the answer "contribute to the original instead": then rework it as an optional "Priority mode" in Set Audio Device (a single default is a list of length 1)

### 2. Legal

- [x] Keep `LICENSE` with "Copyright (c) 2021 Raycast"; add an own line below it (e.g. "Copyright (c) 2026 Oda"). Never remove the Raycast line while upstream code is in the extension (~840 of ~2400 TS/JS lines today, plus `sound-control` and its Swift source)
- [x] Add `THIRD_PARTY_NOTICES.md` (done inside `LICENSE` instead: "Third-party software" section with the macos-audio-devices license; add the Tabler Icons notice there too):
  - `assets/audio-devices`: binary from npm `@spotxyz/macos-audio-devices` 1.5.0, MIT © George Karagkiaouris, https://github.com/spotxyz/macos-audio-devices; include the full license text (it is not in git or in the build today; upstream misses it too)
  - `sound-control` and other code from raycast/extensions `extensions/audio-device` @ 4cf8ae0ff9, MIT © 2021 Raycast
  - Licenses of any icon set added in step 3
- [x] Icon set: Tabler Icons (decision, Nov 2026). Code and docs use Tabler file names; the earlier local icon set was removed (it was never committed)
- [x] Tabler Icons 3.53.0 added: dev dependency `@tabler/icons`, copied by `npm run copy-icons` (`scripts/copy-icons.js`, lists of names) into `assets/icons/system` (state icons, never in the pool) and `assets/icons/devices` (the pool); `currentColor` replaced with black for tinting, outline stroke 1.75 instead of 2. Committed. Default icon by transport: Bluetooth → `bluetooth`, USB → `usb`
  - [ ] Check in Raycast: tinting of the stroke icons (green current, dimmed disconnected), icon sizes in the list
  - [x] More defaults (built-in, AirPlay, HDMI/DisplayPort, headphone jack) would replace the remaining upstream PNGs
- [x] Device PNGs in `assets/` removed; default icons are Tabler icons by device type (Mac model for built-in, headphone jack → speaker, USB, Bluetooth, AirPlay → cast, HDMI/DisplayPort → display, other inputs → microphone)
- [ ] No Apple trademarks in the title, logo or screenshots beyond plain device names ("AirPods" as a device name is fine; an AirPods glyph in the logo is not)
- [x] `contributors`: removed; upstream author and contributors are credited in the README "Credits" section. Raycast lists them on the Store page; keep at least `benvp` (original author) for credit, all entries must be valid Raycast usernames

### 3. Code clean-up for a fresh extension

- [x] Final package `name`: `priority-audio-switch` instead of `audio-device-priority`. Changing it registers a new extension in Raycast and resets local data (priorities, customizations), so do it once, right before release
- [x] Remove upstream migrations and legacy keys: there is no data to migrate in a new extension (`migrateFromPriorityOrder`, `defaultDeviceUid*`, `_migrated_v3`, grace keys)
- [x] Remove dead code: deeplink helper in `src/utils.tsx` (hardcoded `benvp/audio-device`), unused PNGs, unused exports; `ray lint` + `tsc` must pass with no unused files
- [x] Logging: remove or reduce `console.log` in `src/auto-switcher.ts` (runs every interval)
- [x] Background interval back to `1m` (Store expectation, PR #30400); check how the 1m delay feels for connect events and say so in the README
- [x] `package.json`: add `categories` ("System"), review `description`, command descriptions and `keywords`; check that every command has a fitting icon
- [x] Error states (Nov 28: error view with Try Again, no-device directions skipped, readable toasts, failure subtitle, atomic binary copy): missing binary, `audio-devices` failure, no devices, empty priority list — clear toasts or empty views, no crashes
- [x] `tests/` and `npm test` ship with the extension (pure logic, `node --test`, no extra dependencies)

- [x] `sound-control` rebuilt by us from a refactored `swift/sound-control.swift` (only the commands the extension uses: `all`, `volume`, `mute … toggle`; no compiler warnings), with `npm run build-sound-control`
- [x] `@raycast/api` 2.14.0, `@raycast/utils` 2.3.3, `@raycast/eslint-config` 2.2.0
- [x] Refactor: one audio module (`audio-device.ts`) instead of the platform layer; `helpers.tsx` split into `device-list.tsx` and `device-actions.tsx`; storage keys `<name>_<input|output>` with pinned volumes in one JSON map; launch context (deeplinks) removed; command descriptions, preference text and keywords updated

- [x] Device list: optimistic updates for every change made in the list (`src/device-store.ts`, `usePromise().mutate` with rollback), Select Device marks the device at once, and the open list re-reads devices and volumes every 2 s

### 4. Features to finish before 1.0

- [ ] Items in "Open: features" that 1.0 needs: icon pool with default Tabler icons by device type (replaces the upstream PNGs), transport icon for disconnected devices, UID fallback for customizations, final "no priority" tooltip, visual checks in light and dark theme
- [ ] Decide what is out of scope for 1.0 (manual enforce action, cycle customization, Bluetooth vendor ID detection) and leave them for later versions

### 5. Testing on real hardware

- [ ] Bluetooth (AirPods in both directions), USB (re-plug into another port: UID change), built-in devices, AirPlay, HDMI/DisplayPort
- [ ] The user's examples from CLAUDE.md, a manual switch kept until the next connect/disconnect, a hidden device becoming current, sleep/wake
- [ ] Fresh install (no LocalStorage, Background Refresh off) and the first-run flow: how the user learns to turn on Background Refresh for "Enable Auto Switch"
- [ ] Run with the Store "Set Audio Device" installed and enabled: document the conflict (two extensions switching) in the README

### 6. Store assets and documentation

- [x] Logo: `extension/assets/extension-icon.png` (512×512), master `docs/icon/extension-icon-1024.png`. Raycast style (see `docs/icon/raycast-icon-patterns.md`): full-bleed tile, radius 4.75/22, diagonal gradient `#8A6BE6 → #2A1C78`, speaker + microphone glyph with a light gradient, no badge. Figma frame 9:852
- [x] README rewritten from scratch (still missing: Switch on Connect, the 1–5 limit, cycle includes Switch on Connect devices): what it does, how priorities and manual choices work, Background Refresh setup, hotkeys for the cycle commands, the conflict with "Set Audio Device", "Based on Set Audio Device by benvp (MIT)"
- [x] CHANGELOG from scratch (add Switch on Connect and 1–5 before release): one entry `## [Initial Version] - {PR_MERGE_DATE}`; drop the upstream history
- [x] `metadata/` screenshots: retaken Nov 28 at 2000×1250, `ray lint` passes (was: retake at 2000×1250 with Capture Window → Save to Metadata; replace "3-menu-last" with Input Device, retake "6-commands-list" without other commands or drop it; add a pinned volume to shot 1) (the three upstream screenshots show the old UI): Raycast window capture, 2000×1250 PNG, up to 6, light or consistent theme, no personal device names you do not want public
  - Plan, requirements and shot list: `docs/screenshots.md`

### 6b. GitHub repository (version 1.0 only, no history)

The public repository starts at 1.0. The local history (with old notes, the earlier icon set and personal commit metadata) stays on this Mac.

- [x] Commit author: `Oda <neideltern@icloud.com>`, set in this repository's `git config`. No `Co-Authored-By` or other AI attribution in commit messages
- [x] Run `tools/release-github-1.0.sh "neideltern@icloud.com"`: keeps the local history on `archive/pre-1.0`, makes `main` a single commit "Priority Audio Switch 1.0" with no parents, and checks it for old icon names, personal device names and paths
- [x] Check the commit: `git log --format='%an <%ae> | %cn <%ce>'`, no `Co-Authored-By`, `git show --stat`
- [ ] Create the repository on GitHub and publish `main` (VS Code: Source Control → Publish Branch → public); replace `<repository URL>` in `README.md`
- [ ] Continue all later work on top of `main`; never push `archive/pre-1.0`, never `git push --all`

### Review fixes (PR raycast/extensions#34101, Greptile)

- [x] Stage 1: forms save before closing, missed device change retried, `$schema`, `showFailureToast`, dev files out of `extension/`
- [x] Stage 2: unambiguous name matching, no duplicate ranks after a UID change, stale automatic runs skipped
- [x] Stage 3: `useCachedPromise` in the device list
- [x] Stage 4: Swift package (extensions-swift-tools) replaces `assets/audio-devices` and `assets/sound-control`
- [x] Stage 5: hardware test of the Swift build (switching, system sounds, volume, mute, Bluetooth, USB, sleep)
- [ ] Update the PR (`npm run publish`), reply to each finding, Retrigger Greptile, Ready for review

### 7. Submission

- [x] Keep files that do not belong in the Store out of the published folder: the extension lives in `extension/`, and `CLAUDE.md`, `TODO.md`, `UPSTREAM.md`, `docs/` stay at the repo root (`npm run publish` copies the whole folder it runs in and ignores `.gitignore`)
- [ ] Before publishing: `rm -rf extension/swift/.raycast-swift-build extension/swift/.build extension/assets/compiled_raycast_swift` and `find extension -name .DS_Store -delete` (macOS recreates them; publish copies ignored files too)
- [ ] `npm run build` (`ray build`), `npm run lint` in `extension/`, `npm test` in the root; then `npm run publish` (opens a PR to raycast/extensions; `author` = `Neideltern`)
- [ ] Answer review comments; after merge, update `CHANGELOG.md` and run `npx @raycast/api@latest pull-contributions` before the next change
- [ ] After release: disable or uninstall the dev build and the original "Set Audio Device" on your own Mac
