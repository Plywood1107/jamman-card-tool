# JamMan Card Tool 3.145.54

## Der Cursor bleibt sichtbar

Beim Springen im Ton wurde bei jedem Schritt die **ganze Wellenform gelöscht und neu
gezeichnet** — der rote Strich entstand erst danach, und für einen Augenblick war er weg.
Das war bei jedem Sprung zu sehen, auch bei den feinen Pfeiltasten-Schritten.

Jetzt bleibt die Wellenform stehen; nur der Strich wandert. Fehlt er (erste Anzeige oder nach
einem Patchwechsel), wird er neu angelegt. **Gelöscht wird beim Springen nichts mehr.**

Unverändert: **Ziehen** in der Spur, **← / →** (Viertelsekunde, mit Umschalt 5 Sekunden), die
**vier Knöpfe** und die **Leertaste**.

## Wie diese Fassung geprüft wurde

- **10 Einzeltests** prüfen die Regeln und Helfer des Programms.
- **7 Tonprüfungen** laufen im Bau mit ffmpeg und ffprobe.
- **Linux:** das `.deb` wird entpackt, der Startbefehl und die Metadaten geprüft und das Fenster unter einer virtuellen Anzeige gestartet.
- **Testkarte:** eine Karte mit zwei Patches wird angelegt und gelesen; das Werkzeug muß beide finden.
- **Homebrew:** der Eintrag wird beim Veröffentlichen fortgeschrieben, damit `brew install` sofort wieder geht.
