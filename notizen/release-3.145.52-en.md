# JamMan Card Tool 3.145.52

## Scrub through the audio — with wheel, dragging and arrow keys

While listening to a long patch you wanted to jump somewhere without leaving the track. Now
that works:

- **Mouse wheel** over the waveform moves the cursor through the patch.
  (On macOS Tk reports scrolling as a touchpad event — only this binding makes it usable.)
- **Drag in the track:** the cursor follows the pointer.
- **← / →** jump a quarter second, with **Shift** five seconds.
- **Four buttons** below the wave: 10 s back, 1 s back, 1 s forward, 10 s forward.
- **Space** plays and stops, as before.

While moving, the audio rests; **350 ms after the last step** it continues from the new
position. The cursor no longer flickers and it reaches the end of the patch.

Measured with our own test run: 30 scroll bursts — the cursor moves evenly from 1.0 s to the
end, no backward jumps, no missing cursor line.

## How this release was checked

- **10 unit tests** check the rules and helpers of the program.
- **7 audio checks** run in the build with ffmpeg and ffprobe.
- **Linux:** the `.deb` is unpacked, its start command and metadata are checked, and the window is started under a virtual display.
- **Test card:** a card with two patches is created and read; the tool has to find both.
- **Homebrew:** the entry is updated during the release, so `brew install` works right away.
