FROM docker.io/library/alpine:3.25.1@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e

RUN apk add --no-cache curl openssh-client sshpass tini

COPY entrypoint.sh /usr/local/bin/unifi-duckdns

ENTRYPOINT ["/sbin/tini", "-g", "--", "/usr/local/bin/unifi-duckdns"]
