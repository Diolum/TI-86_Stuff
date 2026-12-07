@echo off
rem Compile l'emulateur pour Java 8 et refait TI86_Emulateur.jar
cd /d "%~dp0"
if exist build rmdir /s /q build
mkdir build
javac --release 8 -encoding UTF-8 -d build src\fr\diolum\ti86\*.java 2>nul || javac -source 8 -target 8 -encoding UTF-8 -d build src\fr\diolum\ti86\*.java || exit /b 1
copy res\fr\diolum\ti86\* build\fr\diolum\ti86\ >nul
echo Main-Class: fr.diolum.ti86.Main> build\manifest.txt
jar cfm TI86_Emulateur.jar build\manifest.txt -C build fr
rmdir /s /q build
echo TI86_Emulateur.jar refait
