#!/bin/bash
# Copyright © 2019-2023 Collabora Ltd.
# SPDX-License-Identifier: BSD-3-Clause
# (See debian/copyright)

set -e
set -u
set -x

# Test that we can use the mold linker.

if [ "$(dpkg --print-architecture)" = i386 ]; then
    # We don't compile mold for i386: some tests fail, and linking non-trivial
    # libraries runs out of address space, so it doesn't seem worth trying
    # hard to fix it.
    echo "1..0 # SKIP mold not supported on i386"
    exit 0
fi

echo "1..2"

tmpdir="$(mktemp -d)"
cleanup () {
    rm -fr "$tmpdir"
}
trap cleanup 0 INT QUIT ABRT PIPE TERM

cp -a examples/make-glib/* "$tmpdir"

make -C "$tmpdir" V=1 CFLAGS=-B/usr/libexec/mold
strings "$tmpdir/hello" | grep mold >&2
"$tmpdir/hello"
make -C "$tmpdir" V=1 clean

echo "ok 1"

make -C "$tmpdir" V=1 CC=gcc-12 CFLAGS=-fuse-ld=mold
strings "$tmpdir/hello" | grep mold >&2
"$tmpdir/hello"
make -C "$tmpdir" V=1 clean

echo "ok 2"

# vim:set sw=4 sts=4 et ft=sh:
