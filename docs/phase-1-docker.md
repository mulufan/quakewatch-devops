# Phase 1 - Docker

## Implementation

Containerized the QuakeWatch Flask application using
Docker and Docker Compose.

- Created a Dockerfile using `python:3.14-slim`.
- Added a `.dockerignore` file to exclude unnecessary files.
- Added Docker Compose for local deployment.
- Built and published the image to Docker Hub.

## Build and Run

```bash
docker build -t quakewatch:dev .
docker run --rm -p 127.0.0.1:5000:5000 quakewatch:dev
```

## Docker Compose

```bash
docker compose up --build -d
```

The application is available at http://localhost:5000.

To stop the application:

```bash
docker compose down
```

## Docker Hub

The image is published to Docker Hub with versioned tags.
The `latest` tag points to the latest stable release.

```bash
docker pull muluf/quakewatch:latest
docker run --rm -p 127.0.0.1:5000:5000 muluf/quakewatch:latest
```

[Docker Hub Repository](https://hub.docker.com/r/muluf/quakewatch)