# JamMan Card Tool 3.145.51

## The self test now measures latency

So far the self test only showed whether something works — not **how fast**. When browsing a
card, that is exactly the question.

- The self test fetches the waveform of a **30-second file** and reports both times:
  **cold** (empty buffer) and **warm** (filled buffer). Measured on this machine:
  0.16 s cold · 0.000 s warm.
- If the medium is slow, a **note** with the measured time appears.
- It also checks that the **keys** of the new functions are really bound to the window:
  space, `+`/`-`, `←`/`→`, `Home`/`End`.
- The wave is summarised per pixel (largest peak), so scrolling stays equally fast at every
  zoom level — measured 0.2 to 1.8 ms per redraw.

All messages appear in the chosen language.

## The self test now covers all eight languages

The list of tested languages was fixed at five: German, English, French, Spanish, Chinese.
Italian, Portuguese and Japanese were added later and were **never** tested in the window. Now
the program's own language table applies: all eight, each in its own process, each with the
full button walkthrough.

## How this release was checked

- **10 unit tests** check the rules and helpers of the program.
- **7 audio checks** run in the build with ffmpeg and ffprobe.
- **Linux:** the `.deb` is unpacked, its start command and metadata are checked, and the window is started under a virtual display.
- **Test card:** a card with two patches is created and read; the tool has to find both.
- **Homebrew:** the entry is updated during the release, so `brew install` works right away.
