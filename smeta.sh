#!/usr/bin/env bash


# script by s3gVd
#
# A script to strip metadata from pictures
#
# usage
#
# smeta.sh <file/folder>


set -euo pipefail

if ! command -v exiftool >/dev/null 2>&1; then
    echo "Error: exiftool is not installed." >&2
    exit 1
fi

if [ "$#" -eq 0 ]; then
    echo "Usage: $0 <image|directory> [image|directory ...]" >&2
    exit 1
fi

targets=()
for arg in "$@"; do
    if [ -e "$arg" ]; then
        targets+=("$arg")
    else
        echo "Skipping (not found): $arg" >&2
    fi
done

if [ "${#targets[@]}" -eq 0 ]; then
    echo "Error: no valid files or directories given." >&2
    exit 1
fi

exiftool -all= \
    -overwrite_original \
    -P \
    -r \
    -ext jpg -ext jpeg -ext png -ext gif -ext tif -ext tiff -ext webp -ext heic \
    "${targets[@]}"
