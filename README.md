![Screenshot of QuakeWatch](static/experts-logo.svg)

# QuakeWatch

**QuakeWatch** is a Flask-based web application designed to display real-time and historical earthquake data. It visualizes earthquake statistics with interactive graphs and provides detailed information sourced from the USGS Earthquake API. Built using an object‑oriented design and modular structure, QuakeWatch separates templates, utility functions, and route definitions, making it both scalable and maintainable. The application is also containerized with Docker for easy deployment.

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

## Features

- **Real-Time & Historical Data:** Fetches earthquake data from the USGS API.
- **Interactive Graphs:** Displays earthquake counts over various time periods (e.g., last 30 days, 5-year view) using Matplotlib.
- **Top Earthquake Events:** Shows the top 5 worldwide earthquakes (last 30 days) by magnitude.
- **Recent Earthquake Details:** Highlights the most recent earthquake event.
- **RESTful Endpoints:** Provides endpoints for health checks, status, connectivity tests, and raw data.
- **Clean UI:** Built with Bootstrap 5, featuring a professional navigation bar with a logo.
- **Dockerized:** Easily containerized for streamlined deployment.

## Project Structure

```text
quakewatch-devops/
├── .dockerignore
├── .gitignore
├── Dockerfile
├── README.md
├── app.py
├── dashboard.py
├── docker-compose.yml
├── docs/
│   ├── images/
│   │   └── phase-2/
│   │       ├── cronjob-health-check.png
│   │       ├── cronjob.png
│   │       └── hpa-scale-up.png
│   ├── phase-1-docker.md
│   └── phase-2-kubernetes.md
├── k8s/
│   ├── configmap.yaml
│   ├── cronjob.yaml
│   ├── deployment.yaml
│   ├── hpa.yaml
│   ├── namespace.yaml
│   ├── pod.yaml
│   ├── secret.yaml
│   └── service.yaml
├── requirements.txt
├── static/
│   └── experts-logo.svg
├── templates/
│   ├── base.html
│   ├── graph_dashboard.html
│   ├── index.html
│   └── main_page.html
└── utils.py
```

## Installation

### Locally

1. **Clone the Repository:**

   ```bash
   git clone https://github.com/mulufan/quakewatch-devops.git
   cd quakewatch-devops
   ```

2. **Set Up a Virtual Environment (optional but recommended):**

   ```bash
   python -m venv venv
   source venv/bin/activate   # On Windows: venv\Scripts\activate
   ```

3. **Install Dependencies:**

   ```bash
   pip install -r requirements.txt
   ```

## Running the Application Locally

1. **Start the Flask Application:**

   ```bash
   python app.py
   ```

2. **Access the Application:**

   Open your browser and visit [http://127.0.0.1:5000](http://127.0.0.1:5000) to view the dashboard.

## Running the Application with Docker

### Docker Compose

From the cloned repository, run:

```bash
docker compose up --build -d
```

To stop the application:

```bash
docker compose down
```

### Docker Hub

```bash
docker pull muluf/quakewatch:latest
docker run --rm -p 127.0.0.1:5000:5000 muluf/quakewatch:latest
```

Open your browser and visit [http://127.0.0.1:5000](http://127.0.0.1:5000) to view the dashboard.

## Custom Jinja2 Filter

The project includes a custom filter `timestamp_to_str` that converts epoch timestamps to human-readable strings. This filter is registered during application initialization and is used in the templates to format earthquake event times.

## Known Issues

- **SSL Warning:** You might see a warning regarding LibreSSL when using urllib3. This is informational and does not affect the functionality of the application.
- **Matplotlib Backend:** The application forces Matplotlib to use the `Agg` backend for headless rendering. Ensure this setting is applied before any Matplotlib imports to avoid GUI-related errors.

## Acknowledgments

This project is part of the DevOps Experts course.

The original QuakeWatch application was provided by the course instructor.

Original repository:
https://github.com/EduardUsatchev/QuakeWatch

The DevOps implementation, infrastructure configuration,
automation, and documentation are my own contributions.
