#!/bin/bash
# Gesamtprüfung des Werkzeugs — ein Doppelklick, alle Prüfungen.
cd "$(dirname "$0")" || exit 1
PY="/Library/Frameworks/Python.framework/Versions/3.15/bin/python3"
[ -x "$PY" ] || PY="python3"
exec "$PY" ../werkzeuge/pruefe_jamman.py "$@"
