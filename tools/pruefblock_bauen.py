"""Schreibt den Abschnitt »Wie diese Fassung geprüft wurde« aus MESSUNGEN in die Ankündigung.

Anlaß 3.12.2026 (Julius: »1. 2.A dann veröffentlichen«). Der Abschnitt stand von Hand in der
Ankündigung — und Zahlen von Hand veralten still. Genau das war am selben Tag zweimal auf den
Seiten passiert (»368 MB« statt 687 MB, »ab Android 8« statt 7).

Gemessen wird, was ohne Netz und ohne Bau geht:
  · Einzeltests        — Zahl der Testfunktionen in tests/test_*.py
  · Gerätetests        — Zahl der @Test in android/app/src/androidTest (Text-App)
  · Anzeigetexte       — tests/pruefe_android_texte.py gibt seine Zahl selbst aus
  · Tonprüfungen       — Zahl in den Selbsttest-Zeilen von funktionstest (JamMan)

Aufruf:
    python3 werkzeuge/pruefblock_bauen.py notizen/release-<fassung>.md notizen/release-<fassung>-en.md

Das Skript ersetzt einen vorhandenen Abschnitt und hängt sonst einen an.
"""
from __future__ import annotations

import re
import subprocess
import sys
from pathlib import Path

WURZEL = Path(__file__).resolve().parents[1]
DE_MARKE = "## Wie diese Fassung geprüft wurde"
EN_MARKE = "## How this release was checked"


def zaehle(muster: str, *pfade: str) -> int:
    """Zählt Treffer eines Musters in den genannten Dateien."""
    summe = 0
    for p in pfade:
        for datei in WURZEL.glob(p):
            # re.M: »^def test_« steht am Zeilenanfang, nicht nur am Textanfang
            summe += len(re.findall(muster, datei.read_text(encoding="utf-8"), re.M))
    return summe


def befehl(*args: str) -> str:
    """Führt ein Prüfskript aus und gibt seine Ausgabe zurück (leer, wenn es fehlt)."""
    if not (WURZEL / args[0]).exists():
        return ""
    try:
        lauf = subprocess.run([sys.executable, *args], cwd=WURZEL,
                              capture_output=True, text=True, timeout=600)
        return lauf.stdout + lauf.stderr
    except Exception:
        return ""


def messungen() -> dict:
    """Alle Zahlen, die in den Abschnitt dürfen — jede aus einer Messung."""
    werte: dict = {}
    # Die Tests stehen in Klassen und sind deshalb eingerückt — »^def« fände keinen.
    werte["einzeltests"] = zaehle(r"^\s*def test_", "tests/test_*.py")

    if (WURZEL / "android").exists():
        werte["geraetetests"] = zaehle(r"@Test", "android/app/src/androidTest/**/*.kt")
        ausgabe = befehl("tests/pruefe_android_texte.py")
        zahl = re.search(r"(\d+)\s+Anzeigetexte", ausgabe)
        werte["anzeigetexte"] = int(zahl.group(1)) if zahl else None
        ausgabe = befehl("tests/pruefe_dialoge.py")
        zahl = re.search(r"alle\s+(\d+)\s+Prüfungen", ausgabe)
        werte["dialogpruefungen"] = int(zahl.group(1)) if zahl else None

    if (WURZEL / ".jamman").exists():
        # Tonprüfungen werden GEZÄHLT, indem der Selbsttest wirklich läuft (kein Muster im
        # Quelltext raten). Er arbeitet in einem temporären Ordner, ohne Karte und ohne Pedal.
        import importlib.util
        spec = importlib.util.spec_from_file_location("j", WURZEL / ".jamman" / "jamman.py")
        j = importlib.util.module_from_spec(spec)
        try:
            spec.loader.exec_module(j)
            in_ordnung, bericht = j.audiotest(ausgeben=False)
            werte["tonpruefungen"] = sum(1 for z in str(bericht).splitlines() if z.rstrip().endswith("ok"))
            werte["ton_in_ordnung"] = bool(in_ordnung)
        except Exception as fehler:
            print("  Tonprüfungen konnten nicht gemessen werden:", fehler)
            werte["tonpruefungen"] = None
    return werte


def zeile(text: str) -> str:
    return "- " + text


