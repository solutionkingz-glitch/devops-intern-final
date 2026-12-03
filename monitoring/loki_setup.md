# Loki, Promtail and Grafana Monitoring

## Overview

This monitoring stack collects, stores and visualises access logs from the Nomad-managed NGINX application using Promtail, Loki and Grafana.

## Technology Stack

| Component | Version | Purpose |
|---|---|---|
| Loki | 3.5.0 | Log aggregation and storage |
| Promtail | 3.5.0 | Docker container log collection |
| Grafana | 12.1.0 | Log visualisation and querying |

## Architecture

```text
NGINX Container
      |
      v
   Promtail
      |
      v
     Loki
      |
      v
   Grafana
```

## Configuration

- Promtail discovers Docker containers through the Docker socket.
- Log collection is restricted to Nomad-managed NGINX containers.
- Logs are forwarded to Loki at `http://loki:3100`.
- Log labels include `job`, `container` and `service`.
- Grafana connects to Loki using `http://loki:3100`.
- Docker Compose manages the monitoring services and persistent data volumes.

## Starting the Monitoring Stack

From the project root, run:

```bash
docker compose -f monitoring/docker-compose.yaml up -d
```

Access Grafana at:

`http://localhost:3000`

## LogQL Queries

### View All NGINX Access Logs

```logql
{job="docker", service="nginx-assessment"}
```

### Filter HTTP 404 Requests

```logql
{job="docker", service="nginx-assessment"} |= "/missing-page" |= "404"
```

## Verification Results

| Test | Result |
|---|---|
| Loki availability | Successful |
| Promtail startup | Successful |
| Docker container discovery | Successful |
| Grafana-Loki connection | Successful |
| Homepage request | HTTP 200 |
| Missing-page request | HTTP 404 |
| Log ingestion | Successful |
| LogQL filtering | Successful |

## Conclusion

The monitoring stack successfully collects NGINX access logs from the Nomad-managed container, forwards them to Loki and provides log visualisation and filtering through Grafana. Both successful and failed HTTP requests were verified.
