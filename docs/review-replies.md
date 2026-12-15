# Replies to the Greptile review (raycast/extensions#34101)

Post each reply under its finding (or all of them as one comment, see the end). The fixes are in this
repository's commits `65ea76f`, `985e446`, `c8dcef8` and `20f2b7e`; the PR gets them as one squashed commit from
`npm run publish`.

---

**1. P0 Native helper bypasses Store builds**

> Fixed. Both bundled binaries are gone (`assets/sound-control` and `assets/audio-devices`). Core Audio access (device list, default device, system sounds, volume, mute) is now a Swift package in `swift/` built with extensions-swift-tools, imported from `src/audio-device.ts` with `swift:../swift`, so `ray build` compiles it from source. The `@spotxyz/macos-audio-devices` and `execa` dependencies and the copy script are removed.

**2. P1 Reconnected devices get duplicate ranks**

> Fixed. The device list now reconciles the stored priorities with the connected devices (the same `reconcile` Auto Switch uses) and stores a changed UID at once, so the actions work on the updated entry and `setPosition` moves it instead of adding a second one. The list also reloads the priorities after `applyPriorities`. Covered by a test (UID change followed by Set Priority keeps one entry).

**3. P1 Same-name devices share ranks**

> Fixed. `rankOf` falls back to the name only when the match is unambiguous: exactly one priority entry and exactly one connected device have that name, and the entry's UID is not another connected device. Otherwise it matches by UID only. Tests cover two "USB Audio Device"s (only the ranked UID gets the rank, an old-UID entry matches nobody, the unranked twin keeps Switch on Connect and does not trigger a switch).

**4. P1 Automatic work undoes manual choices**

> Fixed. Switches are now serialized per direction across commands (`src/switch-lock.ts`): a lock file in the support folder, created with the exclusive `wx` flag. `applyPriorities` runs only when no other switch is in progress (otherwise it is skipped, since that run does the same work); Select Device and Cycle wait for a running automatic switch and then apply the manual choice, so it always lands last. As a safety net, `applyPriorities` still compares the snapshot it started from with the stored one (`sameSnapshot`) and changes nothing if it is stale.

**5. P1 Failed saves lose form input**

> Fixed in both forms (Set Priority… and Customize Device). They close only after the save succeeds; a failed save keeps the form open with the entered values and shows a failure toast.

**6. P2 Second device changes miss retries**

> Fixed. A device change seen while a priority run is in progress marks the run as pending, and another run starts when the current one finishes, with the devices as they are then.

**7. P2 Development files violate Store rules**

> Fixed. `tests/`, the `test` script, `scripts/copy-icons.js` and the `@tabler/icons` dev dependency moved to my own repository (outside the extension folder). `LICENSE` is replaced by `THIRD_PARTY_NOTICES.md`, which keeps the Set Audio Device (Raycast, benvp) and Tabler Icons notices.

**8. P2 Manifest lacks required schema**

> Fixed: `"$schema": "https://www.raycast.com/schemas/extension.json"` added to `package.json`.

**9. P2 Errors miss standard actions**

> Fixed. Error toasts use `showFailureToast` (select, mute, cycle, Auto Switch, the device list and both forms), with a short message from the Swift error.

**10. P2 View duplicates shared data hooks**

> Fixed. The device list reads devices, the current device and volumes with `useCachedPromise` and calls `revalidate` every 2 s while it is open; read errors are shown in the list. Device-change handling stays separate.

---

## As a single comment

> Thanks for the review. All ten findings are addressed in the latest push:
>
> 1. Both bundled binaries are replaced by a Swift package (`swift/`, extensions-swift-tools) that `ray build` compiles from source; the npm binary dependency is removed.
> 2. The list reconciles priorities with connected devices and stores changed UIDs at once, so no duplicate entries after a UID change.
> 3. The name fallback in `rankOf` only applies when the match is unambiguous; same-name devices never share a rank.
> 4. Automatic and manual switches are serialized with a cross-process lock; a manual choice is always applied last.
> 5. Set Priority… and Customize Device close only after a successful save.
> 6. A device change seen during a run queues another run.
> 7. Tests, the icon copy script and its dependency moved out of the extension; `LICENSE` replaced by `THIRD_PARTY_NOTICES.md`.
> 8. `$schema` added.
> 9. Error toasts use `showFailureToast`.
> 10. The device list uses `useCachedPromise` with periodic `revalidate`.
>
> Unit tests for the priority logic (including the new cases) live in my repository: https://github.com/neideltern/rc-priority-audio-switch

---

## Second round (Confidence 4/5)

**P1 Automatic work undoes manual choices** (thread on `auto-switcher.ts`, lines 69–72; the code it quotes is from the earlier push)

> Fixed in the latest push. Every switch in a direction now goes through a cross-process lock (`src/switch-lock.ts`, a lock file created with the exclusive `wx` flag). `applyPriorities` runs only when the lock is free; Select Device and Cycle wait for it, so an older automatic run can no longer finish after a manual choice. In addition, an automatic run that finds a newer snapshot than the one it started from changes neither the device nor the snapshot (`sameSnapshot`).

**P2 Connection changes can be skipped** (thread on `auto-switcher.ts`, `applyPriorities`)

> Fixed. `applyPriorities` now returns whether it ran. When the open list's run is skipped because another switch holds the lock, the list tries again 500 ms later (and keeps doing so until the lock is free), so a change seen while the background command was running is applied with the devices as they are then.
