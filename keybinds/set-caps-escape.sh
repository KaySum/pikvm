#!/bin/bash
# Run on the PiKVM as root, then reload the web UI: pressing Caps Lock sends Escape instead.
# KVMD updates may overwrite this, so rerun it after updating.
set -euo pipefail

file=/usr/share/kvmd/web/share/js/kvm/keyboard.js

rw
trap ro EXIT

# Browsers on macOS send one event per Caps Lock press, alternating down and up, so each one becomes a full tap
grep -q "// Caps Lock as Escape" "$file" || sed -i 's/^	var __keyboardHandler = function(ev, state) {$/&\
		\/\/ Caps Lock as Escape\
		if (ev.code === "CapsLock") {\
			ev.preventDefault();\
			if (tools.browser.is_mac) {\
				__keypad.emit("Escape", true);\
				setTimeout(() => __keypad.emit("Escape", false), 50);\
			} else if (!ev.repeat) {\
				__keypad.emit("Escape", state);\
			}\
			return;\
		}\
/' "$file"

if ! grep -q "// Caps Lock as Escape" "$file"; then
    echo "Unexpected contents, nothing changed in $file" >&2
    exit 1
fi
echo "Patched, reload the web UI to apply"
