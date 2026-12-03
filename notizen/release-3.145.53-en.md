# JamMan Card Tool 3.145.53

## Calmer scrubbing

- **The mouse wheel in the audio is off by default.** Its movement could not be made calm
  enough — anyone who wants it sets `JAMMAN_MAUSRAD=1`.
- **Drag** in the track, **← / →** (a quarter second, with Shift five seconds) and the **four
  buttons** below the wave stay.
- On a jump the waveform is redrawn completely: the cursor line can no longer disappear.

Nothing changes in the program itself.

## How this release was checked

- **10 unit tests** check the rules and helpers of the program.
- **7 audio checks** run in the build with ffmpeg and ffprobe.
- **Linux:** the `.deb` is unpacked, its start command and metadata are checked, and the window is started under a virtual display.
- **Test card:** a card with two patches is created and read; the tool has to find both.
- **Homebrew:** the entry is updated during the release, so `brew install` works right away.
