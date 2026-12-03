# JamMan Card Tool 3.145.53

## Ruhigeres Scrubben

- **Mausrad im Ton ist standardmäßig aus.** Die Bewegung ließ sich nicht ruhig genug
  einstellen — wer sie will, setzt `JAMMAN_MAUSRAD=1`.
- **Ziehen** in der Spur, **← / →** (Viertelsekunde, mit Umschalt 5 Sekunden) und die **vier
  Knöpfe** unter der Welle bleiben.
- Beim Springen wird die Wellenform vollständig neu gezeichnet: Der Cursorstrich kann damit
  nicht mehr verschwinden.

Am Programm selbst ändert sich nichts.

## Wie diese Fassung geprüft wurde

- **10 Einzeltests** prüfen die Regeln und Helfer des Programms.
- **7 Tonprüfungen** laufen im Bau mit ffmpeg und ffprobe.
- **Linux:** das `.deb` wird entpackt, der Startbefehl und die Metadaten geprüft und das Fenster unter einer virtuellen Anzeige gestartet.
- **Testkarte:** eine Karte mit zwei Patches wird angelegt und gelesen; das Werkzeug muß beide finden.
- **Homebrew:** der Eintrag wird beim Veröffentlichen fortgeschrieben, damit `brew install` sofort wieder geht.
