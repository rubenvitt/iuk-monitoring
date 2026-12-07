#!/usr/bin/env bash
# Install/update the Checkmk push on the vehicle server (run as root). Fetches the agent script
# for the pinned version and checks its hash; the site on r-server runs 2.5.0p23.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
agent_url=https://raw.githubusercontent.com/Checkmk/checkmk/v2.5.0p22/agents/check_mk_agent.linux
agent_sha256=11f2775a5d72be686d0fbad3e87d4d229189ea4f7bab2aa27ff95321a3196dfe
tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
curl -fsSL -o "$tmp" "$agent_url"
echo "$agent_sha256  $tmp" | sha256sum -c --quiet
install -d -m 755 /opt/checkmk-push /opt/checkmk-push/conf /opt/checkmk-push/local /opt/checkmk-push/plugins
install -m 755 "$tmp" /opt/checkmk-push/check_mk_agent
install -m 755 "$here/checkmk/checkmk-push.sh" /opt/checkmk-push/checkmk-push.sh
install -m 644 "$here/checkmk/conf/exclude_sections.cfg" /opt/checkmk-push/conf/
install -m 755 "$here"/checkmk/local/* /opt/checkmk-push/local/
install -m 644 "$here/checkmk/systemd/checkmk-push.service" "$here/checkmk/systemd/checkmk-push.timer" /etc/systemd/system/
systemctl daemon-reload
systemctl enable --now checkmk-push.timer
systemctl start checkmk-push.service
