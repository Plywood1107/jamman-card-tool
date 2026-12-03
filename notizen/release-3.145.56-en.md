# JamMan Card Tool 3.145.56

## A quiet ending

After a green self-test, a series of lines used to appear at the end, such as

    Exception ignored … Variable.__del__ …
    RuntimeError: main thread is not in main loop

That was **not an error** — on exit, Python cleans up display variables after the display is
already closed, and each one reports it once. It looked like a problem, though, and so it is
gone now.

Nothing changes in the tool itself: jumping inside the audio, zoom, fine arrow keys and the
self-test with all three levels stay as described for 3.145.55.

## How this release was checked

- **10 unit tests** check the rules and helpers of the program.
- **8 audio checks** run in the build with ffmpeg and ffprobe.
- **Linux:** the `.deb` is unpacked, its start command and metadata are checked, and the window is started under a virtual display.
- **Test card:** a card with two patches is created and read; the tool has to find both.
- **Homebrew:** the entry is updated during the release, so `brew install` works right away.
