# JamMan Card Tool 3.145.52

## Im Ton scrubben — mit Mausrad, Ziehen und Pfeiltasten

Beim Anhören eines langen Patches wollte man bisher an eine Stelle springen, ohne die Spur zu
verlassen. Jetzt geht das:

- **Mausrad** über der Wellenform schiebt den Cursor durch das Stück.
  (Auf macOS meldet Tk das Scrollen als Touchpad-Ereignis — erst diese Bindung macht es nutzbar.)
- **Ziehen in der Spur:** der Cursor folgt dem Zeiger.
- **← / →** springen um eine Viertelsekunde, mit **Umschalt** um 5 Sekunden.
- **Vier Knöpfe** unter der Welle: 10 s zurück, 1 s zurück, 1 s vor, 10 s vor.
- **Leertaste** spielt und hält an, wie bisher.

Während des Bewegens ruht der Ton; **350 ms nach dem letzten Schritt** spielt er von der neuen
Stelle weiter. Der Cursor flackert nicht mehr, und er erreicht das Ende des Stücks.

Gemessen mit einem eigenen Prüflauf: 30 Scrollschwünge → Cursor läuft gleichmäßig von 1,0 s bis
ans Ende, keine Rücksprünge, kein fehlender Cursorstrich.

## Wie diese Fassung geprüft wurde

- **10 Einzeltests** prüfen die Regeln und Helfer des Programms.
- **7 Tonprüfungen** laufen im Bau mit ffmpeg und ffprobe.
- **Linux:** das `.deb` wird entpackt, der Startbefehl und die Metadaten geprüft und das Fenster unter einer virtuellen Anzeige gestartet.
- **Testkarte:** eine Karte mit zwei Patches wird angelegt und gelesen; das Werkzeug muß beide finden.
- **Homebrew:** der Eintrag wird beim Veröffentlichen fortgeschrieben, damit `brew install` sofort wieder geht.
