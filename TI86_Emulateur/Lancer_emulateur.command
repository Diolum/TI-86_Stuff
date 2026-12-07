#!/bin/sh
# Lance l'émulateur TI-86 (macOS : double-clic dans le Finder)
cd "$(dirname "$0")" || exit 1
exec java -Xdock:name="TI-86" -jar TI86_Emulateur.jar "$@"
