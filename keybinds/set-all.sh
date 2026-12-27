#!/bin/bash
# Run on the PiKVM as root, then reload the web UI: applies every keybind. Keep it next to the other scripts.
# KVMD updates may overwrite these, so rerun it after updating.
set -euo pipefail

cd "$(dirname "$0")"

for script in set-caps-escape.sh set-right-ctrl-cmd.sh; do
    echo "== $script"
    bash "$script"
done
