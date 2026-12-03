# DevOps Intern Final Assessment

[![CI](https://github.com/solutionkingz-glitch/devops-intern-final/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/solutionkingz-glitch/devops-intern-final/actions/workflows/ci.yml)

An end-to-end DevOps project demonstrating source control, Linux automation, containerisation, continuous integration, orchestration, and centralised log monitoring.

## Technologies

- Linux and Bash
- Git and GitHub
- Docker and NGINX
- GitHub Actions
- GitHub Container Registry (GHCR)
- HashiCorp Nomad
- Consul
- Grafana Loki
- Promtail
- Grafana

## Project Architecture

GitHub → GitHub Actions → GHCR → Nomad and Consul → NGINX → Promtail → Loki → Grafana

## Quick Start

### Prerequisites

- Git
- Docker Engine or Docker Desktop
- Docker Compose (included with current Docker Desktop installations)

### 1. Clone the repository

```bash
git clone https://github.com/solutionkingz-glitch/devops-intern-final.git
cd devops-intern-final
```

### 2. Build the application image

```bash
docker build -t devops-intern-final:quickstart --build-arg BUILD_SHA=local-build -f app/Dockerfile .
```

### 3. Run the application

```bash
docker run -d --name quickstart-nginx -p 8080:8080 devops-intern-final:quickstart
```

### 4. Verify the application

Open:

`http://localhost:8080`

Check the health endpoint:

```bash
curl -i http://localhost:8080/healthz
```

Expected response: `HTTP 200 OK` and `healthy`.

### 5. Start the monitoring stack

```bash
docker compose -f monitoring/docker-compose.yaml up -d
```

Access Grafana at:

`http://localhost:3000`

Loki is available at:

`http://localhost:3100`

Configure Grafana with Loki as a data source using:

`http://loki:3100`

For detailed monitoring configuration and LogQL examples, see [`monitoring/loki_setup.md`](monitoring/loki_setup.md).

### 6. Clean up the Quick Start application

```bash
docker rm -f quickstart-nginx
```

To stop the monitoring stack:

```bash
docker compose -f monitoring/docker-compose.yaml down
```

## Implemented Components

### Linux Automation

- `scripts/sysinfo.sh`: Displays system information, disk and memory usage, and Docker daemon status.
- `scripts/healthcheck.sh`: Checks an application URL and reports its HTTP health status.

### Containerisation

- Custom NGINX configuration serving the application on port 8080.
- `/healthz` endpoint returning HTTP 200.
- Non-root container execution using UID 101.
- Docker HEALTHCHECK configuration.
- Build identifier injected through the `BUILD_SHA` build argument.

### Container Validation

| Check | Observed result |
|---|---|
| Docker image size | 19.5 MB |
| Container health | Healthy |
| Container user | UID 101 |
| Application health endpoint | HTTP 200 |
| ShellCheck | Passed |

### Continuous Integration

GitHub Actions performs:

1. ShellCheck validation.
2. Hadolint Dockerfile validation.
3. Docker image build.
4. Docker image size verification.
5. Container startup and HTTP health testing.

The CI workflow runs on pushes to `main` and `feature/**`, and pull requests targeting `main`.

Publishing to GHCR is configured to run only after successful validation on pushes to `main`.

### Nomad and Consul Orchestration

- Installed and configured Nomad and Consul in development mode.
- Deployed the NGINX application using a Nomad service job.
- Used the published GHCR image identified by its Git commit SHA.
- Configured one NGINX allocation with 100 MHz CPU and 64 MB memory.
- Configured dynamic port mapping from container port 8080.
- Registered the application with Consul.
- Configured an HTTP health check on `/healthz`, running every 10 seconds with a 2-second timeout.

#### Deployment Verification

| Check | Observed result |
|---|---|
| Nomad job | `nginx-assessment` |
| Deployment status | Successful |
| Allocation status | Running |
| Deployment health | Healthy |
| Allocation restarts | 0 |
| Homepage response | HTTP 200 |
| Health endpoint | HTTP 200 |
| Consul service registration | Successful |
| Consul HTTP health check | Passing |

### Centralised Logging and Monitoring

- Loki 3.5.0 for log aggregation and storage.
- Promtail 3.5.0 for Docker container log collection.
- Grafana 12.1.0 for log visualisation and querying.
- Docker Compose for managing the monitoring services.
- LogQL queries for filtering NGINX access logs.

#### Monitoring Verification

| Check | Observed result |
|---|---|
| Loki availability | Successful |
| Promtail startup | Successful |
| Docker container discovery | Successful |
| Grafana-Loki connection | Successful |
| Homepage request | HTTP 200 |
| Missing-page request | HTTP 404 |
| Log ingestion | Successful |
| LogQL filtering | Successful |

## Project Status

- Git and GitHub workflow: Completed
- Linux automation: Completed
- Docker containerisation: Completed
- GitHub Actions CI/CD: Completed
- Nomad and Consul orchestration: Completed
- Loki, Promtail and Grafana monitoring: Completed

## Version Tag

Version: `v1.0.0`

Repository: https://github.com/solutionkingz-glitch/devops-intern-final

Tag: https://github.com/solutionkingz-glitch/devops-intern-final/tree/v1.0.0
