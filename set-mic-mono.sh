#!/bin/bash
# Run on the PiKVM as root, then reboot: makes the USB microphone mono instead of stereo.
# KVMD updates may overwrite this, so rerun it after updating.
set -euo pipefail

file=$(echo /usr/lib/python3*/site-packages/kvmd/apps/otg/__init__.py)

rw
trap ro EXIT

# ALSA downmixes PiKVM's stereo audio by itself, so nothing else has to change
sed -i 's/"p_chmask"), 0b11)/"p_chmask"), 0b1)/' "$file"

if [[ $(grep -c '"p_chmask"), 0b1)' "$file") != 1 ]]; then
    echo "Unexpected contents, check $file before rebooting" >&2
    exit 1
fi
echo "Patched, reboot to apply"
