#!/bin/sh

version=$(awk '
    /^BUNDLED WITH[[:space:]]*$/ {
        if (getline > 0 && NF == 1) {
            sub(/[[:space:]]+$/, "")
            print $1
        }
        exit
    }
' Gemfile.lock) || exit 1

if [ -z "$version" ]; then
    printf '%s\n' 'Gemfile.lock에 BUNDLED WITH 버전이 없습니다.' >&2
    exit 1
fi

printf '%s\n' "$version"
