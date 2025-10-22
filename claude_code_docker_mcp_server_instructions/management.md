# Docker MCP Server Management – Cheat Sheet

## Häufige Befehle
| Aufgabe | Befehl |
| --- | --- |
| Laufende Server anzeigen | `docker mcp status` |
| Server-Details (Ports, Transport) | `docker mcp info <server>` |
| Server starten/stoppen | `docker mcp start <server>` / `docker mcp stop <server>` |
| Logs einsehen | `docker mcp logs <server> --tail 100` |
| Server entfernen | `docker mcp uninstall <server>` |

## Profile & Batch-Steuerung
```bash
# Gruppe von Servern starten
for srv in jira github figma; do docker mcp start "$srv"; done

# Alle Server inaktiv setzen, um Kontextfenster zu schonen
docker mcp status --format '{{.Name}}' | xargs -n1 docker mcp stop
```

## Integration in `.mcp.json`
Nach dem Start liefert `docker mcp info` den lokalen Endpoint:
```json
{
  "mcpServers": {
    "jira": {
      "type": "sse",
      "url": "http://localhost:48080/sse",
      "headers": {
        "Authorization": "Bearer ${JIRA_TOKEN}"
      }
    }
  }
}
```

## Troubleshooting
- **Port belegt:** `docker mcp info <server>` → neuen Port mit `docker mcp start <server> --port 48xxx`.
- **Server reagiert nicht:** `docker mcp logs <server>` prüfen, ggf. `docker mcp uninstall` + Neuinstallation.
- **Claude findet den Server nicht:** `claude mcp list` ausführen; Eintrag ggf. mit `claude mcp remove <alias>` säubern und neu hinzufügen.

## Kontextfenster-Strategie
- Nur aktive Workflows mit Claude verbinden, alle anderen Server stoppen.
- Bei großen Projekten Arbeitsprofile pflegen (z. B. `dev`, `ops`, `design`) und per Skript ein-/ausschalten.
