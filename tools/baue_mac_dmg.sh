#!/bin/bash
# Baut ein DMG für das JamMan Card Tool: ziehen nach »Programme«, fertig.
#
# Anlaß 1.12.2026: Julius — »lässt sich auch ein komfortabler jamman installer für mac und
# win realisieren«. Bisher gab es nur ein ZIP zum Entpacken.
#
# Was das DMG bequem macht:
#   · das fertige Bündel »JamMan Card Tool.app« (Doppelklick startet es)
#   · die Programmdateien daneben — das Bündel sucht sie neben sich
#   · eine Verknüpfung auf »Programme« zum Ziehen
#   · eine kurze Anleitung, auch für den ersten Start (Rechtsklick → Öffnen)
#
# Aufruf: tools/baue_mac_dmg.sh <Zielordner> [Fassung]
# Ergebnis: <Ziel>/JamMan-Card-Tool-macos.dmg
set -euo pipefail

HIER=$(cd "$(dirname "$0")/.." && pwd)
ZIEL=${1:-$HIER/bau}
FASSUNG=${2:-$(python3 - "$HIER/.jamman/jamman.py" <<'PY'
import re, sys, pathlib
t = pathlib.Path(sys.argv[1]).read_text(encoding="utf-8")
print(re.search(r'FASSUNG = "([0-9.]+)', t).group(1))
PY
)}
echo "Fassung: $FASSUNG"

ARBEIT=$(mktemp -d)
trap 'rm -rf "$ARBEIT"' EXIT
INHALT="$ARBEIT/JamMan Card Tool"
mkdir -p "$INHALT"

# Programmdateien — nur was gebraucht wird, keine Protokolle, kein __pycache__
mkdir -p "$INHALT/.jamman"
for datei in "$HIER"/.jamman/*.py; do cp "$datei" "$INHALT/.jamman/"; done
[ -d "$HIER/.jamman/docs" ] && cp -R "$HIER/.jamman/docs" "$INHALT/.jamman/docs"
cp "$HIER/JamMan-macOS.command" "$HIER/LICENSE" "$HIER/README.de.md" "$HIER/README.md" "$INHALT/"
cp -R "$HIER/Hilfe-Help-Aide-Ayuda-帮助" "$INHALT/"
cp -R "$HIER/JamMan Card Tool.app" "$INHALT/"
chmod +x "$INHALT/JamMan-macOS.command" "$INHALT/JamMan Card Tool.app/Contents/MacOS/start"
find "$INHALT" \( -name "._*" -o -name "__pycache__" -o -name "*.log" \) -prune -exec rm -rf {} + 2>/dev/null || true

cat > "$INHALT/So installieren.txt" <<TXT
JamMan Card Tool $FASSUNG — so installieren
==========================================

1. »JamMan Card Tool.app« mit der Maus auf den Ordner »Programme« ziehen.
2. Das Fenster schließen. Das Programm steht jetzt im Programme-Ordner.

Beim ersten Start
-----------------
macOS sagt: »… kann nicht geöffnet werden, weil Apple nicht prüfen kann«.
Das ist normal für Programme, die nicht bei Apple angemeldet sind.

   Rechtsklick auf das Symbol → »Öffnen« → im Dialog noch einmal »Öffnen«.

Danach startet es mit Doppelklick.

Wichtig
-------
Die Programmdateien müssen neben dem Programm liegen. Wenn du das Bündel
verschiebst, verschiebe den ganzen Ordner — nicht nur das Symbol.

Nötig ist Python 3 mit tkinter (auf dem Mac meist schon vorhanden).
Für MP3 und M4A zusätzlich ffmpeg (brew install ffmpeg) — WAV geht ohne.

Quelltext: https://github.com/Suilui1/jamman-card-tool
TXT

ln -s /Applications "$INHALT/Programme"

mkdir -p "$ZIEL"
DMG="$ZIEL/JamMan-Card-Tool-macos.dmg"
rm -f "$DMG"
hdiutil create -quiet -volname "JamMan Card Tool $FASSUNG" -srcfolder "$INHALT" \
        -ov -format UDZO "$DMG"
echo "DMG: $DMG ($(du -h "$DMG" | cut -f1))"
hdiutil imageinfo "$DMG" | grep -E "^Format:|^Total Bytes" | head -2
