#!/bin/bash
# Copyright © 2020 Collabora Ltd.
# SPDX-License-Identifier: BSD-3-Clause
# (See debian/copyright)

set -u
set -x

echo "1..1"

# shellcheck disable=SC1091
. /etc/os-release

ld_so_paths_32=( "/usr/i686-pc-linux-gnu/lib/ld-linux.so.2"
                 "/usr/lib32/ld-linux.so.2" )

ld_so_paths_64=( "/usr/lib/ld-linux-x86-64.so.2"
                 "/usr/x86_64-pc-linux-gnu/lib/ld-linux-x86-64.so.2" )

if [ -e "/lib/ld-linux.so.2" ]; then
    for ld_so in "${ld_so_paths_32[@]}"
    do
        test -f "$ld_so"
        realpath "$ld_so"
        output=$($ld_so 2>&1)
        if [[ $output != *"ld.so [OPTION]"* ]]; then
            exit 1
        fi
    done
fi

if [ -e "/lib64/ld-linux-x86-64.so.2" ]; then
    for ld_so in "${ld_so_paths_64[@]}"
    do
        test -f "$ld_so"
        realpath "$ld_so"
        output=$($ld_so 2>&1)
        if [[ $output != *"ld.so [OPTION]"* ]]; then
            exit 1
        fi
    done
fi

# vim:set sw=4 sts=4 et ft=sh:
