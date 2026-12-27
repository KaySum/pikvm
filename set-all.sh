#!/bin/bash
# Run on the PiKVM as root, then reboot: applies everything in this repo. Keep it next to the other files.
# KVMD updates may overwrite the patches, so rerun it after updating.
set -euo pipefail

cd "$(dirname "$0")"

for script in identity/set-all.sh keybinds/set-all.sh identity/set-monitor.sh set-settings.sh; do
    echo "=== $script"
    bash "$script"
    echo
done
echo "All done, reboot to apply"
