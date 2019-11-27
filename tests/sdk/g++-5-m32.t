#!/bin/bash
# Copyright © 2019 Collabora Ltd.
# SPDX-License-Identifier: BSD-3-Clause
# (See debian/copyright)

set -e
set -u
set -x

# Test that we can compile a simple C++ project using make and g++-5.

echo "1..1"

tmpdir="$(mktemp -d)"
cleanup () {
    rm -fr "$tmpdir"
}
trap cleanup 0 INT QUIT ABRT PIPE TERM

cp -a examples/cxx/* "$tmpdir"

make -C "$tmpdir" V=1 CC="gcc-5 -m32" CXX="g++-5 -m32"
"$tmpdir/hello"
make -C "$tmpdir" V=1 CC="gcc-5 -m32" CXX="g++-5 -m32" clean

echo "ok 1"

# vim:set sw=4 sts=4 et ft=sh:
