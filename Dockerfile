FROM docker.io/joohoi/acme-dns:v2.0.2@sha256:8d327df58b1c9f6361c76734f9761a108fa4f12cf7ca94440a0404a28f75de62

LABEL org.opencontainers.image.title="acme-dns" \
      org.opencontainers.image.source="https://github.com/syntaxbender/acme-docker" \
      org.opencontainers.image.version="v2.0.2" \
      org.opencontainers.image.licenses="MIT"

COPY LICENSE.acme-dns /usr/share/licenses/acme-dns/LICENSE
COPY --chmod=0755 entrypoint.sh /usr/local/bin/acme-dns-entrypoint

ENTRYPOINT ["/usr/local/bin/acme-dns-entrypoint"]
EXPOSE 8080/tcp
