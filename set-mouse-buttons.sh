#!/bin/bash
# Run on the PiKVM as root, then reboot: declares only the 5 mouse buttons PiKVM uses instead of 8.
# KVMD updates may overwrite this, so rerun it after updating.
set -euo pipefail

file=$(echo /usr/lib/python3*/site-packages/kvmd/apps/otg/hid/mouse.py)

rw
trap ro EXIT

# The 3 padding bits keep the report length unchanged
sed -i '/# 8 Buttons/,/# INPUT/ {
    s/8 Buttons/5 Buttons/
    s/0x29, 0x08,  # USAGE_MAXIMUM (Button 8)/0x29, 0x05,  # USAGE_MAXIMUM (Button 5)/
    s/0x95, 0x08,  # REPORT_COUNT (8)/0x95, 0x05,  # REPORT_COUNT (5)/
    s/0x81, 0x02,  # INPUT (Data,Var,Abs)/&\
            0x95, 0x03,  # REPORT_COUNT (3)\
            0x81, 0x03,  # INPUT (Const,Var,Abs)/
}' "$file"

if [[ $(grep -c "USAGE_MAXIMUM (Button 5)" "$file") != 2 ]]; then
    echo "Unexpected contents, check $file before rebooting" >&2
    exit 1
fi
echo "Patched, reboot to apply"