def baue_deutsch(w: dict) -> str:
    zeilen = [DE_MARKE, ""]
    if w.get("einzeltests"):
        zeilen.append(zeile("**%d Einzeltests** prüfen die Regeln und Helfer des Programms."
                            % w["einzeltests"]))
    if w.get("geraetetests"):
        teil = "**Android:** %d Gerätetests auf einem echten Emulator" % w["geraetetests"]
        weitere = []
        if w.get("dialogpruefungen"):
            weitere.append("%d Dialogprüfungen" % w["dialogpruefungen"])
        if w.get("anzeigetexte"):
            weitere.append("%d Anzeigetexte in acht Sprachen" % w["anzeigetexte"])
        if weitere:
            teil += ", " + ", ".join(weitere)
        zeilen.append(zeile(teil + "."))
    if w.get("tonpruefungen"):
        zeilen.append(zeile("**%d Tonprüfungen** laufen im Bau mit ffmpeg und ffprobe."
                            % w["tonpruefungen"]))
    # NUR was es in DIESEM Projekt wirklich gibt (3.12.2026): Für das Werkzeug gibt es keinen
    # Container-Test und keine Adressprüfung — sie hier zu behaupten wäre eine Lüge im
    # Werbetext, und genau davor schützt der gemessene Abschnitt.
    if w.get("geraetetests"):
        zeilen.append(zeile("**Linux:** das fertige Paket startet in Ubuntu 22.04 und Debian 12 "
                            "und muß nachweislich wirken."))
        zeilen.append(zeile("**macOS und Windows:** das fertige Paket wird gestartet und muß "
                            "Bildpunkte ändern."))
        zeilen.append(zeile("**Jede Download-Datei** wird nach dem Hochladen abgerufen; "
                            "antwortet eine nicht, wird die Fassung nicht ausgeliefert."))
    else:
        zeilen.append(zeile("**Linux:** das `.deb` wird entpackt, der Startbefehl und die "
                            "Metadaten geprüft und das Fenster unter einer virtuellen Anzeige "
                            "gestartet."))
        zeilen.append(zeile("**Testkarte:** eine Karte mit zwei Patches wird angelegt und "
                            "gelesen; das Werkzeug muß beide finden."))
        zeilen.append(zeile("**Homebrew:** der Eintrag wird beim Veröffentlichen "
                            "fortgeschrieben, damit `brew install` sofort wieder geht."))
    return "\n".join(zeilen) + "\n"


def baue_englisch(w: dict) -> str:
    zeilen = [EN_MARKE, ""]
    if w.get("einzeltests"):
        zeilen.append(zeile("**%d unit tests** check the rules and helpers of the program."
                            % w["einzeltests"]))
    if w.get("geraetetests"):
        teil = "**Android:** %d device tests on a real emulator" % w["geraetetests"]
        weitere = []
        if w.get("dialogpruefungen"):
            weitere.append("%d dialog checks" % w["dialogpruefungen"])
        if w.get("anzeigetexte"):
            weitere.append("%d interface texts in eight languages" % w["anzeigetexte"])
        if weitere:
            teil += ", " + ", ".join(weitere)
        zeilen.append(zeile(teil + "."))
    if w.get("tonpruefungen"):
        zeilen.append(zeile("**%d audio checks** run in the build with ffmpeg and ffprobe."
                            % w["tonpruefungen"]))
    if w.get("geraetetests"):
        zeilen.append(zeile("**Linux:** the finished package starts in Ubuntu 22.04 and Debian "
                            "12 and has to work for real."))
        zeilen.append(zeile("**macOS and Windows:** the finished package is started and has to "
                            "change pixels."))
        zeilen.append(zeile("**Every download file** is fetched after the upload; if one does "
                            "not answer, the release is not published."))
    else:
        zeilen.append(zeile("**Linux:** the `.deb` is unpacked, its start command and metadata "
                            "are checked, and the window is started under a virtual display."))
        zeilen.append(zeile("**Test card:** a card with two patches is created and read; the "
                            "tool has to find both."))
        zeilen.append(zeile("**Homebrew:** the entry is updated during the release, so "
                            "`brew install` works right away."))
    return "\n".join(zeilen) + "\n"


def ersetze(pfad: Path, marke: str, block: str) -> None:
    text = pfad.read_text(encoding="utf-8")
    if marke in text:
        kopf, rest = text.split(marke, 1)
        # Der alte Abschnitt endet an der nächsten Überschrift der ersten Ebene
        naechste = re.search(r"\n## ", "\n" + rest)
        rest = rest[naechste.start():] if naechste else ""
        text = kopf.rstrip() + "\n\n" + block + rest
    else:
        text = text.rstrip() + "\n\n" + block
    pfad.write_text(text, encoding="utf-8")


def main() -> int:
    if len(sys.argv) < 2:
        print("Aufruf: pruefblock_bauen.py <deutsch.md> [englisch.md]")
        return 2
    w = messungen()
    print("Messungen:", {k: v for k, v in w.items() if v})
    ersetze(Path(sys.argv[1]), DE_MARKE, baue_deutsch(w))
    print("  Abschnitt geschrieben:", sys.argv[1])
    if len(sys.argv) > 2:
        ersetze(Path(sys.argv[2]), EN_MARKE, baue_englisch(w))
        print("  Abschnitt geschrieben:", sys.argv[2])
    return 0


if __name__ == "__main__":
    sys.exit(main())
