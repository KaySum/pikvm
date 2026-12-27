#!/bin/bash
# Run on the PiKVM as root, then reboot: applies every hardware override. Keep it next to the other scripts.
# KVMD updates may overwrite these, so rerun it after updating.
set -euo pipefail

cd "$(dirname "$0")"

for script in set-mouse-buttons.sh set-keyboard-leds.sh set-mic-mono.sh; do
    echo "== $script"
    bash "$script"
done

echo
bash check-hid-descriptors.sh
