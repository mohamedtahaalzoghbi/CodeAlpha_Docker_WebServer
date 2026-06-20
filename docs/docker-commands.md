# Docker Commands Explained

## Image Management

| Command | Description |
|---------|-------------|
| `docker build -t nginx-webserver .` | Builds a Docker image from the Dockerfile in the current directory, tagging it as `nginx-webserver` |
| `docker images` | Lists all locally stored Docker images |
| `docker rmi nginx-webserver` | Removes the `nginx-webserver` image from local storage |
| `docker pull nginx:1.25-alpine` | Downloads the Nginx Alpine image from Docker Hub without building |
| `docker tag nginx-webserver user/nginx-webserver:latest` | Tags an image for pushing to a registry |

## Container Lifecycle

| Command | Description |
|---------|-------------|
| `docker run -d --name nginx-webserver -p 8080:80 nginx-webserver` | Creates and starts a container in detached mode, mapping host port 8080 to container port 80 |
| `docker ps` | Lists running containers |
| `docker ps -a` | Lists all containers (including stopped) |
| `docker stop nginx-webserver` | Stops a running container gracefully (SIGTERM) |
| `docker start nginx-webserver` | Starts a stopped container |
| `docker restart nginx-webserver` | Restarts a container |
| `docker rm nginx-webserver` | Removes a stopped container |
| `docker rm -f nginx-webserver` | Force removes a running container |
| `docker pause nginx-webserver` | Pauses all processes in a container |
| `docker unpause nginx-webserver` | Unpauses a paused container |

## Inspection & Debugging

| Command | Description |
|---------|-------------|
| `docker logs nginx-webserver` | Shows logs from the container |
| `docker logs -f nginx-webserver` | Follows log output in real time |
| `docker exec -it nginx-webserver sh` | Opens an interactive shell inside the running container |
| `docker inspect nginx-webserver` | Returns detailed JSON metadata about the container |
| `docker stats nginx-webserver` | Shows live CPU, memory, and network usage |
| `docker top nginx-webserver` | Lists running processes inside the container |
| `docker port nginx-webserver` | Shows port mappings for the container |

## Health Check

| Command | Description |
|---------|-------------|
| `docker inspect --format='{{json .State.Health}}' nginx-webserver` | Shows health check status in JSON format |
| `docker events --filter container=nginx-webserver` | Streams real-time events from the container |

## Docker Compose

| Command | Description |
|---------|-------------|
| `docker-compose up -d` | Builds and starts all services in detached mode |
| `docker-compose down` | Stops and removes all containers, networks |
| `docker-compose ps` | Lists containers managed by compose |
| `docker-compose logs -f` | Follows logs from all services |
| `docker-compose build` | Builds or rebuilds images without starting |
| `docker-compose restart` | Restarts all services |

## Network Commands

| Command | Description |
|---------|-------------|
| `docker network ls` | Lists all Docker networks |
| `docker network inspect web-network` | Shows details of a specific network |
| `docker network create my-network` | Creates a new bridge network |
| `docker network connect web-network nginx-webserver` | Connects a container to a network |
| `docker network disconnect web-network nginx-webserver` | Disconnects a container from a network |

## Volume Commands

| Command | Description |
|---------|-------------|
| `docker volume ls` | Lists all volumes |
| `docker volume create my-volume` | Creates a named volume |
| `docker volume inspect my-volume` | Shows volume details |
| `docker volume prune` | Removes all unused volumes |

## Cleanup Commands

| Command | Description |
|---------|-------------|
| `docker system df` | Shows disk usage by Docker objects |
| `docker system prune` | Removes unused containers, networks, images (not volumes) |
| `docker system prune -a --volumes` | Removes all unused Docker objects including volumes |
