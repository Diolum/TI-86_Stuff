#!/bin/sh
# Compile l'émulateur pour Java 8 et refait TI86_Emulateur.jar (JDK 9 ou plus récent : --release 8 ; JDK 8 : -source 8 -target 8)
cd "$(dirname "$0")" || exit 1
rm -rf build && mkdir build
if javac --release 8 -encoding UTF-8 -d build src/fr/diolum/ti86/*.java 2>/dev/null; then :; else
  javac -source 8 -target 8 -encoding UTF-8 -d build src/fr/diolum/ti86/*.java || exit 1
fi
cp res/fr/diolum/ti86/* build/fr/diolum/ti86/
printf 'Main-Class: fr.diolum.ti86.Main\n' > build/manifest.txt
jar cfm TI86_Emulateur.jar build/manifest.txt -C build fr && rm -rf build && echo "TI86_Emulateur.jar refait"
