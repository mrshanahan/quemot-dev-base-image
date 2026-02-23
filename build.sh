#!/usr/bin/env bash

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
VERSION_TAG=$(cat "${SCRIPT_DIR}/version.txt")
if [[ -e $VERSION_TAG ]]; then
    echo "error: no version found" >&2
    exit 1
fi

docker build -t quemot-dev/base:latest -t "quemot-dev/base:${VERSION_TAG}" "$SCRIPT_DIR"