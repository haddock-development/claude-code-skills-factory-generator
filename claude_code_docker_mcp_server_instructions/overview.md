# Docker MCP Server Network – Überblick

Nutze die Docker MCP Erweiterung, um hunderte Model Context Protocol Server zentral zu verwalten und Claude Code bei Bedarf anzubinden.

## Komponenten
- **Docker MCP Toolkit** – CLI & SDK, installiert als Docker-Extension (`docker extension install docker/mcp-toolkit`).
- **MCP Catalog** – Verzeichnis kuratierter Server (`docker mcp catalog list`, `docker mcp catalog info <server>`).
- **MCP Gateway** – Bietet lokale Docker-Container als MCP-Endpunkte für Claude Code oder das MCP SDK an.

## Schnellstart
```bash
# 1. Toolkit installieren (Docker Desktop ≥ 4.27)
docker extension install docker/mcp-toolkit

# 2. Verfügbare Server durchstöbern
docker mcp catalog list

# 3. Server installieren & starten
docker mcp install <server>@<source>
docker mcp start <server>

# 4. Verbindung prüfen
docker mcp status
docker mcp logs <server>
```

## Anbindung an Claude Code
1. **Server auswählen:** Mit `docker mcp status` passende Dienste identifizieren.
2. **Endpoint abrufen:** `docker mcp info <server>` zeigt Transport (HTTP/SSE) und lokale Ports.
3. **Claude registrieren:**  
   ```bash
   claude mcp add --transport sse <alias> http://localhost:<port>/sse
   claude mcp list
   ```
4. **Kontext im Blick behalten:** Nur benötigte Server aktivieren (`docker mcp stop <server>`), damit Antworten schlank bleiben.

## Best Practices
- **Gruppiert starten/stoppen:** Skripte oder `docker mcp stop $(docker mcp status --format '{{.Name}}')` verwenden.
- **Ressourcenlimits:** `docker mcp start <server> --cpus 1 --memory 512m`.
- **Logging:** Docker Logging Driver oder `docker mcp logs` für Audits nutzen.
- **Security:** Images vor Nutzung prüfen; Secrets via Docker Secrets oder `.env` Dateien injizieren.

## Weiterführende Quellen
- `docker/docker_mcp_toolkit_instructions/overview.md`
- Docker MCP Dokumentation: <https://docs.docker.com/desktop/extensions/mcp/>
