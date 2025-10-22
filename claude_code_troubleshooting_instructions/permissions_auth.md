# Berechtigungen & Authentifizierung

## Wiederholte Permissions Prompts
- `/permissions` nutzen um Tools dauerhaft freizugeben (siehe Docs: IAM > configuring permissions)

## Auth-Probleme
1. `/logout`
2. Claude schließen
3. `claude` neu starten und anmelden

Persistiert das Problem:
```bash
rm -rf ~/.config/claude-code/auth.json
claude
```
