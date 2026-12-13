# QuakeWatch – DevOps Project

A DevOps course project that takes a small Flask application, QuakeWatch,
and builds the infrastructure around it step by step: containerization,
Kubernetes, and later CI/CD, Helm, GitOps, Terraform, and AWS.

The QuakeWatch application itself was provided by the course instructor
([original repository](https://github.com/EduardUsatchev/QuakeWatch)).
The Docker, Kubernetes, and documentation work in this repository is my own.

## DevOps Course Project

This is an ongoing DevOps course project, with each phase building upon the previous one and introducing new tools, technologies, and DevOps practices.

### Table of Contents

- [Phase 1 - Docker](#phase-1---docker)
- [Phase 2 - Kubernetes](#phase-2---kubernetes)
- Phase 3 - Helm, CI/CD & GitOps (Planned)
- Phase 4 - Terraform & AWS (Planned)

### Phase 1 - Docker

Containerized the QuakeWatch application using Docker and Docker Compose. Added a `.dockerignore` file, validated the application locally, and published versioned images to Docker Hub.

[Implementation details](docs/phase-1-docker.md) | [Docker Hub](https://hub.docker.com/r/muluf/quakewatch)

### Phase 2 - Kubernetes

Deployed QuakeWatch on Kubernetes using Docker Desktop.
Configured a Deployment, LoadBalancer Service, health probes,
autoscaling, periodic health checks, ConfigMap, and a sample Secret.

[Implementation details](docs/phase-2-kubernetes.md)

## Quick Start

### Docker Compose

```bash
git clone https://github.com/mulufan/quakewatch-devops.git
cd quakewatch-devops
docker compose up --build -d
```

Open http://127.0.0.1:5000. To stop: `docker compose down`.

### Docker Hub

```bash
docker run --rm -p 127.0.0.1:5000:5000 muluf/quakewatch:latest
```

### Kubernetes (Docker Desktop)

```bash
kubectl apply -f k8s/namespace.yaml
kubectl apply -f k8s/configmap.yaml
kubectl apply -f k8s/secret.yaml
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml
kubectl apply -f k8s/hpa.yaml
kubectl apply -f k8s/cronjob.yaml
```

The application is available at http://localhost:5000.
Autoscaling requires Metrics Server; see the
[Phase 2 documentation](docs/phase-2-kubernetes.md#metrics-server).

To remove everything: `kubectl delete namespace quakewatch`

### Without Docker

```bash
python -m venv venv
source venv/bin/activate   # On Windows: venv\Scripts\activate
pip install -r requirements.txt
python app.py
```

## The Application

QuakeWatch is a Flask web application that shows recent and historical
earthquake data from the USGS Earthquake API, with Matplotlib graphs.
It exposes `/health` and `/ping` endpoints, which are used by the
Kubernetes probes and the health-check CronJob.

## Project Structure

```text
quakewatch-devops/
├── app.py, dashboard.py, utils.py   # Original application (course-provided)
├── templates/, static/              # Original application (course-provided)
├── requirements.txt
├── Dockerfile                       # Phase 1
├── docker-compose.yml               # Phase 1
├── .dockerignore                    # Phase 1
├── k8s/                             # Phase 2 - Kubernetes manifests
└── docs/                            # Phase documentation and screenshots
```

## Known Limitations

- Flask debug mode is enabled in the original application code.
  It will be disabled before any public cloud deployment (Phase 4).
- `k8s/secret.yaml` contains a placeholder value for demonstration only;
  the application does not currently use any credentials.
- The Kubernetes setup targets a local Docker Desktop cluster.

## Acknowledgments

This project is part of the DevOps Experts course.

The original QuakeWatch application was provided by the course instructor.

Original repository:
https://github.com/EduardUsatchev/QuakeWatch

The DevOps implementation, infrastructure configuration,
automation, and documentation are my own contributions.
