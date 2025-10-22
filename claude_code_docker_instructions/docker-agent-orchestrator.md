# Docker Agents Orchestrator

Bezieht sich auf `claude_code_agent_skill_examples/docker-agents-orchestrator/`.

## Zweck
- Sub-Agenten als Docker-Container starten/stoppen/listen
- Container mit Labels `owner=sub-agent`, `group=<TASK_ID>`, `role=<ROLE>` verwalten
- Optional Ofelia Scheduler per Compose einsetzen

## Setup
```bash
bash docker-agents/scripts/ensure_venv.sh
```

## Wichtige Skripte
- `spawn.py` – Container starten (`--image`, `--role`, `--task-id`, `--idx`, `--network`, `--mem`, `--cpus`, optional `--map-port`)
- `stop.py` – Container via Name stoppen
- `list_children.py` – Container nach Labels auflisten, optional `--task-id`
- `memory_bridge.py` – Logs/Webhook-Anbindung (optional)
- `ensure_venv.sh` – virtuelle Umgebung + Docker SDK installieren

## Sicherheitsaspekte
- Remote-Zugriff nur über `DOCKER_HOST` mit SSH/TLS
- Ressourcenlimitierung per `--mem`, `--cpus`
- Logs/Events via JSONL oder Webhook (Dateipfad in `MEMORY_LOG_FILE` konfigurierbar)

## Scheduler (Ofelia)
Die Vorlage `templates/ofelia.compose.yaml` startet Ofelia plus einen Docker CLI Container:
```bash
docker compose -f docker-agents/templates/ofelia.compose.yaml up -d
```
Passe Cron-Labels (`ofelia.job-run.*`) an, um Container zeitgesteuert zu starten/stoppen.
