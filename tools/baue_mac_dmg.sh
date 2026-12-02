#!/bin/bash
# Baut ein DMG für das JamMan Card Tool: ziehen nach »Programme«, fertig.
#
# Anlaß 1.12.2026: Julius — »lässt sich auch ein komfortabler jamman installer für mac und
# win realisieren«. Bisher gab es nur ein ZIP zum Entpacken.
#
# Was das DMG bequem macht:
#   · das fertige Bündel »JamMan Card Tool.app« (Doppelklick startet es)
#   · die Programmdateien daneben — das Bündel sucht sie neben sich
#   · eine Verknüpfung auf »Programme« zum Ziehen
#   · eine kurze Anleitung, auch für den ersten Start (Rechtsklick → Öffnen)
#
# Aufruf: tools/baue_mac_dmg.sh <Zielordner> [Fassung]
# Ergebnis: <Ziel>/JamMan-Card-Tool-macos.dmg
set -euo pipefail

HIER=$(cd "$(dirname "$0")/.." && pwd)
ZIEL=${1:-$HIER/bau}
FASSUNG=${2:-$(python3 - "$HIER/.jamman/jamman.py" <<'PY'
import re, sys, pathlib
t = pathlib.Path(sys.argv[1]).read_text(encoding="utf-8")
print(re.search(r'FASSUNG = "([0-9.]+)', t).group(1))
PY
)}
echo "Fassung: $FASSUNG"

ARBEIT=$(mktemp -d)
trap 'rm -rf "$ARBEIT"' EXIT
INHALT="$ARBEIT/JamMan Card Tool"
mkdir -p "$INHALT"

