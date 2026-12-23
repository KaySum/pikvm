#!/bin/bash
# Run on the PiKVM as root, then reboot: declares only the 3 keyboard LEDs PiKVM uses instead of 5.
# KVMD updates may overwrite this, so rerun it after updating.
set -euo pipefail

file=$(echo /usr/lib/python3*/site-packages/kvmd/apps/otg/hid/keyboard.py)

rw
trap ro EXIT

# The 5 padding bits keep the report length unchanged
sed -i '/# LEDs output/,/# 6 keys/ {
    s/0x95, 0x05,  # REPORT_COUNT (5)/0x95, 0x03,  # REPORT_COUNT (3)/
    s/0x29, 0x05,  # USAGE_MAXIMUM (Kana)/0x29, 0x03,  # USAGE_MAXIMUM (Scroll Lock)/
    s/Reserved 3 bits/Reserved 5 bits/
    s/0x75, 0x03,  # REPORT_SIZE (3)/0x75, 0x05,  # REPORT_SIZE (5)/
}' "$file"

if [[ $(grep -cE "REPORT_COUNT \(3\)|USAGE_MAXIMUM \(Scroll Lock\)|REPORT_SIZE \(5\)" "$file") != 3 ]]; then
    echo "Unexpected contents, check $file before rebooting" >&2
    exit 1
fi
echo "Patched, reboot to apply"
