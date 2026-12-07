@echo off
rem Lance l'emulateur TI-86
cd /d "%~dp0"
start "" javaw -jar TI86_Emulateur.jar %*
