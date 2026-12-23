#!/bin/bash
# Run on the PiKVM as root: shows the declared mouse buttons, keyboard LEDs and mic channels. Changes nothing.
set -uo pipefail

src=$(echo /usr/lib/python3*/site-packages/kvmd/apps/otg)
gadget=/sys/kernel/config/usb_gadget

source_hex() { sed 's/#.*//' "$1" | grep -oE '0x[0-9A-Fa-f]{2}' | sed 's/0x//' | tr -d '\n'; }
live_hex() { cat "$gadget"/*/functions/hid.usb*/report_desc 2>/dev/null | od -An -v -tx1 | tr -d ' \n'; }

# usage_count <hex> <usage page>: the count is the usage maximum (page, minimum 1, maximum N)
usage_count() {
    local match
    match=$(grep -oiE "05${2}190129[0-9a-f]{2}" <<< "$1" | tail -n 1)
    [[ -z $match ]] || echo $((16#${match: -2}))
}

# channels <mask>: each set bit is one channel
channels() {
    [[ -z $1 ]] || echo $((($1 & 1) + ($1 >> 1 & 1)))
}

# report <label> <count> <default>
report() {
    if [[ -z $2 ]]; then
        echo "  $1: not found"
    elif (($2 == $3)); then
        echo "  $1: $2 (default)"
    else
        echo "  $1: $2 (changed, default is $3)"
    fi
}

mask=$(sed -nE 's/.*"p_chmask"\), 0b([01]+)\).*/\1/p' "$src/__init__.py")
echo "Installed files (used at the next boot):"
report "Mouse buttons" "$(usage_count "$(source_hex "$src/hid/mouse.py")" 09)" 8
report "Keyboard LEDs" "$(usage_count "$(source_hex "$src/hid/keyboard.py")" 08)" 5
report "Mic channels" "$(channels "${mask:+$((2#${mask:-0}))}")" 2

live=$(live_hex)
echo "Live USB device (what the computer sees now):"
report "Mouse buttons" "$(usage_count "$live" 09)" 8
report "Keyboard LEDs" "$(usage_count "$live" 08)" 5
report "Mic channels" "$(channels "$(cat "$gadget"/*/functions/uac2.usb0/p_chmask 2>/dev/null)")" 2
