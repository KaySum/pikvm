#!/bin/bash
# Run on the PiKVM as root, then reload the web UI: pressing Left Alt (Option) sends Left Cmd instead.
# KVMD updates may overwrite this, so rerun it after updating.
set -euo pipefail

file=/usr/share/kvmd/web/share/js/kvm/keyboard.js

rw
trap ro EXIT

# Goes after the web UI's own Cmd fix, which would release every held key along with it
grep -q "// Left Alt as Cmd" "$file" || sed -i 's/^		\/\/ https:\/\/github.com\/pikvm\/pikvm\/issues\/375$/		\/\/ Left Alt as Cmd\
		if (code === "AltLeft") {\
			code = "MetaLeft";\
		}\
\
&/' "$file"

if ! grep -q "// Left Alt as Cmd" "$file"; then
    echo "Unexpected contents, nothing changed in $file" >&2
    exit 1
fi
echo "Patched, reload the web UI to apply"
