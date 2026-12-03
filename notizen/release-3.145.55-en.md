# JamMan Card Tool 3.145.55

## Jump inside the audio — and hear where you are

- **Space** now plays **from the cursor**. Pressed again it stops and the position stays;
  a **double press** jumps to the beginning and stops there.
- **Horizontal zoom** for long patches: the `−` / `+` / `Alles` buttons next to "Jump" show
  the level (1× to 64×). A click hits the exact spot even when zoomed in.
- **Arrow keys** follow the view: one press moves half a screen pixel — about 0.02 seconds at
  1×, two ten-thousandths at 64×. Holding accelerates step by step, so you do not have to
  press for minutes.
- **Mouse in the track:** a single click sets the cursor and stops, a **double click** plays
  from there.
- **The cursor no longer disappears** when jumping — the waveform stays, only the red line moves.
- The **mouse wheel** is off by default because its movement was not calm enough
  (`JAMMAN_MAUSRAD=1` turns it on).

## A self-test that really touches everything

- Until now the self-test only pressed buttons and checkboxes. It now also operates the six
  dropdowns, the four text fields, the waveform (click, double click, drag), dragging in the
  list, context menus and the keyboard shortcuts — and it **counts**: "36 selections,
  12 entries, 12 wave clicks, 4 shortcuts, 1 drag, 8 right-clicks".
- **Audio import** is checked: a sound file is imported into a throwaway card and measured
  (length, sample rate, channels, bits).
- The dialogue offers **three levels**: "Simple (without audio)" about 8 seconds, "With audio
  test" about 10 seconds, "All languages (with audio)" about a minute.

## What the checks measured

Two presses left and right: 0.25 s each, deviation 0.000. Fast repetition is slowed down (ten
presses in a row: 3.00 → 2.60 s instead of down to 0). A click when zoomed in hits exactly
(0.00 s). Eight languages, one full run with audio each: 0 findings, 0 crashes.

## How this release was checked

- **10 unit tests** check the rules and helpers of the program.
- **8 audio checks** run in the build with ffmpeg and ffprobe.
- **Linux:** the `.deb` is unpacked, its start command and metadata are checked, and the window is started under a virtual display.
- **Test card:** a card with two patches is created and read; the tool has to find both.
- **Homebrew:** the entry is updated during the release, so `brew install` works right away.
