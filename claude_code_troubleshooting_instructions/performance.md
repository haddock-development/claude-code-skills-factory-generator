# Performance & Stabilität

## Hohe CPU/Memory
- `/compact` nutzen
- Claude Code zwischen großen Tasks neu starten
- Build-Ordner ignorieren (`.gitignore`)

## Hänger
- `Ctrl+C`
- Falls ohne Reaktion: Terminal schließen, neu starten

## Suche/Discovery Probleme
- `ripgrep` installieren (`brew install ripgrep`, `winget install BurntSushi.ripgrep.MSVC`, `apt install ripgrep`, usw.)
- `USE_BUILTIN_RIPGREP=0` setzen
- Unter WSL: Dateisystem-Performance beachten (Working Across File Systems)
