#!/bin/bash
set -euo pipefail

name=Vimix-gtk-themes
repo_url=https://github.com/vinceliuice/${name}
template=${name}.spec.template
output=${name}.spec
sources_dir=/usr/src/RPM/SOURCES

url=$(curl -sIL -o /dev/null -w '%{url_effective}' "$repo_url/releases/latest")
version=$(basename "$url")
archive=$name-$version.tar.gz
archive_output=$sources_dir/$archive
if [[ ! -f ${archive_output} ]]; then
	curl -fL -o "$archive_output" "$repo_url/archive/$version/$archive"
fi

cp -p *.patch "$sources_dir"/ 2>/dev/null || true

slug=$(echo "$name" | tr '-' '_')
dotted=$(echo "$version" | tr '-' '.')
{
	echo "%global ${slug}_tag $version"
	echo "%global ${slug}_version $dotted"
	echo
	cat "$template"
} >"$output"
