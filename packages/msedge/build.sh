#!/bin/bash
set -euo pipefail

if [[ ! -f "./main" ]]; then
	v . -o main
fi

./main

sources_dir=${HOME}/rpmbuild/SOURCES
cp -p microsoft-edge-stable.sh "$sources_dir"/ 2>/dev/null || true
