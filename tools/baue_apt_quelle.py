#!/usr/bin/env python3
"""Baut aus .deb-Dateien eine APT-Paketquelle (Packages, Packages.gz, Release).

Anlaß 1.12.2026: Julius — »ich habe probleme mit der linux installation vor allem dem
updaten«. Ein von Hand installiertes .deb läßt sich nur von Hand erneuern. Mit einer
Paketquelle genügt `sudo apt update && sudo apt upgrade`.

Warum ohne `dpkg-scanpackages`: Das Werkzeug gehört zu dpkg-dev und ist nicht überall
vorhanden; hier wird das Steuerfeld direkt aus dem .deb gelesen (ar-Archiv → control.tar.*),
damit sich alles auch auf einem Rechner ohne Debian-Werkzeuge prüfen läßt.

Aufruf:  python3 tools/baue_apt_quelle.py --quelle <ordner mit .debs> --ziel <ordner>
"""
from __future__ import annotations

import argparse
import gzip
import hashlib
import io
import shutil
import sys
import tarfile
from pathlib import Path

FELDER = ("Package", "Version", "Architecture", "Maintainer", "Section", "Priority",
          "Depends", "Recommends", "Suggests", "Homepage")


def lies_control(deb: Path) -> str:
    """Das Steuerfeld aus einem .deb holen — ohne dpkg."""
    rohdaten = deb.read_bytes()
    if not rohdaten.startswith(b"!<arch>\n"):
        raise SystemExit("%s ist kein deb-Archiv" % deb)
    pos = 8
    while pos + 60 <= len(rohdaten):
        kopf = rohdaten[pos:pos + 60]
        name = kopf[0:16].decode("ascii", "replace").strip()
        groesse = int(kopf[48:58].decode("ascii").strip() or 0)
        beginn = pos + 60
        inhalt = rohdaten[beginn:beginn + groesse]
        if name.startswith("control.tar"):
            if name.endswith(".zst"):
                # dpkg-deb komprimiert seit Ubuntu 22.04 mit zstd. Python kann das (noch)
                # nicht; das Programm zstd schon — falls vorhanden.
                import subprocess
                try:
                    inhalt = subprocess.run(["zstd", "-d", "-q", "-c"], input=inhalt,
                                            capture_output=True, check=True).stdout
                except (FileNotFoundError, subprocess.CalledProcessError):
                    raise SystemExit("control.tar.zst: bitte zstd installieren oder das "
                                     ".deb mit -Zgzip bauen")
            # mode="r:*": das Steuerarchiv ist gzip-, xz- oder ungepackt — je nach dpkg
            with tarfile.open(fileobj=io.BytesIO(inhalt), mode="r:*") as archiv:
                for eintrag in archiv.getmembers():
                    if eintrag.name.lstrip("./") in ("control", "./control"):
                        return archiv.extractfile(eintrag).read().decode("utf-8")
            raise SystemExit("control nicht gefunden in %s" % deb)
        pos = beginn + groesse + (groesse % 2)
    raise SystemExit("control.tar nicht gefunden in %s" % deb)


def abschnitt(deb: Path, control: str, verzeichnis: str) -> str:
    """Ein Abschnitt der Packages-Datei."""
    zeilen = []
    fortgesetzt = None
    for zeile in control.splitlines():
        if zeile.startswith(" ") and fortgesetzt:
            zeilen[-1] += "\n" + zeile
            continue
        if ":" in zeile:
            schluessel, wert = zeile.split(":", 1)
            schluessel = schluessel.strip()
            if schluessel in FELDER or schluessel == "Description":
                zeilen.append("%s:%s" % (schluessel, wert))
                fortgesetzt = schluessel
                continue
        fortgesetzt = None
    daten = deb.read_bytes()
    zeilen.append("Filename: %s/%s" % (verzeichnis, deb.name))
    zeilen.append("Size: %d" % len(daten))
    zeilen.append("SHA256: %s" % hashlib.sha256(daten).hexdigest())
    return "\n".join(zeilen)


def baue(quelle: Path, ziel: Path) -> int:
    debs = sorted(quelle.rglob("*.deb"))
    if not debs:
        print("Keine .deb in %s" % quelle)
        return 1
    ziel.mkdir(parents=True, exist_ok=True)
    pool = ziel / "pool"
    pool.mkdir(exist_ok=True)
    teile = []
    for deb in debs:
        kopie = pool / deb.name
        if kopie.resolve() != deb.resolve():
            shutil.copy2(deb, kopie)
        control = lies_control(deb)
        teile.append(abschnitt(kopie, control, "pool"))
        fassung = next(z for z in control.splitlines() if z.startswith("Version:"))
        print("  %-40s %s" % (deb.name, fassung.split(":", 1)[1].strip()))
    packages = "\n\n".join(teile) + "\n"
    (ziel / "Packages").write_text(packages, encoding="utf-8")
    with gzip.open(ziel / "Packages.gz", "wb") as strom:
        strom.write(packages.encode("utf-8"))

    # Release mit Größen und Prüfsummen — apt prüft damit die Listen
    # Date: gehört in die Release-Datei, sonst warnt apt (»Ungültiger Date-Eintrag«).
    from email.utils import formatdate
    kopf = ["Origin: Text schwärzen Plus", "Label: Text schwärzen Plus",
            "Date: " + formatdate(usegmt=True),
            "Suite: stable", "Codename: stable",
            "Architectures: all amd64 arm64", "Components: main",
            "Description: Paketquelle für Text schwärzen Plus"]
    md5_zeilen, sha_zeilen = ["MD5Sum:"], ["SHA256:"]
    for name in ("Packages", "Packages.gz"):
        daten = (ziel / name).read_bytes()
        md5_zeilen.append(" %s %d %s" % (hashlib.md5(daten).hexdigest(), len(daten), name))
        sha_zeilen.append(" %s %d %s" % (hashlib.sha256(daten).hexdigest(), len(daten), name))
    release = "\n".join(kopf + md5_zeilen + sha_zeilen) + "\n"
    (ziel / "Release").write_text(release, encoding="utf-8")
    print("  Packages, Packages.gz, Release geschrieben nach %s" % ziel)
    return 0


def main() -> int:
    zerleger = argparse.ArgumentParser(description=".deb-Dateien zu einer Paketquelle machen")
    zerleger.add_argument("--quelle", required=True, help="Ordner mit den .deb-Dateien")
    zerleger.add_argument("--ziel", required=True, help="Zielordner der Paketquelle")
    args = zerleger.parse_args()
    return baue(Path(args.quelle), Path(args.ziel))


if __name__ == "__main__":
    sys.exit(main())
