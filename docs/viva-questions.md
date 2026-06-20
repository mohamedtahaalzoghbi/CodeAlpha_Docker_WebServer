# Viva Questions & Answers

## Q1: What is the purpose of this project?
**A:** This project demonstrates how to deploy a production-ready Nginx web server inside a Docker container. It covers Docker image creation, container lifecycle management, networking, volumes, health checks, and best practices for containerization.

## Q2: Why did you choose Nginx over Apache?
**A:** Nginx is lightweight (especially the Alpine variant), uses an event-driven architecture that handles high concurrency with low memory usage, and is the industry standard for serving static content and acting as a reverse proxy. The Alpine-based image is only ~23MB, much smaller than Apache-based images.

## Q3: What is the significance of the Alpine tag in the base image?
**A:** Alpine Linux is a security-oriented, lightweight Linux distribution based on musl libc and BusyBox. Using `nginx:1.25-alpine` results in a much smaller image (~23MB vs ~187MB for the full Nginx image), reducing attack surface, faster downloads, and less disk usage.

## Q4: How does the HEALTHCHECK instruction work?
**A:** HEALTHCHECK runs `curl -f http://localhost/` every 30 seconds inside the container. If the command exits with a non-zero status, Docker increments a failure counter. After 3 consecutive failures, the container's status changes from "healthy" to "unhealthy". Orchestrators can then automatically restart the container.

## Q5: Why did you use a bind mount for the HTML folder?
**A:** Bind mounts allow us to edit files on the host (e.g., `index.html`) and see changes reflected in the container immediately without rebuilding the image. The `:ro` flag ensures the container cannot modify the files, adding a layer of security.

## Q6: Explain the `docker-compose.yml` structure.
**A:** It defines a single service called `webserver` that:
- Builds from the Dockerfile
- Names the container `nginx-webserver`
- Maps host port 8080 to container port 80
- Mounts `./html` and `./nginx.conf` as read-only volumes
- Attaches to a custom bridge network
- Configures a health check
- Sets environment variables
- Defines logging limits

## Q7: What happens when you run `docker-compose up -d`?
**A:**
1. Docker Compose reads the `docker-compose.yml` file
2. It builds the image if it doesn't exist (or if `--build` is used)
3. It creates the custom bridge network `nginx-web-network`
4. It creates and starts the `webserver` container in detached mode
5. It attaches the container to the network with port mapping

## Q8: How would you scale this setup?
**A:** For horizontal scaling:
1. Add a reverse proxy (Nginx, HAProxy) to distribute traffic
2. Use `docker-compose up --scale webserver=3` (with Compose)
3. Or use Docker Swarm/Kubernetes for production orchestration
4. For the current setup, you'd need a shared volume or externalize state

## Q9: How do you check if the container is healthy?
**A:**
```bash
docker inspect --format='{{json .State.Health}}' nginx-webserver
```
Or with Compose:
```bash
docker-compose ps
```

## Q10: What improvements would you make for production?
**A:**
- Add TLS/SSL certificates with Let's Encrypt
- Implement CI/CD pipeline (GitHub Actions)
- Use Docker secrets for sensitive data
- Set resource limits (CPU/memory)
- Add log aggregation (ELK or Loki)
- Implement monitoring (Prometheus + Grafana)
- Use multi-stage builds to further optimize image size
- Set up Kubernetes for orchestration
