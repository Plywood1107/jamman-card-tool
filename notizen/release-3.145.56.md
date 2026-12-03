# JamMan Card Tool 3.145.56

## Ein ruhiges Ende

Nach einem grünen Selbsttest erschien am Schluß eine Reihe von Zeilen wie

    Exception ignored … Variable.__del__ …
    RuntimeError: main thread is not in main loop

Das war **kein Fehler** — beim Beenden räumt Python Anzeige-Variablen ab, nachdem die Anzeige
schon geschlossen ist, und jede meldet das einmal. Es sah aber nach einem Problem aus, und
deshalb ist es jetzt weg.

Am Werkzeug selbst ändert sich nichts: Springen im Ton, Zoom, feine Pfeiltasten und der
Selbsttest mit allen drei Stufen bleiben, wie sie in 3.145.55 beschrieben sind.

## Wie diese Fassung geprüft wurde

- **10 Einzeltests** prüfen die Regeln und Helfer des Programms.
- **8 Tonprüfungen** laufen im Bau mit ffmpeg und ffprobe.
- **Linux:** das `.deb` wird entpackt, der Startbefehl und die Metadaten geprüft und das Fenster unter einer virtuellen Anzeige gestartet.
- **Testkarte:** eine Karte mit zwei Patches wird angelegt und gelesen; das Werkzeug muß beide finden.
- **Homebrew:** der Eintrag wird beim Veröffentlichen fortgeschrieben, damit `brew install` sofort wieder geht.
