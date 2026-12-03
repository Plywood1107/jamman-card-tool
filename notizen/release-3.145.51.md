# JamMan Card Tool 3.145.51

## Der Selbsttest mißt jetzt die Latenz

Bisher zeigte der Selbsttest nur, ob etwas funktioniert — nicht, **wie schnell**. Beim Blättern
durch eine Karte ist aber genau das die Frage.

- Der Selbsttest holt die Wellenform einer **30-Sekunden-Datei** und nennt beide Zeiten:
  **kalt** (Puffer leer) und **warm** (Puffer gefüllt). Gemessen auf diesem Rechner:
  0,16 s kalt · 0,000 s warm.
- Ist der Datenträger langsam, steht dort ein **Hinweis** mit der gemessenen Zeit.
- Geprüft wird außerdem, ob die **Tasten** der neuen Funktionen wirklich am Fenster hängen:
  Leertaste, `+`/`-`, `←`/`→`, `Home`/`End`.
- Die Welle wird je Bildpunkt zusammengefaßt (größter Ausschlag). Das Rollen bleibt damit bei
  jedem Zoom gleich schnell — gemessen 0,2 bis 1,8 ms je Neuzeichnen.

Alle Meldungen erscheinen in der gewählten Sprache.

## Der Selbsttest prüft jetzt alle acht Sprachen

In der Liste der geprüften Sprachen standen fest fünf: Deutsch, Englisch, Französisch,
Spanisch, Chinesisch. Italienisch, Portugiesisch und Japanisch waren später dazugekommen und
wurden **nie** im Fenster geprüft. Jetzt gilt die Sprachtabelle des Programms: alle acht,
jede in einem eigenen Prozeß, jede mit dem vollen Knopfdurchlauf.

## Wie diese Fassung geprüft wurde

- **10 Einzeltests** prüfen die Regeln und Helfer des Programms.
- **7 Tonprüfungen** laufen im Bau mit ffmpeg und ffprobe.
- **Linux:** das `.deb` wird entpackt, der Startbefehl und die Metadaten geprüft und das Fenster unter einer virtuellen Anzeige gestartet.
- **Testkarte:** eine Karte mit zwei Patches wird angelegt und gelesen; das Werkzeug muß beide finden.
- **Homebrew:** der Eintrag wird beim Veröffentlichen fortgeschrieben, damit `brew install` sofort wieder geht.
