# Raycast built-in icon patterns

Reference: 227 command and extension icons from Raycast.app 2.11 (`Contents/Resources/macos-app_RaycastDesktopApp.bundle/Contents/Resources/frontend`), laid out in the Figma file in the section "Raycast built-in icons (reference)". They are Raycast's assets: for study only, never ship them.

## What the icons share

- **Full-bleed tile.** A rounded square that fills the whole canvas. No macOS app-icon padding. In the SVGs: 22 × 22 grid, tile inset 0.25, corner radius 4.75 (about 22 % of the size; on 512 px about 110 px).
- **Diagonal gradient, two stops,** top left (lighter) to bottom right (darker). System commands use gray `#888B90 → #474B52`; extensions use darker grays such as `#4C4E52 → #18191B`.
- **Subtle edge:** a 0.5 px stroke with a vertical gradient from white 10 % at the top to black 10 % at the bottom.
- **One white glyph,** filled, bold, centred. In the SVGs the glyph is a 16 px icon scaled 0.875 at offset 4: it takes about 64 % of the tile. No thin outlines, no fine detail.
- **Variants by badge, not by a new drawing:** the base glyph stays the same and a small badge sits at the bottom right (white circle with `+`, `↓`, `↑`, magnifier, `×`). Examples: Quicklinks create / export / import, Snippets create / export / import, Script create / reload / search.
- **Colour by family:** red for AI, gray for system commands (sound, sleep, lock, volume), blue for dictation and windows, purple for Quicklinks, orange for clipboard and paste, green for focus.
- **Raycast's own audio commands:** "Set Sound Output Device" is headphones and "Set Sound Input Device" a microphone, both white on the gray system gradient.

## Why the current extension icon fails

- macOS padding makes the tile smaller than every other icon in the list.
- Three ideas at once (speaker, microphone, two arrows) with thin strokes; at 16–22 px they merge into noise.
- The radial gradient with a light pink bottom reads differently from Raycast's two-stop diagonal tiles.

## Direction for the new icon

- Full-bleed tile, radius about 110 on 512, two-stop diagonal gradient in one colour family that is not taken by a Raycast system family (for example indigo/violet).
- One bold white glyph at about 64 %: the speaker (or speaker + microphone merged into one silhouette).
- The "priority / switch" idea as a badge at the bottom right, Raycast-style: a white circle with a cycle arrow or a "1".
- 0.5 px-equivalent edge stroke (about 12 px on 512) from white 10 % to black 10 %.
