# AI-Modelle mit Docker Compose betreiben (Kurzleitfaden)

Diese Notizen fassen die wichtigsten Punkte aus den offiziellen Docker-Dokumenten zusammen und entfernen Navigations- oder UI-Inhalte.

## Voraussetzungen
- Docker Engine + Docker Compose
- Zugriff auf Modell-Images (lokal gebaut oder Registry)
- Optional: NVIDIA Container Toolkit für GPU-Unterstützung

## Beispiel `docker-compose.yaml`
```yaml
services:
  llm-backend:
    image: your-registry/llm-backend:latest
    ports:
      - "8000:8000"
    environment:
      - MODEL_NAME=your-model
    volumes:
      - ./models:/app/models
    deploy:
      resources:
        reservations:
          devices:
            - capabilities: ["gpu"]
    restart: unless-stopped
```

## Best Practices
- **Modelldateien** über Volumes einbinden (`./models:/app/models`).
- **Skalierung**: `docker compose up --scale llm-backend=3`.
- **Observability**: Zusätzliche Services für Prometheus/Grafana bereitstellen.
- **GPU**: `deploy.resources.reservations.devices` oder `runtime: nvidia` nutzen.
- **Secrets/Configs**: Für Zugriffsschlüssel `configs` oder `secrets` einsetzen.

## Häufige Befehle
- `docker compose up -d` – Dienste starten.
- `docker compose logs -f llm-backend` – Logs verfolgen.
- `docker compose exec llm-backend bash` – Shell in laufendem Container.
- `docker compose stop` / `docker compose down` – Dienste stoppen/entfernen.
