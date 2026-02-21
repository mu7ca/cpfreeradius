FROM ghcr.io/goofball222/freeradius:latest

# Install required packages
RUN apk update && \
    apk add --no-cache \
        openssl \
        freeradius-eap

# Copy your modified config
COPY raddb.tar.gz /tmp/raddb.tar.gz
RUN tar xzf /tmp/raddb.tar.gz -C /etc && rm /tmp/raddb.tar.gz

ENV TZ=UTC

EXPOSE 1812/udp 1813/udp