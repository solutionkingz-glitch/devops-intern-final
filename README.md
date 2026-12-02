
# DevOps Intern Final Assessment

An end-to-end DevOps project demonstrating source control, Linux automation, containerisation, continuous integration, orchestration, and log aggregation.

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

GitHub Actions currently performs:

1. ShellCheck validation.
2. Hadolint Dockerfile validation.
3. Docker image build.
4. Docker image size verification.
5. Container startup and HTTP health testing.

The CI workflow runs on pushes to `main` and `feature/**`, and pull requests targeting `main`.

Publishing to GHCR is configured to run only after successful validation on pushes to `main`.

## Project Status

- Linux automation: Completed
- Containerisation: Completed
- CI pipeline: Implemented and successfully tested
- Nomad orchestration: Pending
- Loki and Grafana monitoring: Pending

