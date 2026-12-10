#!/bin/bash
set -euo pipefail

name=lxdm
template=${name}.spec.template
output=${name}.spec
sources_dir=${HOME}/rpmbuild/SOURCES

file=$(curl -fsL "https://sourceforge.net/projects/lxdm/best_release.json" |
	grep -o '"filename": *"[^"]*"' | head -n 1 | cut -d'"' -f4)
version=$(basename "$file" .tar.xz | cut -d- -f2)

archive=$name-$version.tar.xz
archive_output=$sources_dir/$archive
if [[ ! -f ${archive_output} ]]; then
	curl -fL -o "$archive_output" \
		"https://downloads.sourceforge.net/project/lxdm/lxdm%20$version/$archive"
fi

cp -p *.patch "$sources_dir"/ 2>/dev/null || true

{
	echo "%global lxdm_version $version"
	echo
	cat "$template"
} >"$output"
