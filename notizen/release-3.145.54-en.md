# JamMan Card Tool 3.145.54

## The cursor stays visible

When jumping in the audio, **the whole waveform was deleted and redrawn** on every step — the
red line was created only afterwards, and for a moment it was gone. This was visible on every
jump, including the fine arrow-key steps.

Now the waveform stays; only the line moves. If it is missing (first display or after switching
patches), it is created. **Nothing is deleted when jumping anymore.**

Unchanged: **dragging** in the track, **← / →** (a quarter second, with Shift five seconds), the
**four buttons** and the **space bar**.

## How this release was checked

- **10 unit tests** check the rules and helpers of the program.
- **7 audio checks** run in the build with ffmpeg and ffprobe.
- **Linux:** the `.deb` is unpacked, its start command and metadata are checked, and the window is started under a virtual display.
- **Test card:** a card with two patches is created and read; the tool has to find both.
- **Homebrew:** the entry is updated during the release, so `brew install` works right away.
