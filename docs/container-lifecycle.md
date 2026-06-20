# Container Lifecycle Explained

A Docker container goes through several states during its lifetime. Understanding this lifecycle is fundamental to managing containers effectively.

## Lifecycle States

```
+-----------+     docker create     +----------+
|   Image   | -------------------> |  Created  |
+-----------+                      +----------+
                                        |
                                   docker start
                                        |
                                        v
                                  +----------+     docker pause     +---------+
                                  | Running  | <-----------------> | Paused  |
                                  +----------+     docker unpause  +---------+
                                      |    |
          docker stop (SIGTERM)        |    | docker kill (SIGKILL)
                                      |    |
                                      v    v
                                  +----------+     docker rm     +---------+
                                  | Stopped  | ---------------> | Removed |
                                  +----------+                  +---------+
```

## Stage-by-Stage Breakdown

### 1. Image (Build Time)
An image is a read-only template with instructions for creating a container. It is built from a Dockerfile and stored in the local registry or a remote registry like Docker Hub.

### 2. Created
When `docker create` is run, a writable container layer is added on top of the image. The container is ready to start but not running. Filesystem snapshots are prepared.

### 3. Running
`docker start` (or `docker run` which does create + start) executes the container's entrypoint/command. The container process runs until:
- The main process exits
- `docker stop` sends SIGTERM (graceful shutdown)
- `docker kill` sends SIGKILL (immediate stop)

### 4. Paused
`docker pause` freezes all processes using cgroups freezer. The container is still "running" but no CPU is consumed. Memory is preserved. `docker unpause` resumes execution.

### 5. Stopped
The main process has exited. The container still exists on disk with its writable layer. You can restart it with `docker start`. Logs and metadata are preserved.

### 6. Removed
`docker rm` deletes the container's writable layer and metadata. The container no longer exists. Data in the writable layer is lost unless volumes were used.

## Container Lifecycle in Our Project

```bash
# Build the image from Dockerfile
docker build -t nginx-webserver .

# Create and start container (run = create + start)
docker run -d --name nginx-webserver -p 8080:80 nginx-webserver

# Container is now in RUNNING state

# Pause the container (freezes Nginx process)
docker pause nginx-webserver

# Resume the container
docker unpause nginx-webserver

# Gracefully stop the container
docker stop nginx-webserver

# Start it again
docker start nginx-webserver

# Force remove (stop + remove)
docker rm -f nginx-webserver
```

## Key Concepts

- **Ephemeral by nature**: Containers are designed to be stateless. Any data written inside the container is lost when the container is removed.
- **Exit codes**: `0` = success, `1` = application error, `137` = SIGKILL (128 + 9), `143` = SIGTERM (128 + 15).
- **Restart policies**: `no`, `on-failure`, `always`, `unless-stopped` control automatic restart behavior.
- **Detached vs Foreground**: `-d` runs in background; without it, logs stream to terminal and Ctrl+C stops the container.
