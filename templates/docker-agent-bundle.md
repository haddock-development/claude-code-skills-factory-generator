# Docker Agents Bundle Template

Use when `Target_Platform` is `claude_code` and `Enable_Docker_Agent_Bundle` is `yes`. It packages a Docker-based sub-agent orchestrator.

## Files to Create
- `docker-agents/SKILL.md`
- `docker-agents/scripts/` containing `ensure_venv.sh`, `envutil.py`, `spawn.py`, `stop.py`, `list_children.py`, `memory_bridge.py`
- `docker-agents/templates/ofelia.compose.yaml`

The canonical versions live in `claude_code_agent_skill_examples/docker-agents-orchestrator/`.

## SKILL.md Checklist
- Beschreibe Voraussetzungen (Docker Engine, optional DOCKER_HOST, Python 3.11+, Docker SDK)
- Dokumentiere Setup-Schritt: `bash docker-agents/scripts/ensure_venv.sh`
- Zeige Spawn/Stop/List-Kommandos und erwähne Ressourcenlimits
- Verweise auf Ofelia Compose Vorlage für Cron-ähnliche Terminierung
- Liste Sicherheitsrichtlinien (Labels, Limits, sichere Endpunkte)

## Script Hinweise
- `ensure_venv.sh` erstellt `.venv` und installiert `docker` Python SDK
- `spawn.py` startet Container mit Labels `owner=sub-agent`, `group=<TASK_ID>`, `role=<ROLE>` und optionaler Port-Mappung
- `stop.py` stoppt Container per Name
- `list_children.py` listet Container nach Labels, optional gefiltert nach `TASK_ID`
- `memory_bridge.py` schreibt Events nach JSONL/Webhook (optional)
- `envutil.py` enthält Helfer für Environment-Zugriff (aus Beispiel übernehmen)

## Compose Vorlage
- `templates/ofelia.compose.yaml` enthält Ofelia Scheduler + docker-cli Beispiel
- Dokumentiere, wie Nutzer Cron-Zeilen anpassen (z. B. Start/Stop Zeiten)

## Integration im Generator
- SKILL.md sollte einen Abschnitt „Docker Agent Control (Optional)“ enthalten
- Sample Prompt nach dem Hauptauftrag fragen, ob Agent-Container gestartet/gestoppt werden sollen
