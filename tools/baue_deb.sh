#!/bin/sh
# Baut das Debian-Paket des JamMan Card Tools.
#
# Anlaß 1.12.2026: Julius — »geht das auch mit dem jamman tool«. Für Text schwärzen gibt es
# seit heute eine signierte apt-Quelle; dasselbe soll für dieses Werkzeug möglich sein.
# Dafür fehlte bisher das Paket selbst — ausgeliefert wurde nur ein ZIP.
#
# Aufruf:  sh tools/baue_deb.sh [zielordner]
# Ergebnis: <ziel>/jamman-card-tool_<fassung>_all.deb
#
# Voraussetzungen: dpkg-deb (Ubuntu/Debian). Auf dem Mac gibt es das nicht — dort baut
# die GitHub-Action (Ubuntu-Läufer) oder ein Linux-Rechner.
set -eu

HIER=$(cd "$(dirname "$0")/.." && pwd)
ZIEL=${1:-$HIER/bau}
FASSUNG=$(python3 -c "import re,pathlib; \
  print(re.search(r'FASSUNG = \"([0-9.]+)', \
  pathlib.Path('$HIER/.jamman/jamman.py').read_text(encoding='utf-8')).group(1))")
echo "Fassung: $FASSUNG"

rm -rf "$ZIEL/paket"
mkdir -p "$ZIEL/paket/DEBIAN" \
         "$ZIEL/paket/usr/lib/jamman-card-tool" \
         "$ZIEL/paket/usr/bin" \
         "$ZIEL/paket/usr/share/applications" \
         "$ZIEL/paket/usr/share/pixmaps" \
         "$ZIEL/paket/usr/share/metainfo"

WURZEL="$ZIEL/paket/usr/lib/jamman-card-tool"
mkdir -p "$WURZEL/.jamman"
# NUR die Programmdateien — kein __pycache__, kein Fehlerprotokoll, keine macOS-Metadaten.
# Die »._«-Dateien entstehen beim Packen auf dem Mac und haben im Paket nichts zu suchen
# (1.12.2026 im Paket gefunden: ._jamman.py, .___pycache__, ._docs).
for datei in "$HIER"/.jamman/*.py; do
    cp "$datei" "$WURZEL/.jamman/"
done
if [ -d "$HIER/.jamman/docs" ]; then
    cp -R "$HIER/.jamman/docs" "$WURZEL/.jamman/docs"
fi
cp "$HIER/JamMan-Linux.sh" "$HIER/LICENSE" "$HIER/README.de.md" "$HIER/README.md" "$WURZEL/"
cp -R "$HIER/Hilfe-Help-Aide-Ayuda-帮助" "$WURZEL/"
chmod 755 "$WURZEL/JamMan-Linux.sh"
# Gürtel und Hosenträger: alles entfernen, was nicht ins Paket gehört
find "$ZIEL/paket" \( -name "._*" -o -name "__pycache__" -o -name "*.log" \) -prune -exec rm -rf {} + 2>/dev/null || true

# Lizenz und README sind Pflicht — ein stilles Überspringen hat beim Schwärz-Werkzeug
# dazu geführt, daß im Paket keine Lizenz stand (»Lizenz: Unbekannt«).
for datei in LICENSE README.de.md README.md; do
    if [ ! -f "$WURZEL/$datei" ]; then
        echo "FEHLT: $datei — Abbruch" >&2
        exit 1
    fi
done

cat > "$ZIEL/paket/usr/bin/jamman-card-tool" <<'START'
#!/bin/sh
cd /usr/lib/jamman-card-tool || exit 1
exec sh ./JamMan-Linux.sh "$@"
START
chmod 755 "$ZIEL/paket/usr/bin/jamman-card-tool"

cp "$HIER/jamman.png" "$ZIEL/paket/usr/share/pixmaps/jamman-card-tool.png"

cat > "$ZIEL/paket/usr/share/applications/jamman-card-tool.desktop" <<'MENUE'
[Desktop Entry]
Type=Application
Name=JamMan Card Tool
Comment=Speicherkarte und interner Speicher des JamMan Solo XT, Stereo und Delay
Exec=jamman-card-tool
Icon=jamman-card-tool
Terminal=false
Categories=AudioVideo;Audio;
Keywords=JamMan;Looper;Speicherkarte;memory card;
MENUE

cat > "$ZIEL/paket/usr/share/metainfo/de.juliusk.jamman-card-tool.metainfo.xml" <<META
<?xml version="1.0" encoding="UTF-8"?>
<component type="desktop-application">
  <id>de.juliusk.jamman-card-tool</id>
  <metadata_license>CC0-1.0</metadata_license>
  <project_license>MIT</project_license>
  <name>JamMan Card Tool</name>
  <summary>Speicherkarte des JamMan Solo XT am Rechner verwalten</summary>
  <description>
    <p>
      Verwaltet die Speicherkarte und den internen Speicher des JamMan Solo XT, Stereo und
      Delay am Rechner: Patches anordnen, WAV-Dateien prüfen, Namen ändern, Sicherungen
      anlegen — auch über USB, ohne die Karte herauszunehmen. Ersatz für JamManager XT.
    </p>
  </description>
  <launchable type="desktop-id">jamman-card-tool.desktop</launchable>
  <url type="homepage">https://www.julius-k.de/tool/</url>
  <url type="bugtracker">https://github.com/Suilui1/jamman-card-tool/issues</url>
  <developer id="de.juliusk"><name>Julius Krause</name></developer>
  <content_rating type="oars-1.1"/>
  <releases><release version="$FASSUNG" date="$(date +%Y-%m-%d)"/></releases>
  <categories><category>AudioVideo</category><category>Utility</category></categories>
</component>
META

cat > "$ZIEL/paket/DEBIAN/control" <<CONTROL
Package: jamman-card-tool
Version: $FASSUNG
Section: sound
Priority: optional
Architecture: all
Depends: python3 (>= 3.10), python3-tk
Recommends: python3-serial
Maintainer: Julius Krause <suilui@julius-k.de>
Homepage: https://www.julius-k.de/tool/
Description: Speicherkarte des JamMan Solo XT am Rechner verwalten
 Ordnet Patches, prüft WAV-Dateien, sichert die Karte und verwaltet den internen
 Speicher — auch über USB. Ersatz für JamManager XT.
CONTROL

# -Zgzip: sonst packt dpkg-deb mit zstd, das ältere Werkzeuge nicht lesen können.
dpkg-deb -Zgzip --build "$ZIEL/paket" "$ZIEL/jamman-card-tool_${FASSUNG}_all.deb"
echo "Paket: $ZIEL/jamman-card-tool_${FASSUNG}_all.deb"
dpkg-deb -f "$ZIEL/jamman-card-tool_${FASSUNG}_all.deb" Package Version Architecture
