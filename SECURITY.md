# Security Policy

## Supported versions

Only the **latest release** is supported. Older versions get no fixes — please update first
(`brew upgrade --cask`, the package manager, Obtainium, or the download page).

## Reporting a vulnerability

**Please do not open a public issue.**

Use GitHub's private reporting on this repository:
**Security → Report a vulnerability** (Security Advisories).
Alternatively write to **julius@julius-k.de** with the subject `Security`.

Please include:

- what the problem is and what an attacker could do,
- the version (in the app: Info → version), operating system and architecture,
- the smallest reproduction you can manage (a file, a command, a screenshot).

You will get an answer within **7 days**. If the report is valid, a fix and a release follow,
and you are named in the changelog unless you prefer not to be.

## What this software does with data

Nothing leaves the device. There is no network permission in the Android app, no account, no
telemetry. The only network use is the **update check**, which runs when you press the button
and can be ignored entirely.

That also means: the most valuable reports are about **local** issues — a redaction that leaves
text readable, a file that is written where it should not be, or a source document that gets
modified instead of copied.
