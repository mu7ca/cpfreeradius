# CPFREERADIUS

Custom FreeRADIUS Docker image and deployment configuration.

Source repository:  
https://github.com/mu7ca/cpfreeradius

This project builds a custom FreeRADIUS container with configuration extracted from a Cradlepoint deployment.
Works on both AMD64 and ARM64 architectures.
Note that NCOS does not support the "docker" command, but do support the wrapper "container"
---

## Build the Image

```bash
docker build -t cpfreeradius .
```

---

## Docker Compose Deployment

### docker-compose.yml

```yaml
version: "2.4"

services:
  freeradius:
    image: ghcr.io/mu7ca/cpfreeradius:latest
    container_name: freeradius
    restart: unless-stopped
    ports:
      - "1812:1812/udp"
      - "1813:1813/udp"
    volumes:
      - raddb:/etc/raddb
    environment:
      - TZ=UTC

volumes:
  raddb:
    driver: local
```

---

## Start the Service

```bash
docker compose up -d
```

---

## Logs

```bash
docker logs freeradius
```

---

## Shell Access

```bash
docker exec -it freeradius sh
```

---

## Notes

- UDP 1812 → Authentication  
- UDP 1813 → Accounting  
- Configuration is stored in a Docker-managed volume (`raddb`)  
- Do **not** commit production secrets or certificates  

### Cradlepoint CLI Access

To access the Docker filesystem inside the NCOS CLI:

```bash
container exec cpfreeradius
```
