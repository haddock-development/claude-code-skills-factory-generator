# Installation & PATH Probleme

### Windows/WSL
- `npm config set os linux`
- Installation: `npm install -g @anthropic-ai/claude-code --force --no-os-check`
- Sicherstellen, dass `which node` und `which npm` auf Linux-Pfade zeigen
- nvm in Shell laden (`source ~/.nvm/nvm.sh`) und PATH korrigieren (`export PATH="$HOME/.nvm/versions/node/$(node -v)/bin:$PATH"`)

### Native Installer (macOS/Linux/WSL)
```bash
curl -fsSL https://claude.ai/install.sh | bash      # stable
curl -fsSL https://claude.ai/install.sh | bash -s latest
```
Windows PowerShell:
```powershell
irm https://claude.ai/install.ps1 | iex
```

### Migration auf lokale Installation
```bash
claude migrate-installer
```
Anschließend Shell neustarten, `which claude` prüfen.
