# Docker Networking Explained

## How Docker Networking Works

Docker networking allows containers to communicate with each other and with the outside world. Docker creates virtual network interfaces and uses Linux network namespaces to isolate container networks.

## Network Types

| Network Type | Description | Use Case |
|-------------|-------------|----------|
| **bridge** | Default network driver. Containers on the same bridge can communicate. | Single-host container communication |
| **host** | Container uses the host's network stack directly. No port mapping needed. | Performance-critical, low-latency apps |
| **none** | No network access except loopback. Maximum isolation. | Offline processing, security-sensitive tasks |
| **overlay** | Connects containers across multiple Docker hosts (Swarm). | Multi-host, orchestrated deployments |
| **macvlan** | Assigns a MAC address to the container, making it appear as a physical device. | Legacy apps that need direct network access |

## Our Project Network Setup

In `docker-compose.yml`, we define:

```yaml
networks:
  web-network:
    driver: bridge
    name: nginx-web-network
```

This creates an isolated bridge network. The container gets its own IP (e.g., `172.18.0.2`) and can communicate with other containers on the same network via container name.

## Port Mapping

```
Host (your machine)          Container
    :8080  -----------------> :80
```

- `-p 8080:80` binds host port 8080 to container port 80.
- Traffic to `http://localhost:8080` is forwarded to Nginx inside the container.
- The container's port 80 is not directly accessible from the host without mapping.

## How Containers Communicate

1. **Container-to-Internet**: Outbound traffic goes through the bridge NAT. Containers can access the internet by default.
2. **Container-to-Host**: Use `host.docker.internal` (Windows/Mac) or host IP (Linux).
3. **Container-to-Container**: Use service names (with Docker Compose) or container IPs on the same network.

## Network Inspection

```bash
# List networks
docker network ls

# Inspect our network
docker network inspect nginx-web-network

# See container IP
docker inspect nginx-webserver | findstr IPAddress
```

## DNS Resolution

Docker Compose automatically creates DNS records using service names. Containers can reach each other by service name:

- `http://webserver:80` works from another container on the same network.
- No need to hardcode IP addresses.

## Security Notes

- By default, containers on different bridge networks cannot communicate.
- Use `internal: true` on a network to block outbound internet access.
- Expose only necessary ports to the host.
