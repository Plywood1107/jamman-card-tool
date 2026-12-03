"""Schreibt den Homebrew-Cask nach einer Veröffentlichung fort (Fassung und Prüfsumme).

Anlaß 3.12.2026: Die Bau-Aufträge behalten nur die NEUESTE Veröffentlichung. Der Cask zeigte
danach auf die gelöschte Vorgängerfassung — `brew install` lief in einen 404, bis jemand den
Cask von Hand nachzog. Dieses Skript macht das im Bau, VOR der Prüfung aller Adressen.

Aufruf (im Bau):
    python3 tools/cask_aktualisieren.py \
        --cask text-schwaerzen-plus \
        --version 2.10.63 \
        --url https://github.com/Suilui1/text-schwaerzen-plus/releases/download/v2.10.63/Text-schwaerzen-macos.dmg

Ohne TAP_TOKEN oder mit --trocken wird nur gerechnet und gemeldet.
"""
from __future__ import annotations

import argparse
import base64
import hashlib
import json
import os
import re
import sys
import urllib.request

REPO = "Suilui1/homebrew-tap"
API = "https://api.github.com"


def hole(url: str) -> bytes:
    with urllib.request.urlopen(url, timeout=120) as antwort:
        return antwort.read()


def sha256_von(url: str) -> str:
    """Prüfsumme der Datei — geladen wird in Stücken, damit 150 MB nicht im Speicher liegen."""
    h = hashlib.sha256()
    with urllib.request.urlopen(url, timeout=300) as antwort:
        while True:
            stueck = antwort.read(1 << 20)
            if not stueck:
                break
            h.update(stueck)
    return h.hexdigest()


def cask_holen(token: str, cask: str) -> tuple[str, str]:
    """Inhalt und Dateikennung (sha) des Casks aus dem Tap."""
    anfrage = urllib.request.Request(
        "%s/repos/%s/contents/Casks/%s.rb" % (API, REPO, cask),
        headers={"Authorization": "Bearer " + token, "Accept": "application/vnd.github+json"})
    with urllib.request.urlopen(anfrage, timeout=60) as antwort:
        daten = json.load(antwort)
    return base64.b64decode(daten["content"]).decode("utf-8"), daten["sha"]


def cask_schreiben(token: str, cask: str, inhalt: str, datei_sha: str, fassung: str) -> None:
    koerper = json.dumps({
        "message": "%s %s" % (cask, fassung),
        "content": base64.b64encode(inhalt.encode("utf-8")).decode("ascii"),
        "sha": datei_sha,
        "branch": "master",
    }).encode("utf-8")
    anfrage = urllib.request.Request(
        "%s/repos/%s/contents/Casks/%s.rb" % (API, REPO, cask), data=koerper, method="PUT",
        headers={"Authorization": "Bearer " + token, "Accept": "application/vnd.github+json",
                 "Content-Type": "application/json"})
    with urllib.request.urlopen(anfrage, timeout=60) as antwort:
        json.load(antwort)


def main() -> int:
    p = argparse.ArgumentParser()
    p.add_argument("--cask", required=True)
    p.add_argument("--version", required=True)
    p.add_argument("--url", required=True, help="Adresse der macOS-DMG dieser Fassung")
    p.add_argument("--trocken", action="store_true", help="nur rechnen und melden")
    a = p.parse_args()

    token = os.environ.get("TAP_TOKEN", "").strip()
    if not token:
        print("Kein TAP_TOKEN gesetzt — es wird nur gerechnet.")
        a.trocken = True

    if a.trocken:
        inhalt = None
        datei_sha = None
    else:
        inhalt, datei_sha = cask_holen(token, a.cask)

    neu_sha = sha256_von(a.url)
    print("  Cask:      %s" % a.cask)
    print("  Fassung:   %s" % a.version)
    print("  Prüfsumme: %s" % neu_sha)

    if inhalt is None:
        print("  Trockenlauf — der Tap bleibt unberührt.")
        return 0

    if not re.search(r'version "[^"]+"', inhalt) or not re.search(r'sha256 "[0-9a-f]+"', inhalt):
        print("  FEHLER: Cask hat kein version/sha256-Feld — nicht angefaßt.")
        return 1

    neuer_inhalt = re.sub(r'version "[^"]+"', 'version "%s"' % a.version, inhalt, count=1)
    neuer_inhalt = re.sub(r'sha256 "[0-9a-f]+"', 'sha256 "%s"' % neu_sha, neuer_inhalt, count=1)

    if neuer_inhalt == inhalt:
        print("  Cask ist bereits aktuell — nichts zu tun.")
        return 0

    cask_schreiben(token, a.cask, neuer_inhalt, datei_sha, a.version)
    print("  Cask fortgeschrieben.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
