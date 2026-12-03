# JamMan Card Tool 3.145.50

## Waveform with a buffer — no more waiting

When browsing a card with many patches, the waveform was fetched from the file each time.
On a card or a USB connection that costs seconds.

- **Buffer:** every waveform is fetched **once** and kept. Selecting the patch again shows it
  instantly. Measured on a USB stick: **cold 2.62 s, warm 0.000 s**.
- **Two stages:** selecting a patch shows the coarse wave at once; the fine values for zooming
  (3600 instead of 900) are loaded **in the background**. The window stays usable even when
  the card is slow.
- Eight waveforms stay in the buffer — one screenful of patches.

Unchanged: **space** plays and stops, the **wheel zooms**, `←`/`→` scrolls, `+`/`-` zooms,
`Home`/`End` jumps.

## How this release was checked

- **10 unit tests** check the rules and helpers of the program.
- **7 audio checks** run in the build with ffmpeg and ffprobe.
- **Linux:** the `.deb` is unpacked, its start command and metadata are checked, and the window is started under a virtual display.
- **Test card:** a card with two patches is created and read; the tool has to find both.
- **Homebrew:** the entry is updated during the release, so `brew install` works right away.
