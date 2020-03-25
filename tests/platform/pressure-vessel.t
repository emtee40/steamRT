#!/bin/bash
# Copyright © 2020 Collabora Ltd.
# SPDX-License-Identifier: BSD-3-Clause
# (See debian/copyright)

set -eux

# Assert that compatibility mount points etc. are available for
# pressure-vessel.

echo "1..1"

test -d /usr/lib/locale
test -d /usr/share/i18n
test -d /usr/lib32
test -d /usr/lib32/locale
test -d /usr/lib64/locale
test -d /usr/share/libdrm

if [ -e /lib64/ld-linux-x86-64.so.2 ]; then
    test -d /usr/lib/x86_64-linux-gnu/gconv
    test -e /usr/lib/ld-linux-x86-64.so.2
    test -e /usr/x86_64-pc-linux-gnu/lib/ld-linux-x86-64.so.2
fi

if [ -e /lib/ld-linux.so.2 ]; then
    test -d /usr/lib/i386-linux-gnu/gconv
    test -e /usr/i686-pc-linux-gnu/lib/ld-linux.so.2
fi

test -d /usr/lib32/gconv
test -d /usr/lib/gconv
test -d /usr/lib64/gconv

echo "ok 1"

# vim:set sw=4 sts=4 et ft=sh:
