# Interview Questions & Answers

## Q1: What is Docker and why is it used?
**A:** Docker is a containerization platform that packages applications and their dependencies into lightweight, portable containers. It is used to ensure consistency across development, testing, and production environments, eliminate "it works on my machine" problems, and enable microservices architecture.

## Q2: What is the difference between a Docker image and a container?
**A:** An image is a read-only template with instructions for creating a container. Think of it as a class/blueprint. A container is a runnable instance of an image — the actual running process with its own filesystem, network, and process space. Think of it as an object/instance.

## Q3: Explain the Dockerfile instructions you used in this project.
**A:**
- `FROM`: Sets the base image (nginx:1.25-alpine)
- `LABEL`: Adds metadata (maintainer, version)
- `RUN`: Executes commands during build (install curl, set permissions)
- `COPY`: Copies files from host into the image
- `ENV`: Sets environment variables (TZ=UTC)
- `HEALTHCHECK`: Defines a command to check container health
- `EXPOSE`: Documents which port the container listens on
- `USER`: Switches to non-root user for security
- `CMD`: Provides default command when container starts

## Q4: How does Docker networking work?
**A:** Docker creates virtual network interfaces. By default, containers use the bridge network, which provides NAT-based outbound access and allows inter-container communication on the same bridge. Port mapping (`-p 8080:80`) forwards host traffic to container ports. Docker also supports host, overlay, macvlan, and none network drivers.

## Q5: What is a multi-stage build and why would you use it?
**A:** Multi-stage builds use multiple FROM statements in a single Dockerfile. Each FROM is a new stage. You can copy artifacts from earlier stages into the final stage. This keeps the final image small by excluding build tools and intermediate files. For example, compile a Go binary in stage 1 and copy only the binary into a scratch-based final stage.

## Q6: How do you debug a container that fails to start?
**A:**
1. Check logs: `docker logs <container>`
2. Inspect state: `docker inspect <container>`
3. Run interactively: `docker run -it <image> sh` to test manually
4. Check resource limits, port conflicts, and volume permissions
5. Verify the healthcheck command works inside the container

## Q7: What is the difference between CMD and ENTRYPOINT?
**A:** `ENTRYPOINT` defines the executable that always runs. `CMD` provides default arguments to ENTRYPOINT or can be overridden. If both are used, the container runs `ENTRYPOINT + CMD`. If only CMD is used, it's the default command. `CMD` is easily overridden at runtime (e.g., `docker run image echo hi`), while `ENTRYPOINT` requires `--entrypoint` to override.

## Q8: How do you handle persistent data in Docker?
**A:** Using volumes (named volumes managed by Docker) or bind mounts (host directory mounted into the container). Volumes persist data beyond the container's lifecycle and can be shared between containers. They are essential for databases, logs, and configuration files.

## Q9: What is Docker Compose and when should you use it?
**A:** Docker Compose is a tool for defining and running multi-container Docker applications. You define services, networks, and volumes in a YAML file. Use it when your application has multiple interconnected services (e.g., web server + database + cache). It simplifies orchestration with a single `docker-compose up` command.

## Q10: Explain the container lifecycle stages.
**A:** Created (image + writable layer prepared) -> Running (process executing) -> Paused (frozen via cgroups) -> Stopped (process exited, container exists) -> Removed (writable layer deleted). Containers can transition between Running and Paused, and back from Stopped to Running.

## Q11: What security best practices should you follow in Docker?
**A:**
- Use official base images and pin versions
- Run as non-root user (USER directive)
- Keep images small (Alpine, multi-stage builds)
- Scan images for vulnerabilities
- Don't store secrets in images (use secrets or env vars at runtime)
- Use read-only root filesystem when possible
- Limit capabilities with `--cap-drop=ALL`
- Use `.dockerignore` to avoid sending unnecessary files to the daemon

## Q12: What is the HEALTHCHECK instruction and why is it important?
**A:** HEALTHCHECK tells Docker how to test if a container is working correctly. Docker runs the command periodically. If it fails repeatedly, the container state becomes "unhealthy". Orchestrators like Docker Swarm and Kubernetes use this to restart unhealthy containers automatically. It's crucial for production reliability.

## Q13: How would you deploy this project to production?
**A:**
1. Push the image to a registry (Docker Hub, ECR, GCR)
2. Use an orchestrator (Docker Swarm, Kubernetes, ECS)
3. Set up CI/CD pipeline (GitHub Actions, Jenkins)
4. Configure reverse proxy (Nginx, Traefik) with TLS
5. Implement monitoring (Prometheus, Grafana)
6. Set up log aggregation (ELK stack, Loki)
7. Use infrastructure as code (Terraform, Pulumi)

## Q14: What is the difference between docker stop and docker kill?
**A:** `docker stop` sends SIGTERM (signal 15) to the main process, allowing graceful shutdown. If the process doesn't stop within a timeout (default 10s), Docker sends SIGKILL. `docker kill` sends SIGKILL (signal 9) immediately, forcefully terminating the process without cleanup.

## Q15: Explain the concept of layer caching in Docker builds.
**A:** Each Dockerfile instruction creates a layer. Docker caches each layer after a successful build. On subsequent builds, if the instruction and context haven't changed, Docker reuses the cached layer. This speeds up builds significantly. To optimize, put instructions that change infrequently (installing packages) early in the Dockerfile, and frequently changing code (COPY of source) later.
