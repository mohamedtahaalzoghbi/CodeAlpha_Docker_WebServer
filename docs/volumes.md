# Docker Volumes Explained

## Why Volumes?

Containers are ephemeral by design. When a container is removed, all data written inside its writable layer is lost forever. Volumes provide persistent storage that survives container restarts and removals.

## Types of Storage

| Type | Description | Managed By |
|------|-------------|------------|
| **Named Volumes** | Stored in Docker's managed directory (`/var/lib/docker/volumes/`) | Docker |
| **Bind Mounts** | Mounts a host directory directly into the container | User |
| **tmpfs Mounts** | Stored in memory only, never written to disk | Docker |

## Volume Comparison

| Feature | Named Volume | Bind Mount | tmpfs |
|---------|-------------|------------|-------|
| Persistence | Yes | Yes | No (RAM) |
| Backup | Easy (docker CLI) | Manual | N/A |
| Performance | Native | Native | Fastest |
| Host access | Difficult (managed path) | Direct | N/A |
| Sharing between containers | Easy | Easy | N/A |
| Use case | Databases, config | Development, config files | Secrets, temp data |

## Volumes in Our Project

In `docker-compose.yml`, we use two bind mounts:

```yaml
volumes:
  - ./html:/usr/share/nginx/html:ro
  - ./nginx/nginx.conf:/etc/nginx/nginx.conf:ro
```

### First bind mount: HTML files
- **Host**: `./html` (project's html directory)
- **Container**: `/usr/share/nginx/html` (Nginx's document root)
- **`:ro`**: Read-only — the container cannot modify files

This allows you to edit `index.html` on your host and see changes immediately without rebuilding the image.

### Second bind mount: Nginx config
- **Host**: `./nginx/nginx.conf`
- **Container**: `/etc/nginx/nginx.conf`
- **`:ro`**: Read-only

## Without Volumes (Static Content)

If we didn't use volumes, the HTML would be baked into the image at build time via `COPY`. Changes would require:

```bash
# Edit index.html
# Rebuild the image
docker build -t nginx-webserver .
# Recreate the container
docker rm -f nginx-webserver
docker run -d --name nginx-webserver -p 8080:80 nginx-webserver
```

## With Volumes (Live Development)

With bind mounts, changes are instant:

```bash
# Edit index.html on your host
# Just reload the browser — changes are live
```

## Named Volume Example

For persistent data like logs or databases:

```yaml
volumes:
  nginx-logs:

services:
  webserver:
    volumes:
      - nginx-logs:/var/log/nginx
```

## Managing Volumes

```bash
# List volumes
docker volume ls

# Create a named volume
docker volume create nginx-data

# Inspect a volume
docker volume inspect nginx-data

# Remove unused volumes
docker volume prune

# Backup a volume
docker run --rm -v nginx-data:/data -v .:/backup alpine tar czf /backup/nginx-data.tar.gz -C /data .
```

## Key Takeaway

Use volumes for:
- Persistent data (databases, uploads)
- Configuration files you want to edit without rebuilding
- Sharing data between containers
- Development workflows with hot-reloading

Do not use volumes for:
- Application code that differs per environment (use multi-stage builds)
- Secrets (use Docker secrets in Swarm)
