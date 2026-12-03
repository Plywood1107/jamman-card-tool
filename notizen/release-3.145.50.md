# JamMan Card Tool 3.145.50

## Wellenform mit Puffer — kein Warten mehr

Beim Blättern durch eine Karte mit vielen Patches wurde die Wellenform jedes Mal neu aus der
Datei geholt. Auf einer Karte oder einem USB-Anschluß kostet das Sekunden.

- **Puffer:** Jede Wellenform wird **einmal** geholt und behalten. Beim zweiten Anwählen ist
  sie sofort da. Gemessen auf einem USB-Stick: **kalt 2,62 s, warm 0,000 s**.
- **Zweistufig:** Beim Anwählen erscheint sofort die grobe Welle; die feinen Werte für den
  Zoom (3600 statt 900) werden **im Hintergrund** nachgeladen. Das Fenster bleibt bedienbar,
  auch wenn die Karte langsam ist.
- Acht Wellenformen bleiben im Puffer — eine Bildschirmseite Patches.

Dazu unverändert: **Leertaste** spielt und hält an, **Mausrad zoomt**, `←`/`→` rollt,
`+`/`-` zoomt, `Home`/`End` springt.

## Wie diese Fassung geprüft wurde

- **10 Einzeltests** prüfen die Regeln und Helfer des Programms.
- **7 Tonprüfungen** laufen im Bau mit ffmpeg und ffprobe.
- **Linux:** das `.deb` wird entpackt, der Startbefehl und die Metadaten geprüft und das Fenster unter einer virtuellen Anzeige gestartet.
- **Testkarte:** eine Karte mit zwei Patches wird angelegt und gelesen; das Werkzeug muß beide finden.
- **Homebrew:** der Eintrag wird beim Veröffentlichen fortgeschrieben, damit `brew install` sofort wieder geht.
