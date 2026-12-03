# Contributing

Thanks for wanting to help. This project is maintained by one person, so the most useful
contributions are **small, well-described and testable**.

## Before you change code

```bash
git clone https://github.com/Suilui1/REPO.git && cd REPO
```

Read `README.md` (what the program does) and `AGENTS.md` or the notes folder if present — they
explain *why* things are built the way they are.

## What we ask for

- **One change per pull request.** Not a reformat plus a fix.
- **Measure, don't guess.** If you say "faster" or "fixed", say how you measured it.
- **Keep the languages complete.** Every user-visible text exists in eight languages
  (`de en es fr it ja pt zh`). A new text without translation is reported as a defect by our
  own checks.
- **No telemetry, no network.** The program works offline; that is not negotiable.
- **Don't touch what you don't need.** Formatting-only pull requests are declined, because they
  make the history unreadable.

## Tests

```bash
python -m pip install pytest
python -m pytest tests/ -q          # unit tests
./pruefen.sh                        # everything: build, packages, pages, translations
```

The unit tests are fast and offline. `pruefen.sh` builds packages and contacts the network, so
it takes minutes.

## Pull request

Describe **what is broken today** and **how the change can be checked**. Screenshots help when
the change is visible. If a test is missing for your case, add one — that is the best part of a
contribution.

## Licence

By contributing you agree that your contribution is published under the project's licence
(MIT). You keep the copyright on your work.
