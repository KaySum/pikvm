#!/bin/bash
# Run on the PiKVM as root, then reboot: applies everything in this repo. Keep it next to the other files.
# KVMD updates may overwrite the patches, so rerun it after updating.
set -euo pipefail

cd "$(dirname "$0")"

bash identity/set-all.sh
echo
bash keybinds/set-all.sh

# The scripts above leave the filesystem read-only
rw
trap ro EXIT

echo
echo "== HDMI monitor identity"
kvmd-edidconf --import=identity/benq-gw2480.hex --apply

echo
echo "== override.yaml"
cmp -s override.yaml /etc/kvmd/override.yaml || cp --backup=numbered override.yaml /etc/kvmd/
if ! kvmd -m > /dev/null; then
    echo "Invalid config, fix /etc/kvmd/override.yaml before rebooting" >&2
    exit 1
fi

echo
echo "All done, reboot to apply"
