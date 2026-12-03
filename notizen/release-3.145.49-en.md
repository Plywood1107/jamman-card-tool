# JamMan Card Tool 3.145.49

## Translations and pictures brought up to date

A small release after the last one: the new self-test lines are now translated into all eight
languages, and the window pictures show the state of this version.

- **Space** starts the selected patch and stops it again.
- **Waveform:** the wheel zooms, `←`/`→` scrolls, `+`/`-` zooms, `Home`/`End` jumps.
  A click hits the right position even when zoomed.
- The **self test** checks the zoom and scroll arithmetic — and its messages appear in the
  chosen language.

Nothing changes in the behaviour of the program compared to 3.145.48.

## How this release was checked

- **10 unit tests** check the rules and helpers of the program.
- **7 audio checks** run in the build with ffmpeg and ffprobe.
- **Linux:** the `.deb` is unpacked, its start command and metadata are checked, and the window is started under a virtual display.
- **Test card:** a card with two patches is created and read; the tool has to find both.
- **Homebrew:** the entry is updated during the release, so `brew install` works right away.
