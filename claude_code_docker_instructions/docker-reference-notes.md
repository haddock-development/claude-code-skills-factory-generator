# Docker Referenznotizen

Kondensierte Zusammenfassungen der wichtigsten Docker-Dokumente im Repo.

## Compose für KI-Modelle
Siehe `docker/docker_ai_instructions/docker_compose/ai_models_with_compose.md`.
- Basis `docker-compose.yaml`
- GPU-Unterstützung
- Persistenz/Scaling/Monitoring Best Practices

## MCP Toolkit & Catalog
Siehe `docker/docker_mcp_toolkit_instructions/overview.md`.
- Concept: MCP Server installieren/starten
- Security/Governance Hinweise
- Troubleshooting Befehle (`docker mcp status`, `docker mcp logs`)

## Docker Model Runner (DMR)
Siehe `docker/docker_model_runner_instructions/model_runner_notes.md`.
- Container Start/Stop
- REST API Endpunkte (`/v1/completions`, `/v1/chat/completions`, `/v1/embeddings`)
- Konfigurationsvariablen (MODEL_NAME, MAX_TOKENS)
