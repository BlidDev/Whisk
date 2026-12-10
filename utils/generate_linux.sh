#!/usr/bin/env bash

set -e

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

git submodule update --init --remote -- vendor/dou_engine

PREMAKE="$ROOT_DIR/vendor/dou_engine/utils/premake5"

if [ ! -x "$PREMAKE" ]; then
    echo "Premake binary not found or not executable: $PREMAKE" >&2
    exit 1
fi

"$PREMAKE" "${1:-gmake}"

echo "Would you like to generate a compile_commands.json file?"
select yn in "Yes" "Generate in build directory" "No"; do
    case $yn in
        Yes ) "$PREMAKE" ecc; break;;
        "Generate in build directory" ) "$PREMAKE" ecc; mv compile_commands.json build/; break;;
        No ) exit;;
    esac
done
