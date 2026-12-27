#!/bin/bash
# Run on the PiKVM as root, then reboot: installs override.yaml with a USB serial number unique to this PiKVM.
set -euo pipefail

cd "$(dirname "$0")"

target=/etc/kvmd/override.yaml
new=/tmp/override.yaml

digits=$(bash identity/serial-digits.sh usb 8)
sed "s/serial: \"00000000\"/serial: \"$digits\"/" override.yaml > "$new"
if ! grep -q "serial: \"$digits\"" "$new"; then
    echo "No serial number placeholder in override.yaml, nothing changed" >&2
    exit 1
fi

rw
trap ro EXIT

cmp -s "$new" "$target" || cp --backup=numbered "$new" "$target"
if ! kvmd -m > /dev/null; then
    echo "Invalid config, fix $target before rebooting" >&2
    exit 1
fi
echo "Installed with USB serial $digits, reboot to apply"
