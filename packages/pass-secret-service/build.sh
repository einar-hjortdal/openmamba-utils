#!/bin/bash
set -euo pipefail

name=pass-secret-service
repo_url=https://github.com/grimsteel/${name}
template=${name}.spec.template
output=${name}.spec
sources_dir=${HOME}/rpmbuild/SOURCES

url=$(curl -sIL -o /dev/null -w '%{url_effective}' "$repo_url/releases/latest")
version=${url##*/v}

archive=$name-$version.tar.gz
archive_output=$sources_dir/$archive
if [[ ! -f ${archive_output} ]]; then
	curl -fL -o "$archive_output" "$repo_url/archive/v$version/$archive"
fi

cp -p *.patch "$sources_dir"/ 2>/dev/null || true

slug=$(echo "$name" | tr '-' '_')
{
	echo "%global ${slug}_version $version"
	echo
	cat "$template"
} >"$output"
