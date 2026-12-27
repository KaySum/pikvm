#!/bin/bash
# Usage: serial-digits.sh <label> <count>
# Prints digits unique to this PiKVM. Hashed from the Pi's own serial, so they stay the same on every run.
set -euo pipefail

hash=$( (echo "$1"; cat /proc/device-tree/serial-number) | sha256sum)
printf "%0$2d\n" $((16#${hash:0:15} % 10 ** $2))
