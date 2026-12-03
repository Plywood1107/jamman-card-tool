# JamMan Card Tool 3.145.48

## Space bar, zoom and scrolling in the waveform

Two things that were missing when working with many patches.

- **Space** starts the selected patch and stops it again with the same key. It works
  everywhere in the window — only in text fields it stays a space.
- **Waveform:** the **mouse wheel zooms** in and out, **Shift + wheel** scrolls, the **arrow
  keys `←`/`→`** scroll, **`+`/`-`** zoom, **`Home`/`End`** jump to start and end. A click hits
  the right position even when zoomed, and the red marker stays visible.
- The **self test** now also checks the zoom and scroll arithmetic — in four steps, so that
  click, marker and picture mean the same position.

The hints below the window name both in the chosen language.

## How this release was checked

- **10 unit tests** check the rules and helpers of the program.
- **7 audio checks** run in the build with ffmpeg and ffprobe.
- **Linux:** the `.deb` is unpacked, its start command and metadata are checked, and the window is started under a virtual display.
- **Test card:** a card with two patches is created and read; the tool has to find both.
- **Homebrew:** the entry is updated during the release, so `brew install` works right away.
