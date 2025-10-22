# Troubleshooting Kurzreferenz

## Installation
- WSL: `npm config set os linux`, `npm install -g @anthropic-ai/claude-code --force --no-os-check`
- Native Installer (macOS/Linux/WSL): `curl -fsSL https://claude.ai/install.sh | bash`
- Migration: `claude migrate-installer`

## Berechtigungen & Auth
- `/permissions` nutzen für wiederkehrende Tools
- `/logout` und anschließend `claude` neu starten
- Notfalls: `rm -rf ~/.config/claude-code/auth.json`

## Performance & Suche
- `/compact`, ggf. Neustart
- `ripgrep` installieren, `USE_BUILTIN_RIPGREP=0`
- WSL: Achtung auf Dateisystem-Performance

Für Details siehe `claude_code_troubleshooting_instructions/`.
