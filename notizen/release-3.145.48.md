# JamMan Card Tool 3.145.48

## Leertaste, Zoom und Rollen in der Wellenform

Zwei Dinge, die beim Arbeiten mit vielen Patches fehlten.

- **Leertaste** startet den gewählten Patch und hält ihn mit demselben Druck wieder an.
  Sie wirkt im ganzen Fenster — nur in Eingabefeldern bleibt sie ein Leerzeichen.
- **Wellenform:** Das **Mausrad zoomt** hinein und heraus, **Umschalt + Mausrad** rollt,
  die **Pfeiltasten `←`/`→`** rollen, **`+`/`-`** zoomen, **`Home`/`End`** springen an Anfang
  und Ende. Ein Klick trifft auch im Zoom die richtige Stelle, und die rote Marke bleibt
  sichtbar.
- Der **Selbsttest** prüft jetzt auch das Rechnen von Zoom und Rollen — in vier Stufen, damit
  Klick, Marke und Bild dieselbe Stelle meinen.

Die Hinweise unter dem Fenster nennen beides in der gewählten Sprache.

## Wie diese Fassung geprüft wurde

- **10 Einzeltests** prüfen die Regeln und Helfer des Programms.
- **7 Tonprüfungen** laufen im Bau mit ffmpeg und ffprobe.
- **Linux:** das `.deb` wird entpackt, der Startbefehl und die Metadaten geprüft und das Fenster unter einer virtuellen Anzeige gestartet.
- **Testkarte:** eine Karte mit zwei Patches wird angelegt und gelesen; das Werkzeug muß beide finden.
- **Homebrew:** der Eintrag wird beim Veröffentlichen fortgeschrieben, damit `brew install` sofort wieder geht.
