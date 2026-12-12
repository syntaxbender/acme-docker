#!/bin/sh
set -eu

if [ -z "${ACME_DNS_DOMAIN:-}${ACME_DNS_NSNAME:-}${ACME_DNS_NSADMIN:-}" ]; then
    exec /usr/local/bin/acme-dns "$@"
fi

: "${ACME_DNS_DOMAIN:?ACME_DNS_DOMAIN is required}"
: "${ACME_DNS_NSNAME:?ACME_DNS_NSNAME is required}"
: "${ACME_DNS_NSADMIN:?ACME_DNS_NSADMIN is required}"

export LC_ALL=C
for name in "$ACME_DNS_DOMAIN" "$ACME_DNS_NSNAME" "$ACME_DNS_NSADMIN"; do
    if [ "${#name}" -gt 253 ] || ! printf '%s\n' "$name" |
        grep -Eq '^([a-zA-Z0-9]([a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?\.)+[a-zA-Z0-9]([a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?$'; then
        printf '%s\n' 'ACME-DNS variables must contain DNS names without a trailing dot.' >&2
        exit 1
    fi
    case "$name" in
        *[!A-Za-z0-9.-]*) exit 1 ;;
    esac
done

config=$(mktemp /tmp/acme-dns.XXXXXX)
cat > "$config" <<EOF
[general]
listen = "0.0.0.0:53"
protocol = "both4"
domain = "$ACME_DNS_DOMAIN"
nsname = "$ACME_DNS_NSNAME"
nsadmin = "$ACME_DNS_NSADMIN"
records = ["$ACME_DNS_DOMAIN. NS $ACME_DNS_NSNAME."]

[database]
engine = "sqlite"
connection = "/var/lib/acme-dns/acme-dns.db"

[api]
ip = "0.0.0.0"
port = "8080"
tls = "none"
disable_registration = false

[logconfig]
loglevel = "info"
logtype = "stdout"
logformat = "json"
EOF

exec /usr/local/bin/acme-dns -c "$config" "$@"
