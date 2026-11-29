#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
if [ ! -x build-picocalc/d2port ]; then
    echo "Build the engine first (see docs/picocalc.md)." >&2
    exit 1
fi
if [ ! -d data/global ]; then
    echo "Copy the imported data folder into $(pwd) (see docs/picocalc.md)." >&2
    exit 1
fi
export D2_PICOCALC=1
export D2_RGB565="${D2_RGB565:-1}"
export D2_SAVE_DIR="${D2_SAVE_DIR:-${XDG_DATA_HOME:-$HOME/.local/share}/d2port/save}"
mkdir -p "$D2_SAVE_DIR"
exec ./build-picocalc/d2port --fullscreen "$@"
