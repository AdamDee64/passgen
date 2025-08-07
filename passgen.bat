@echo off
if not exist bin (
mkdir bin
)
odin run . -debug -out:./bin/passgen.exe
