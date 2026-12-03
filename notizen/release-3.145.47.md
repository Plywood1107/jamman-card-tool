# JamMan Card Tool 3.145.47

## Der Bau prüft jetzt, was er ausliefert

Am Programm hat sich nichts geändert — an der Sicherheit, mit der es zu euch kommt, desto mehr.

- **Zehn Einzeltests** prüfen die Helfer des Werkzeugs: Fassungsnummer, Werkzeugsuche,
  Pfad-Auflösung (auch Verknüpfungen), Sprachwahl.
- **Sieben Tonprüfungen** laufen im Bau mit `ffmpeg` und `ffprobe` — genau die Stelle, an der
  eine ausgelieferte Fassung einmal auf einem Rechner ohne diese Programme abbrach.
- Eine **Testkarte mit zwei Patches** wird gelesen; das Werkzeug muß sie erkennen.
- Der **Homebrew-Eintrag** wird beim Veröffentlichen selbst fortgeschrieben. `brew install`
  geht damit sofort nach jeder Fassung — vorher lief es in einen Fehler, wenn die vorige
  Fassung schon aufgeräumt war.

Zusätzlich liegen im Projekt jetzt eine Sicherheitsrichtlinie (`SECURITY.md`) und Hinweise für
Mitarbeit (`CONTRIBUTING.md`).

## Wie diese Fassung geprüft wurde

- **10 Einzeltests** prüfen die Regeln und Helfer des Programms.
- **7 Tonprüfungen** laufen im Bau mit ffmpeg und ffprobe.
- **Linux:** das `.deb` wird entpackt, der Startbefehl und die Metadaten geprüft und das Fenster unter einer virtuellen Anzeige gestartet.
- **Testkarte:** eine Karte mit zwei Patches wird angelegt und gelesen; das Werkzeug muß beide finden.
- **Homebrew:** der Eintrag wird beim Veröffentlichen fortgeschrieben, damit `brew install` sofort wieder geht.
