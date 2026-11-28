# Priority Audio Switch

A Raycast extension that switches your audio input and output devices by priority. Rank your devices once, and Raycast keeps you on the best one that is connected. A device you pick by hand stays until something connects or disconnects.

The extension itself, with its full description, lives in [`extension/`](extension/README.md). This page covers the repository and how to install the extension from source.

## Install without the Raycast Store

You need:

- a Mac with Apple silicon (Intel Macs are not supported)
- [Raycast](https://www.raycast.com)
- [Node.js](https://nodejs.org) 22.14 or later, with npm

Then run:

```bash
git clone https://github.com/neideltern/rc-priority-audio-switch.git
cd rc-priority-audio-switch/extension
npm install
npm run dev
```

`npm run dev` builds the extension and adds it to Raycast. Stop it with Ctrl+C once the commands show up in Raycast; the extension stays installed.

After that:

1. Open **Output Device** or **Input Device** in Raycast and rank your devices.
2. Turn on **Background Refresh** for **Enable Auto Switch** in Raycast Settings → Extensions → Priority Audio Switch. Without it, nothing switches automatically.
3. Optional: give **Cycle Output Device** and **Cycle Input Device** a hotkey.

If you also use the Store extension Set Audio Device, turn off its enforce commands so the two don't switch against each other.

### Updating

```bash
cd rc-priority-audio-switch
git pull
cd extension
npm install
npm run dev
```

Your priorities and device settings are kept.

### Removing

In Raycast, open the extension's settings and choose **Uninstall Extension**, then delete the folder.

## Repository layout

| Path          | What it is                                                              |
| ------------- | ----------------------------------------------------------------------- |
| `extension/`  | The Raycast extension. This folder is what gets published to the Store. |
| `docs/`       | Notes for the Store submission, such as the pull request description.   |
| `TODO.md`     | Open work and release checklist.                                        |
| `CLAUDE.md`   | Project context for Claude Code.                                        |
| `UPSTREAM.md` | Where the code was forked from.                                         |
| `tests/`      | Unit tests for the priority logic in `extension/src/priority/`.          |
| `tools/`      | Development scripts: icon copy, the GitHub 1.0 release.                 |

To publish, run `npm run publish` from `extension/`. Raycast copies that whole folder, so keep anything that should not ship outside of it.

## Development

Tests and the icon copy are development tools, so they live in the repository root, outside the published `extension/`. Run `npm install` once in both places. Then, in the root:

```bash
npm test
npm run copy-icons
```

`npm run copy-icons` copies the Tabler icons listed in `tools/copy-icons.js` into `extension/assets/icons/`; commit the result.

In `extension/`:

```bash
npm run lint
npm run build
```

`npm run build-sound-control` (in `extension/`) compiles `swift/sound-control.swift` into `assets/sound-control` when the Swift source changes (needs Xcode or the Command Line Tools).

## Credits and license

Priority Audio Switch started as a fork of [Set Audio Device](https://www.raycast.com/benvp/audio-device) by Benjamin von Polheim (benvp) and contributors. MIT licensed, see [LICENSE](LICENSE).
