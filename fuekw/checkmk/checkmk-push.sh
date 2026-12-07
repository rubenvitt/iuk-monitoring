#!/usr/bin/env bash
# Sends this server's Checkmk agent output to iuk-server (fuekw-relay, port 6555 in the tailnet), which
# hands it to Checkmk on r-server as data of the host fuekw-server. Outbound only: nothing listens here.
set -euo pipefail
export MK_LIBDIR=/opt/checkmk-push MK_CONFDIR=/opt/checkmk-push/conf MK_VARDIR=/var/lib/checkmk-push
reply=$(bash /opt/checkmk-push/check_mk_agent | gzip -9 |
    nc -N -w 60 "${RELAY_HOST:-iuk-server}" "${RELAY_PORT:-6555}")
[ "$reply" = ok ] || { echo "Relay hat nicht bestätigt: ${reply:-keine Antwort}" >&2; exit 1; }
