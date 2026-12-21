#!/bin/bash
set -e
SRC="${1:-$HOME/x6812_dump/vendor}"
DST="$(cd "$(dirname "$0")" && pwd)/proprietary/vendor"
mkdir -p "$DST"
while IFS= read -r line; do
    [[ -z "$line" || "$line" == \#* ]] && continue
    rel="${line#vendor/}"
    if [ -f "$SRC/$rel" ]; then
        mkdir -p "$DST/$(dirname "$rel")"
        cp -a "$SRC/$rel" "$DST/$rel"
    fi
done < "$(cd "$(dirname "$0")" && pwd)/../../../device/infinix/x6812/proprietary-files.txt"
echo "Synced proprietary blobs to $DST"
