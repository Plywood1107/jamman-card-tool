# JamMan Card Tool 3.145.47

## The build now checks what it ships

Nothing changed in the program itself — quite a bit changed in how safely it reaches you.

- **Ten unit tests** check the tool's helpers: version, tool lookup, path resolution
  (including symlinks), language selection.
- **Seven audio checks** run in the build with `ffmpeg` and `ffprobe` — exactly the place where
  a shipped version once broke on a machine without these programs.
- A **test card with two patches** is read; the tool has to recognise it.
- The **Homebrew entry** is updated by the build itself. `brew install` therefore works right
  after every release — before, it hit an error once the previous release had been cleaned up.

The project now also carries a security policy (`SECURITY.md`) and contribution notes
(`CONTRIBUTING.md`).

## How this release was checked

- **10 unit tests** check the rules and helpers of the program.
- **7 audio checks** run in the build with ffmpeg and ffprobe.
- **Linux:** the `.deb` is unpacked, its start command and metadata are checked, and the window is started under a virtual display.
- **Test card:** a card with two patches is created and read; the tool has to find both.
- **Homebrew:** the entry is updated during the release, so `brew install` works right away.
