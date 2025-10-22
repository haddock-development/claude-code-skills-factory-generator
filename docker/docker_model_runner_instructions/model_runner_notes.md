# Docker Model Runner (DMR) – Schnellstart

Kondensierte Hinweise zum Docker Model Runner, basierend auf den offiziellen Docs.

## Konzept
Der Docker Model Runner kapselt KI-Modelle in standardisierte REST/GRPC-Schnittstellen. Er dient als Eintragspunkt für Tools wie Claude Code, die Modelle containerisiert ansprechen sollen.

## Installation & Start
```bash
docker run -d --name dmr \
  -p 8080:8080 \
  -v ./models:/opt/dmr/models \
  your-registry/model-runner:latest
```

## REST API Highlights
- `GET /healthz` – Gesundheitscheck
- `POST /v1/completions` – Text-Completion (Body: Prompt + Parameter)
- `POST /v1/chat/completions` – Chat-Completion
- `POST /v1/embeddings` – Embeddings

Authentifizierung erfolgt i.d.R. über API Keys (`Authorization: Bearer <token>`).

## Konfiguration
- **Modelldateien** unter `/opt/dmr/models`.
- **ENV Variablen** setzen: `MODEL_NAME`, `MAX_TOKENS`, `LOG_LEVEL`.
- **Tracing/Monitoring**: Optional Prometheus-Endpoint aktivieren.

## Integrationstipps
- Kombiniere DMR mit Docker MCP Gateway, um DMR-Endpunkte als MCP Server zu publizieren.
- Für lokale Entwicklung `docker logs -f dmr` nutzen.
- Ressourcen begrenzen (`--cpus`, `--memory`), wenn mehrere Runner parallel laufen.
