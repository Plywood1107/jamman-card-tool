# JamMan Card Tool 3.145.49

## Übersetzungen und Bilder nachgezogen

Kleine Fassung nach der letzten: Die neuen Zeilen des Selbsttests sind jetzt in allen acht
Sprachen übersetzt, und die Fensterbilder zeigen den Stand dieser Fassung.

- **Leertaste** startet den gewählten Patch und hält ihn wieder an.
- **Wellenform:** Mausrad zoomt, `←`/`→` rollt, `+`/`-` zoomt, `Home`/`End` springt.
  Ein Klick trifft auch im Zoom die richtige Stelle.
- Der **Selbsttest** prüft das Rechnen von Zoom und Rollen — und seine Meldungen erscheinen
  in der gewählten Sprache.

Am Verhalten des Programms ändert sich gegenüber 3.145.48 nichts.

## Wie diese Fassung geprüft wurde

- **10 Einzeltests** prüfen die Regeln und Helfer des Programms.
- **7 Tonprüfungen** laufen im Bau mit ffmpeg und ffprobe.
- **Linux:** das `.deb` wird entpackt, der Startbefehl und die Metadaten geprüft und das Fenster unter einer virtuellen Anzeige gestartet.
- **Testkarte:** eine Karte mit zwei Patches wird angelegt und gelesen; das Werkzeug muß beide finden.
- **Homebrew:** der Eintrag wird beim Veröffentlichen fortgeschrieben, damit `brew install` sofort wieder geht.
