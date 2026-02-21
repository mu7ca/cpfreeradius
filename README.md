# CPFREERADIUS

Custom FreeRADIUS Docker image and deployment configuration.

Source repository:
https://github.com/mu7ca/cpfreeradius

This project builds a custom FreeRADIUS container with configuration
extracted from a Cradlepoint deployment.

There are prebuilt certificates inside the container, which can be accessed in /etc/raddb/certs/
----------------------------------

## Build the Image

docker build -t cpfreeradius .

----------------------------------

## Docker Compose Deployment

YAML
----------------------------------

version: "1.0"

services:
  freeradius:
    image: cpfreeradius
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

----------------------------------

Start the service:

----------------------------------
docker compose up -d
----------------------------------

## Logs

----------------------------------
docker logs freeradius
----------------------------------


## Shell Access

----------------------------------
docker exec -it freeradius sh
----------------------------------


## Notes

- UDP 1812 → Authentication
- UDP 1813 → Accounting
- Configuration is stored in a Docker managed volume (`raddb`)
- Do not commit production secrets or certificates
- To access docker filesystem inside the Cradlepoint CLI, use the command: container exec cpfreeradius
