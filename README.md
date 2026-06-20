# Web Server using Docker

[![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)](https://docker.com)
[![Nginx](https://img.shields.io/badge/Nginx-009639?style=for-the-badge&logo=nginx&logoColor=white)](https://nginx.org)
[![Alpine Linux](https://img.shields.io/badge/Alpine_Linux-0D597F?style=for-the-badge&logo=alpine-linux&logoColor=white)](https://alpinelinux.org)

A production-ready Docker containerized web server using **Nginx on Alpine Linux**. Built as a **DevOps Engineering internship** project to demonstrate containerization fundamentals, Docker best practices, and modern deployment workflows.

---

## Table of Contents

- [Project Overview](#project-overview)
- [Folder Structure](#folder-structure)
- [Prerequisites](#prerequisites)
- [Quick Start](#quick-start)
- [Build Instructions](#build-instructions)
- [Run Instructions](#run-instructions)
- [Stop and Remove Container](#stop-and-remove-container)
- [Using Docker Compose](#using-docker-compose)
- [Verify the Container is Running](#verify-the-container-is-running)
- [Health Check](#health-check)
- [Screenshots](#screenshots)
- [Docker Commands Reference](#docker-commands-reference)
- [Container Lifecycle](#container-lifecycle)
- [Networking](#networking)
- [Volumes and Data Persistence](#volumes-and-data-persistence)
- [Docker Best Practices Applied](#docker-best-practices-applied)
- [Why Docker in DevOps](#why-docker-is-useful-in-devops)
- [Troubleshooting](#troubleshooting)
- [Documentation](#documentation)
- [License](#license)

---

## Project Overview

This project deploys a **production-ready Nginx web server inside a Docker container**. The webpage dynamically displays:

- Project title and internship name
- Container running status
- Hostname of the container
- Current date and time (live-updating)
- Container metadata

The image is built on **Alpine Linux** for minimal footprint (~23 MB), includes **health checks** for production reliability, uses **bind mounts** for live development, and follows **Docker security best practices**.

### Learning Objectives

- Understand Docker containerization basics
- Deploy and manage a web server inside Docker containers
- Understand the container lifecycle and essential Docker commands
- Monitor container health and troubleshoot issues
- Apply container-based deployment best practices

---

## Folder Structure

```
docker-nginx-webserver/
├── Dockerfile              # Image build instructions
├── docker-compose.yml      # Multi-service orchestration
├── .dockerignore           # Files excluded from Docker build
├── README.md               # Project documentation (this file)
├── html/
│   └── index.html          # Professional responsive web page
├── nginx/
│   └── nginx.conf          # Nginx configuration
├── scripts/
│   ├── healthcheck.sh      # Container health check script
│   └── entrypoint.sh       # Container startup script
├── screenshots/            # Screenshots directory
└── docs/
    ├── docker-commands.md      # All Docker commands explained
    ├── container-lifecycle.md  # Container lifecycle explained
    ├── networking.md           # Docker networking explained
    ├── volumes.md              # Docker volumes explained
    ├── interview-questions.md  # Interview Q&A
    ├── viva-questions.md       # Viva Q&A
    ├── linkedin-post.md        # LinkedIn post content
    ├── video-script.md         # Video explanation script
    └── github-setup.md         # GitHub setup guide
```

---

## Prerequisites

- [Docker](https://docs.docker.com/get-docker/) installed (version 20.10+)
- [Docker Compose](https://docs.docker.com/compose/install/) (optional, for Compose workflow)
- A terminal (PowerShell, bash, or zsh)
- A web browser

Verify installation:

```bash
docker --version
docker compose version
```

---

## Quick Start

The fastest way to get the web server running:

```bash
# Clone or navigate to the project
cd docker-nginx-webserver

# Build and start with Docker Compose
docker compose up -d

# Open in browser
# http://localhost:8080
```

---

## Build Instructions

### Method 1: Using Docker CLI

```bash
# Build the Docker image
docker build -t nginx-webserver .
```

| Flag | Purpose |
|------|---------|
| `build` | Builds an image from a Dockerfile |
| `-t nginx-webserver` | Tags the image with a name |
| `.` | Build context — current directory |

### Method 2: Using Docker Compose

```bash
docker compose build
```

---

## Run Instructions

### Method 1: Using Docker CLI

```bash
# Run the container in detached mode with port mapping
docker run -d --name nginx-webserver -p 8080:80 nginx-webserver
```

| Flag | Purpose |
|------|---------|
| `run` | Creates and starts a container |
| `-d` | Detached mode (runs in background) |
| `--name nginx-webserver` | Assigns a name to the container |
| `-p 8080:80` | Maps host port 8080 to container port 80 |

### Method 2: Using Docker Compose

```bash
docker compose up -d
```

---

## Stop and Remove Container

### Stop the container

```bash
# Gracefully stop (sends SIGTERM)
docker stop nginx-webserver

# Or with Compose
docker compose down
```

### Remove the container

```bash
# Remove stopped container
docker rm nginx-webserver

# Force remove running container
docker rm -f nginx-webserver

# Remove container, network, and volumes with Compose
docker compose down -v
```

### Clean up completely

```bash
# Remove the image
docker rmi nginx-webserver

# Docker system cleanup (unused containers, networks, images)
docker system prune

# Remove everything including volumes
docker system prune -a --volumes
```

---

## Using Docker Compose

### Start services

```bash
docker compose up -d
```

### View running services

```bash
docker compose ps
```

### View logs

```bash
docker compose logs -f
```

### Rebuild and start

```bash
docker compose up -d --build
```

### Stop services

```bash
docker compose down
```

---

## Verify the Container is Running

```bash
# Check running containers
docker ps

# Check container logs
docker logs nginx-webserver

# Check container details
docker inspect nginx-webserver

# Test the web server
curl http://localhost:8080
```

Open **http://localhost:8080** in your browser. You should see the responsive status page with:

- Green **"Docker Container Running Successfully"** banner
- Container **hostname**
- Current **date and time** (updating every second)
- Container **status** (Active & Healthy)
- **Server** information (Nginx 1.25)

---

## Health Check

Docker's built-in health check monitors the container automatically.

### How it works

Every **30 seconds**, Docker runs `curl -f http://localhost/` inside the container. If the command fails **3 times consecutively**, the container is marked **unhealthy**.

### View health status

```bash
# Detailed health info
docker inspect --format='{{json .State.Health}}' nginx-webserver

# Quick status check
docker inspect --format='{{.State.Health.Status}}' nginx-webserver
```

### Expected output (healthy)

```json
{
  "Status": "healthy",
  "FailingStreak": 0,
  "Log": [...]
}
```

---

## Screenshots

Capture the following screenshots for your submission:

| # | Screenshot | Description |
|---|-----------|-------------|
| 1 | `screenshots/01-folder-structure.png` | Project folder structure in VS Code or terminal |
| 2 | `screenshots/02-dockerfile.png` | Dockerfile content |
| 3 | `screenshots/03-build-output.png` | `docker build -t nginx-webserver .` terminal output |
| 4 | `screenshots/04-docker-images.png` | `docker images` showing nginx-webserver image |
| 5 | `screenshots/05-run-container.png` | `docker run -d --name nginx-webserver -p 8080:80 nginx-webserver` |
| 6 | `screenshots/06-docker-ps.png` | `docker ps` showing running container |
| 7 | `screenshots/07-browser.png` | Browser showing the responsive status page at localhost:8080 |
| 8 | `screenshots/08-healthcheck.png` | `docker inspect` showing health status |
| 9 | `screenshots/09-docker-compose-up.png` | `docker compose up -d` output |
| 10 | `screenshots/10-docker-compose-ps.png` | `docker compose ps` output |
| 11 | `screenshots/11-container-logs.png` | `docker logs nginx-webserver` output |
| 12 | `screenshots/12-stop-container.png` | `docker stop` and `docker rm` commands |

---

## Docker Commands Reference

See the full reference in [docs/docker-commands.md](docs/docker-commands.md).

### Essential Commands

| Command | Description |
|---------|-------------|
| `docker build -t nginx-webserver .` | Build image from Dockerfile |
| `docker images` | List all images |
| `docker run -d --name nginx-webserver -p 8080:80 nginx-webserver` | Create and start container |
| `docker ps` | List running containers |
| `docker stop nginx-webserver` | Stop a running container |
| `docker start nginx-webserver` | Start a stopped container |
| `docker rm nginx-webserver` | Remove a stopped container |
| `docker logs nginx-webserver` | View container logs |
| `docker exec -it nginx-webserver sh` | Open shell inside container |
| `docker inspect nginx-webserver` | View container metadata |

---

## Container Lifecycle

### Lifecycle States

1. **Image** — Read-only template (built from Dockerfile)
2. **Created** — Writable layer added, ready to start
3. **Running** — Container process is executing
4. **Paused** — Processes frozen via cgroups freezer
5. **Stopped** — Main process exited, container exists
6. **Removed** — Writable layer deleted, container gone

### State transitions

```
Image → Created → Running ↔ Paused
                   Running → Stopped → Removed
                   Running → Stopped → Running
```

For detailed explanation, see [docs/container-lifecycle.md](docs/container-lifecycle.md).

---

## Networking

| Concept | Explanation |
|---------|-------------|
| **Port Mapping** | `-p 8080:80` forwards host port 8080 to container port 80 |
| **Bridge Network** | Default isolated network for containers |
| **Custom Network** | `nginx-web-network` bridge network for service discovery |
| **DNS** | Compose services resolve each other by service name |

For detailed explanation, see [docs/networking.md](docs/networking.md).

---

## Volumes and Data Persistence

| Volume | Host Path | Container Path |
|--------|-----------|----------------|
| HTML files | `./html` | `/usr/share/nginx/html:ro` |
| Nginx config | `./nginx/nginx.conf` | `/etc/nginx/nginx.conf:ro` |

The `:ro` flag makes volumes read-only inside the container for security.

For detailed explanation, see [docs/volumes.md](docs/volumes.md).

---

## Docker Best Practices Applied

1. **Minimal base image** — `nginx:1.25-alpine` (~23 MB) reduces attack surface
2. **Non-root user** — `USER nginx` prevents privilege escalation
3. **Health check** — Automatic failure detection for production reliability
4. **Read-only volumes** — `:ro` prevents container from modifying mounted files
5. **Layer caching** — Frequently changing instructions placed last in Dockerfile
6. **.dockerignore** — Excludes unnecessary files from build context
7. **Specific version tags** — Pinned `1.25-alpine`, never `latest`
8. **Security headers** — Nginx configured with X-Frame-Options, XSS Protection, etc.
9. **Log limits** — Docker Compose configures max log size and file count
10. **Timezone** — Explicit `TZ=UTC` for consistent logging

---

## Why Docker is Useful in DevOps

| Benefit | Description |
|---------|-------------|
| **Consistency** | Same environment across dev, test, and production |
| **Isolation** | Applications run in isolated containers with their own dependencies |
| **Portability** | Run anywhere — laptop, server, cloud, or edge |
| **Speed** | Containers start in milliseconds, not minutes |
| **Efficiency** | Share OS kernel, use fewer resources than VMs |
| **Scalability** | Scale horizontally with orchestrators like Kubernetes |
| **CI/CD** | Build once, deploy everywhere — ideal for pipelines |
| **Version Control** | Docker images can be versioned and rolled back |
| **Microservices** | Natural fit for service-oriented architecture |
| **Immutable Infrastructure** | Replace, don't patch — rebuild images for updates |

---

## Troubleshooting

### 1. Port already in use

**Error:** `Error response from daemon: Ports are not available: listen tcp 0.0.0.0:8080: bind: An attempt was made to access a socket in a way forbidden by its access permissions.`

**Solution:** Use a different port:

```bash
docker run -d --name nginx-webserver -p 9090:80 nginx-webserver
```

Then access **http://localhost:9090**.

### 2. Docker daemon not running

**Error:** `Cannot connect to the Docker daemon at ... Is the docker daemon running?`

**Solution:** Start Docker Desktop (Windows/Mac) or the Docker service (Linux):

```bash
# Windows: Start "Docker Desktop" from Start Menu
# Linux:
sudo systemctl start docker
```

### 3. Permission denied

**Error:** `permission denied while trying to connect to the Docker daemon socket`

**Solution:** Add your user to the docker group (Linux) or run terminal as administrator (Windows):

```bash
# Linux
sudo usermod -aG docker $USER
# Log out and back in
```

### 4. Container exits immediately

**Problem:** Container starts and stops right away.

**Solution:** Check logs:

```bash
docker logs nginx-webserver
```

Common cause: Nginx config syntax error or port conflict inside container. Verify the nginx.conf is valid.

### 5. Health check always unhealthy

**Problem:** `docker inspect` shows `"Status": "unhealthy"`.

**Solution:**

```bash
# Check if curl is installed in the container
docker exec nginx-webserver which curl

# Test the healthcheck command manually
docker exec nginx-webserver curl -f http://localhost/
```

### 6. Changes to HTML not showing

**Problem:** Edited `index.html` but browser still shows old content.

**Solution:** Hard refresh the browser (Ctrl+Shift+R / Cmd+Shift+R) or clear browser cache. The bind mount updates files in real-time, but the browser may cache the page.

### 7. Docker build fails

**Error:** Various build failures.

**Solution:**

```bash
# Rebuild without cache
docker build --no-cache -t nginx-webserver .

# Check Dockerfile syntax
# Ensure all paths in COPY exist
# Check internet connectivity for package downloads
```

### 8. "WSL 2" or virtualization errors (Windows)

**Error:** WSL 2 related errors on Windows.

**Solution:** Enable virtualization in BIOS and enable WSL 2:

```powershell
# Run as Administrator
dism.exe /online /enable-feature /featurename:Microsoft-Windows-Subsystem-Linux /all /norestart
dism.exe /online /enable-feature /featurename:VirtualMachinePlatform /all /norestart
# Restart and install WSL 2 kernel update
```

### 9. docker-compose command not found

**Solution:** Use `docker compose` (Docker Compose V2, built into Docker CLI) instead of `docker-compose` (standalone V1):

```bash
docker compose up -d
```

### 10. Container DNS issues

**Problem:** Container cannot resolve hostnames.

**Solution:**

```bash
# Check DNS configuration
docker inspect nginx-webserver | findstr "DNS"

# Restart Docker daemon if needed
# Or specify DNS server
docker run -d --dns 8.8.8.8 --name nginx-webserver -p 8080:80 nginx-webserver
```

---

## Documentation

All detailed documentation is in the [docs/](docs/) directory:

| File | Content |
|------|---------|
| [docker-commands.md](docs/docker-commands.md) | Complete Docker commands reference |
| [container-lifecycle.md](docs/container-lifecycle.md) | Container lifecycle explained with diagram |
| [networking.md](docs/networking.md) | Docker networking concepts explained |
| [volumes.md](docs/volumes.md) | Docker volumes and data persistence |
| [interview-questions.md](docs/interview-questions.md) | 15 interview questions with answers |
| [viva-questions.md](docs/viva-questions.md) | Viva questions with answers |
| [linkedin-post.md](docs/linkedin-post.md) | LinkedIn post, repo description, and tags |
| [video-script.md](docs/video-script.md) | 3-5 minute video explanation script |
| [github-setup.md](docs/github-setup.md) | GitHub repository setup guide |

---

## License

This project is created for educational purposes as part of a DevOps Engineering internship.
