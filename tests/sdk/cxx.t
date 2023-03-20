#!/bin/bash
# Copyright © 2019-2023 Collabora Ltd.
# SPDX-License-Identifier: BSD-3-Clause
# (See debian/copyright)

set -e
set -u
set -x

# Test that we can compile a simple C++ project using make.

echo "1..2"

tmpdir="$(mktemp -d)"
cleanup () {
    rm -fr "$tmpdir"
}
trap cleanup 0 INT QUIT ABRT PIPE TERM

cp -a examples/cxx/* "$tmpdir"

make -C "$tmpdir" V=1
objdump -T -x "$tmpdir/hello" | grep NEEDED >&2
"$tmpdir/hello"
make -C "$tmpdir" V=1 clean

echo "ok 1"

make -C "$tmpdir" V=1 CXX=g++-12
objdump -T -x "$tmpdir/hello" | grep NEEDED >&2
"$tmpdir/hello"
make -C "$tmpdir" V=1 clean

echo "ok 2"

# vim:set sw=4 sts=4 et ft=sh:
