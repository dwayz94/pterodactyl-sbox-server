#!/bin/bash
set -euo pipefail

if [[ "${STEAM_USER:-}" == "" ]]; then
    echo -e "steam user is not set.\n"
    echo -e "Using anonymous user.\n"
    STEAM_USER="anonymous"
    STEAM_PASS=""
    STEAM_AUTH=""
fi

mkdir -p /mnt/server /mnt/server/steamcmd /mnt/server/steamapps

cd /tmp
curl -sSL -o steamcmd.tar.gz https://steamcdn-a.akamaihd.net/client/installer/steamcmd_linux.tar.gz
tar -xzf steamcmd.tar.gz -C /mnt/server/steamcmd

cd /mnt/server/steamcmd
export HOME=/mnt/server

BRANCH_FLAGS=()
if [[ -n "${SBOX_BRANCH:-}" ]]; then
    BRANCH_FLAGS=(-beta "${SBOX_BRANCH}")
fi

./steamcmd.sh \
    +force_install_dir /mnt/server \
    +login "${STEAM_USER}" "${STEAM_PASS:-}" "${STEAM_AUTH:-}" \
    +app_update 1892930 "${BRANCH_FLAGS[@]}" validate \
    +quit

mkdir -p /mnt/server/.steam/sdk32 /mnt/server/.steam/sdk64
cp -f linux32/steamclient.so /mnt/server/.steam/sdk32/steamclient.so
cp -f linux64/steamclient.so /mnt/server/.steam/sdk64/steamclient.so

chmod +x /mnt/server/sbox-server || true

echo "s&box dedicated server installation completed."
