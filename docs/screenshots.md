# Store screenshots

Plan for the screenshots in `extension/metadata/`. Source: Raycast, "Prepare an Extension for Store" (https://developers.raycast.com/basics/prepare-an-extension-for-store).

## Requirements

- Up to 6 screenshots; Raycast recommends at least 3.
- PNG, 2000 × 1250 px (16:10, landscape).
- The Store has no separate dark-mode screenshots. Take all of them in one theme; do not mix light and dark.
- Same background on every screenshot, with good contrast (desktop wallpaper or the Custom Wallpaper in the Capture Window settings).
- Only Raycast in the frame, no other apps.
- No sensitive data: screenshots are public in the Store and in the raycast/extensions repository on GitHub.
- Show the commands that explain the extension best.
- Delete the three upstream screenshots (`pin-volume.png`, `set-default-input.png`, `set-input-device.png`).
- README media, if any, goes in `extension/media/`, not in `metadata/`.

## How to capture

1. In Raycast, find **Capture Window** (part of the core Raycast extension) and give it a hotkey.
2. Run `npm run dev` in `extension/` and open the command to capture. Capture Window hides development-only elements.
3. Press the hotkey, tick **Save to Metadata**, capture. The file lands in `extension/metadata/`.

## Shot list

| #   | Command and state                                                                                                                                                                                                                                 | What it shows                                                                                                        |
| --- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------- |
| 1   | **Output Device** list: current device (green, filled icon), priorities 1–3, a Switch on Connect device (bolt), a device without priority (dashed circle), a ranked device that is not connected (dimmed, "Not connected"), a pinned volume badge | The whole idea at a glance                                                                                           |
| 2   | Action panel (⌘K) on a connected device                                                                                                                                                                                                           | Switch on Connect, Set as Top Priority, Raise / Lower, Set Priority…, Pin Volume, Mute, Customize, Hide in one place |
| 3   | **Set Priority…** with the dropdown open                                                                                                                                                                                                          | Switch on Connect, 1–5, Not Set                                                                                      |
| 4   | **Input Device** list ranked differently from output (e.g. desk microphone 1, MacBook 2, AirPods microphone last)                                                                                                                                 | Input and output have separate lists                                                                                 |
| 5   | **Customize Device** with a new name and the icon dropdown open                                                                                                                                                                                   | Custom names, the Tabler icon pool, "Default (…)"                                                                    |
| 6   | Root search for "Priority Audio Switch"                                                                                                                                                                                                           | All commands, hotkeys on Cycle Output / Input, the Enable Auto Switch subtitle ("Output: … \| Input: …")             |

If only three: 1, 3 and 4. The Cycle toast cannot be captured (no-view command).

## Before capturing

- Rename devices with personal names in Customize Device (e.g. a renamed "Jane’s Pods" → "AirPods Pro", the monitor model → "Monitor").
- Hide devices that add noise (virtual devices and similar).
- Prepare the states: Bluetooth headphones connected (Switch on Connect), one pinned volume, one ranked device disconnected.
- Choose one theme and one wallpaper for all shots.
- Check that the Tabler icons are tinted correctly in that theme (green current device, dimmed disconnected devices).
- After capturing, check the sizes: `sips -g pixelWidth -g pixelHeight extension/metadata/*.png`.
