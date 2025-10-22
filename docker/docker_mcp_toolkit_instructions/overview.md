# Docker MCP Toolkit – Kurzüberblick

Zusammengefasste Hinweise aus den Docker-Dokumenten für MCP Catalog, Toolkit, Gateway und Sicherheitsfragen.

## Komponenten
- **MCP Toolkit**: CLI, SDKs und Beispiel-Server, um benutzerdefinierte Model Context Protocol (MCP) Server zu bauen.
- **MCP Catalog**: Verzeichnis vorgefertigter MCP Server (Docker Hub, GitHub, lokale Quellen).
- **MCP Gateway**: Übersetzt lokale Docker-Ressourcen (Images, Container) in MCP Endpunkte.

## Typischer Ablauf
1. **Toolkit installieren** (per Docker Desktop Add-on oder `docker extension install`).
2. **Catalog durchsuchen**:
   ```bash
   docker mcp catalog list
   docker mcp catalog info <server-name>
   ```
3. **Server installieren/starten**:
   ```bash
   docker mcp install <server>@<source>
   docker mcp start <server>
   ```
4. **Claude anbinden** – entweder via Plugin oder direkte Konfiguration (`.claude/settings.json`).

## Sicherheit & Governance
- MCP Server laufen lokal; prüfe Quellcode/Container vor Einsatz.
- Setze Ressourcenlimits (`--cpus`, `--memory`) für produktive Nutzung.
- Nutze TLS/SSH-Tunnel, wenn der MCP Server remote erreichbar sein soll.
- Protokolliere Zugriffe über Docker Logging Driver oder externe Tools.

## Troubleshooting
- `docker mcp status` – Überblick über laufende Server.
- `docker mcp logs <server>` – Log-Ausgabe prüfen.
- `docker mcp uninstall <server>` – Server entfernen, falls er fehlerhaft ist.