# Programmdateien — nur was gebraucht wird, keine Protokolle, kein __pycache__
mkdir -p "$INHALT/.jamman"
for datei in "$HIER"/.jamman/*.py; do cp "$datei" "$INHALT/.jamman/"; done
[ -d "$HIER/.jamman/docs" ] && cp -R "$HIER/.jamman/docs" "$INHALT/.jamman/docs"
cp "$HIER/JamMan-macOS.command" "$HIER/LICENSE" "$HIER/README.de.md" "$HIER/README.md" "$INHALT/"
cp -R "$HIER/Hilfe-Help-Aide-Ayuda-帮助" "$INHALT/"
cp -R "$HIER/JamMan Card Tool.app" "$INHALT/"
chmod +x "$INHALT/JamMan-macOS.command" "$INHALT/JamMan Card Tool.app/Contents/MacOS/start"

# SELBSTTRAGENDES BÜNDEL (1.12.2026): Die Programmdateien kommen zusätzlich INS Bündel
# (Contents/Resources/jamman). Julius zog das Symbol aus dem DMG nach »Programme« und
# bekam »Die Programmdateien liegen nicht mehr neben dem Bündel« — zu Recht. Jetzt trägt
# das Bündel alles bei sich, und das Ziehen allein genügt.
INNEN="$INHALT/JamMan Card Tool.app/Contents/Resources/programm"
mkdir -p "$INNEN"
cp -R "$INHALT/.jamman" "$INNEN/"
cp "$HIER/JamMan-macOS.command" "$HIER/LICENSE" "$HIER/README.de.md" "$HIER/README.md" "$INNEN/"
cp -R "$HIER/Hilfe-Help-Aide-Ayuda-帮助" "$INNEN/"
chmod +x "$INNEN/JamMan-macOS.command"
# Die losen Dateien neben dem Bündel braucht es im DMG nicht mehr — sonst liegt alles
# doppelt und verwirrt (»was soll ich ziehen?«).
rm -rf "$INHALT/.jamman" "$INHALT/JamMan-macOS.command" "$INHALT/Hilfe-Help-Aide-Ayuda-帮助" \
       "$INHALT/LICENSE" "$INHALT/README.de.md" "$INHALT/README.md"
find "$INHALT" \( -name "._*" -o -name "__pycache__" -o -name "*.log" \) -prune -exec rm -rf {} + 2>/dev/null || true

cat > "$INHALT/So installieren.txt" <<TXT
JamMan Card Tool $FASSUNG — so installieren
=============================================

Zwei Wege. Der erste braucht keine Administratorrechte: dabei gehört das Programm DIR.
Beim .pkg (Weg B) läuft das Apple-Installationsprogramm als root — es braucht dein Paßwort,
und das Paket übergibt die App danach an dein Benutzerkonto.


A) Das .dmg — zum Ziehen (empfohlen: keine Administratorrechte nötig)
---------------------------------------------------------------------
1. Doppelklick auf JamMan-Card-Tool-macos.pkg.
2. macOS meldet: »… kann nicht geöffnet werden, weil Apple nicht prüfen kann, ob sie
   Schadsoftware enthält.« Darunter zwei Knöpfe: »In den Papierkorb« und »Fertig«.
   → »Fertig« wählen. (NICHT »In den Papierkorb« — der löscht das Paket.)
3. Apfelmenü → Systemeinstellungen → »Datenschutz & Sicherheit«.
   Nach unten scrollen bis zum Abschnitt »Sicherheit«.
   Dort steht die Meldung zum Paket mit dem Knopf »Dennoch öffnen«.
   → »Dennoch öffnen« drücken.
   (Der Knopf erscheint dort etwa eine Stunde lang nach dem Doppelklick.)
4. Jetzt erscheint ein ZWEITER Dialog — diesmal vom Installationsprogramm selbst.
   Auch dort »Dennoch öffnen« drücken.
5. Paßwort eingeben oder mit Touch ID bestätigen. Die Installation läuft durch.
6. Fertig: JamMan Card Tool liegt in »Programme« und startet per Doppelklick.


B) Das .pkg — der Installer-Weg (fragt nach Paßwort)
---------------------------------------------------
1. Doppelklick auf das .dmg, das Fenster öffnet sich.
2. JamMan Card Tool auf den Ordner »Programme« ziehen, Fenster schließen.
3. Beim ersten Start dasselbe wie oben ab Schritt 2: Doppelklick auf das Programm,
   »Fertig«, dann Systemeinstellungen → »Datenschutz & Sicherheit« → »Dennoch öffnen«,
   und im zweiten Dialog (vom Programm selbst) noch einmal »Dennoch öffnen«.
4. Ab jetzt startet es per Doppelklick.


Update über eine BESTEHENDE Installation
---------------------------------------
Das gilt für BEIDE Wege — für das .pkg genauso wie für das .dmg: Ist das Programm schon
installiert, genügt Doppelklick und Paßwort. Die Freigabe (Systemeinstellungen →
»Dennoch öffnen«) braucht es nur bei der ERSTEN Installation. macOS fragt nur dann
wieder, wenn das Programm zwischenzeitlich entfernt oder neu geladen wurde.

Warum das so ist
----------------
Das Programm ist nicht bei Apple angemeldet (kein Entwicklerkonto, das kostet jährlich).
macOS fragt deshalb EINMAL nach einer Freigabe. Danach fragt es nicht wieder.


Wenn etwas nicht klappt
-----------------------
· Kein »Dennoch öffnen« zu sehen: den Doppelklick wiederholen und sofort in die
  Systemeinstellungen gehen — der Knopf bleibt nur etwa eine Stunde stehen.
· Das Programm startet, zeigt aber kein Fenster: im Terminal
  »JamMan Card Tool« von Hand starten und die Meldung an den Entwickler schicken.

TXT

ln -s /Applications "$INHALT/Programme"

mkdir -p "$ZIEL"
DMG="$ZIEL/JamMan-Card-Tool-macos.dmg"
rm -f "$DMG"
hdiutil create -quiet -volname "JamMan Card Tool $FASSUNG" -srcfolder "$INHALT" \
        -ov -format UDZO "$DMG"
echo "DMG: $DMG ($(du -h "$DMG" | cut -f1))"

# PKG: Doppelklick, installiert nach /Applications.
#
# VEREINFACHT (1.12.2026): Seit das Bündel seine Programmdateien MIT SICH FÜHRT
# (Contents/Resources/jamman), braucht das Paket nur noch EINE Sache: die App in
# »Programme«. Vorher kam ein ganzer Ordner »JamMan Card Tool« mit — und der Nutzer mußte
# wissen, daß er den Ordner nicht auseinandernehmen darf. Genau dieses Wissen war die
# Ursache der Meldung »Die Programmdateien liegen nicht mehr neben dem Bündel«.
PKGROOT="$ARBEIT/pkgroot"
ZIELORDNER="$PKGROOT/JamMan Card Tool.app"
mkdir -p "$PKGROOT"
# Aus dem DMG-Inhalt nehmen, nicht aus dem Repository: Dort ist das Bündel schon
# selbsttragend (Contents/Resources/jamman). Aus dem Repository käme nur die Hülle.
ditto --norsrc --noextattr "$INHALT/JamMan Card Tool.app" "$ZIELORDNER"
find "$PKGROOT" \( -name ".DS_Store" -o -name "._*" \) -delete 2>/dev/null || true
SKRIPTE="$ARBEIT/scripts"
mkdir -p "$SKRIPTE"
cat > "$SKRIPTE/postinstall" <<'POST'
#!/bin/sh
# $3 ist der Installationsort (/Applications)
ZIEL="$3/JamMan Card Tool.app"
[ -d "$ZIEL" ] || ZIEL="/Applications/JamMan Card Tool.app"
find "$ZIEL" \( -name "._*" -o -name ".DS_Store" \) -delete 2>/dev/null || true
chmod +x "$ZIEL/Contents/MacOS/start" 2>/dev/null || true
# Ordner heißt seit 1.12.2026 »programm« (vorher »jamman«) — die alte Zeile lief ins Leere.
chmod +x "$ZIEL/Contents/Resources/programm/JamMan-macOS.command" 2>/dev/null || true
# BESITZ AN DEN NUTZER (2.12.2026): Das Installationsprogramm läuft als root; ohne diese
# Zeilen gehört die App danach root:wheel und läßt sich nur mit Paßwort ersetzen.
NUTZER="$(/usr/bin/stat -f%Su /dev/console 2>/dev/null)"
case "$NUTZER" in
  ""|root|loginwindow) ;;
  *) /usr/sbin/chown -R "$NUTZER" "$ZIEL" 2>/dev/null ;;
esac
exit 0
POST
chmod 755 "$SKRIPTE/postinstall"

PKG="$ZIEL/JamMan-Card-Tool-macos.pkg"
rm -f "$PKG"
pkgbuild --quiet --root "$PKGROOT" --scripts "$SKRIPTE" \
         --identifier de.juliusk.jamman-card-tool \
         --version "$FASSUNG" --install-location /Applications "$PKG"
echo "PKG: $PKG ($(du -h "$PKG" | cut -f1))"
echo "PKG-Inhalt (Auszug):"
pkgutil --payload-files "$PKG" | head -6
