#!/bin/bash
# Hörversuch: sagt VoiceOver native Knöpfe an — und unsere gezeichneten?
# Doppelklick genügt. Dieses Skript schreibt ein Protokoll und hält das Fenster offen,
# damit man Fehler sehen kann (29.11.2026: „ein fenster hat sich nicht geöffnet").
HIER="$(cd "$(dirname "$0")" && pwd)"
LOG="$HIER/Hoerversuch-log.txt"
: > "$LOG"
{
    echo "Hörversuch — $(date '+%d.%m.%Y %H:%M:%S')"
    echo "Ordner: $HIER"
    echo "Benutzer: $(whoami)"
    echo
} >> "$LOG" 2>&1

PY="/Library/Frameworks/Python.framework/Versions/3.15/bin/python3"
echo "Python: $PY" >> "$LOG"
if [ ! -x "$PY" ]; then
    echo "FEHLER: Python mit Tk fehlt an dieser Stelle." >> "$LOG"
    echo
    echo "Python mit Tk nicht gefunden:"
    echo "  $PY"
    echo "Bitte diese Zeile an Julius schicken — oder im Terminal starten:"
    echo "  python3 \"$HIER/../werkzeuge/pruefe_voiceover.py\""
    read -r -p "Enter zum Schließen… " _
    exit 1
fi
"$PY" -c "import tkinter; print('Tk', tkinter.TkVersion)" >> "$LOG" 2>&1

cd "$HIER" || exit 1
"$PY" "$HIER/../werkzeuge/pruefe_voiceover.py" >> "$LOG" 2>&1
STAND=$?
echo "Rückgabe des Versuchs: $STAND" >> "$LOG"
if [ "$STAND" -ne 0 ]; then
    echo
    echo "Der Versuch ist mit einem Fehler beendet worden (Rückgabe $STAND)."
    echo "Protokoll: $LOG"
    tail -20 "$LOG"
    read -r -p "Enter zum Schließen… " _
fi
