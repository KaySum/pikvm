#!/bin/bash
# Run on the PiKVM as root: identifies as a BenQ GW2480 with a serial number unique to this PiKVM.
set -euo pipefail

cd "$(dirname "$0")"

digits=$(bash serial-digits.sh monitor 4)

rw
trap ro EXIT

# Real ones have the month and year of manufacture in the first 3 characters, C5P matches the date in the EDID
kvmd-edidconf --import=benq-gw2480.hex --set-monitor-serial="C5P0${digits}01Q" --apply
