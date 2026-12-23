#!/bin/bash
# Run on the PiKVM as root: shows how many mouse buttons and keyboard LEDs are declared. Changes nothing.
set -uo pipefail

src=$(echo /usr/lib/python3*/site-packages/kvmd/apps/otg/hid)
gadget=/sys/kernel/config/usb_gadget

source_hex() { sed 's/#.*//' "$1" | grep -oE '0x[0-9A-Fa-f]{2}' | sed 's/0x//' | tr -d '\n'; }
live_hex() { cat "$gadget"/*/functions/hid.usb*/report_desc 2>/dev/null | od -An -v -tx1 | tr -d ' \n'; }

# report <label> <hex> <usage page> <default>
report() {
    local count
    # The count is the usage maximum: page, minimum 1, maximum N
    count=$(grep -oiE "05${3}190129[0-9a-f]{2}" <<< "$2" | tail -n 1)
    if [[ -z $count ]]; then
        echo "  $1: not found"
        return
    fi
    count=$((16#${count: -2}))
    if ((count == $4)); then
        echo "  $1: $count (default)"
    else
        echo "  $1: $count (changed, default is $4)"
    fi
}

echo "Installed files (used at the next boot):"
report "Mouse buttons" "$(source_hex "$src/mouse.py")" 09 8
report "Keyboard LEDs" "$(source_hex "$src/keyboard.py")" 08 5

live=$(live_hex)
echo "Live USB device (what the computer sees now):"
report "Mouse buttons" "$live" 09 8
report "Keyboard LEDs" "$live" 08 5
