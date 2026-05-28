# TP1 - Docker Compose & Dockerfile Assignment

This project contains the implementation of a Docker Compose setup with 2 nginx instances and 1 apache instance, along with a Dockerfile based on Debian:latest.

## Project Structure

- `docker-compose.yml` - Orchestration file for the 3 services (2 nginx + 1 apache)
- `index.html` - Welcome page served by all three instances
- `Dockerfile` - Custom Debian image with environment configuration
- `README.md` - This file

## Getting Started

### Using Docker Compose

To start all services:

```bash
docker-compose up -d
```

The services will be available at:
- Nginx 1: http://localhost:8081
- Nginx 2: http://localhost:8082
- Apache: http://localhost:8083

To stop the services:

```bash
docker-compose down
```

### Building the Dockerfile

To build the custom Debian image:

```bash
docker build -t debian-config:latest .
```

To run the container:

```bash
docker run -it debian-config:latest
```

To verify the environment configuration:

```bash
docker run -it debian-config:latest cat /root/.env
```

## What Each Component Does

- **docker-compose.yml**: Creates a multi-container environment with 2 nginx servers on ports 8081 and 8082, and 1 Apache server on port 8083. All mount the index.html file as a read-only volume.

- **index.html**: A styled HTML page displaying "bienvenue sur mon service" (Welcome to my service in French).

- **Dockerfile**: Creates a Debian:latest image with a configuration file at `/root/.env` containing the line `KEY=12345`.

## Assignment Requirements

✅ Docker Compose with 2 nginx instances and 1 apache instance
✅ All 3 instances display "bienvenue sur mon service"
✅ Message stored in index.html in the same directory as docker-compose.yml
✅ Dockerfile based on Debian:latest
✅ Config file in /root with KEY=12345
✅ Public Git repository (HTTPS accessible)
