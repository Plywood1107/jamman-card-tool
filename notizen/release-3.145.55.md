# JamMan Card Tool 3.145.55

## Im Ton springen — und dabei hören, wo man ist

- **Leertaste** spielt jetzt **ab der Cursorstelle**. Noch einmal gedrückt hält sie an, und die
  Stelle bleibt stehen; ein **Doppeldruck** springt an den Anfang und hält an.
- **Breiten-Zoom** für lange Patches: die Knöpfe `−` / `+` / `Alles` neben „Springen" zeigen
  die Stufe an (1× bis 64×). Ein Klick trifft auch im Zoom genau die Stelle.
- **Pfeiltasten** richten sich nach der Anzeige: ein Druck ist eine halbe Bildspalte — bei
  1× rund 0,02 Sekunden, bei 64× zwei Zehntausendstel. Gehalten wird stufenweise schneller,
  damit man nicht minutenlang drücken muß.
- **Maus in der Spur:** Einzelklick setzt den Cursor und hält an, **Doppelklick** spielt ab dort.
- **Der Cursor verschwindet nicht mehr** beim Springen — die Wellenform bleibt stehen, nur der
  rote Strich wandert.
- Das **Mausrad** ist standardmäßig aus, weil seine Bewegung nicht ruhig genug war
  (`JAMMAN_MAUSRAD=1` schaltet es ein).

## Selbsttest, der wirklich alles anfaßt

- Bisher drückte der Selbsttest nur Knöpfe und Kontrollkästchen. Jetzt bedient er **auch**
  die sechs Auswahllisten, die vier Eingabefelder, die Wellenform (Klick, Doppelklick,
  Ziehen), das Ziehen in der Liste, Rechtsklick-Menüs und die Tastenkürzel — und er
  **zählt mit**: „36 Auswahlen, 12 Eingaben, 12 Wellenklicks, 4 Kürzel, 1 Ziehversuch,
  8 Rechtsklicks".
- **Audio-Import** wird geprüft: eine Ton-Datei wird in eine Wegwerf-Karte importiert und
  nachgemessen (Dauer, Abtastrate, Kanäle, Bit).
- Der Dialog bietet **drei Stufen**: „Einfach (ohne Audio)" etwa 8 Sekunden, „Mit Audiotest"
  etwa 10 Sekunden, „Alle Sprachen (mit Audio)" etwa eine Minute.

## Was die Prüfung gemessen hat

Zwei Drücke links und rechts: 0,25 s je Druck, Abweichung 0,000. Schnelle Wiederholung wird
gebremst (zehn Drücke in Folge: 3,00 → 2,60 s statt bis 0). Klick im Zoom trifft auf 0,00 s
genau. Acht Sprachen, je ein voller Lauf mit Ton: 0 Befunde, 0 Abstürze.

## Wie diese Fassung geprüft wurde

- **10 Einzeltests** prüfen die Regeln und Helfer des Programms.
- **8 Tonprüfungen** laufen im Bau mit ffmpeg und ffprobe.
- **Linux:** das `.deb` wird entpackt, der Startbefehl und die Metadaten geprüft und das Fenster unter einer virtuellen Anzeige gestartet.
- **Testkarte:** eine Karte mit zwei Patches wird angelegt und gelesen; das Werkzeug muß beide finden.
- **Homebrew:** der Eintrag wird beim Veröffentlichen fortgeschrieben, damit `brew install` sofort wieder geht.
