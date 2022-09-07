#!/bin/bash
# Copyright © 2019-2022 Collabora Ltd.
# SPDX-License-Identifier: BSD-3-Clause
# (See debian/copyright)

set -e
set -u
set -x

# Test that we can compile a simple C++ project using make and g++-9
# with the -m32 option.

case "$(dpkg --print-architecture)" in
    (amd64)
        # Check that our binutils backport works
        binutils_suffix="-2.30"
        ;;
    (i386)
        # Our binutils backport isn't available on i386 yet
        binutils_suffix=""
        ;;
    (*)
        echo "1..0 # SKIP - not x86"
        exit 0
        ;;
esac

tmpdir="$(mktemp -d)"
cleanup () {
    rm -fr "$tmpdir"
}
trap cleanup 0 INT QUIT ABRT PIPE TERM

CC="gcc-9 -m32"
CXX="g++-9 -m32"

i=0

for dir in cxx cxx2; do
    cp -a examples/"$dir"/* "$tmpdir"

    make -C "$tmpdir" V=1 CC="$CC" CXX="$CXX"
    "strip$binutils_suffix" "$tmpdir/hello"
    "objdump$binutils_suffix" -T -x "$tmpdir/hello" >&2
    grep -F /lib/ld-linux.so.2 "$tmpdir/hello" >&2
    "$tmpdir/hello"
    make -C "$tmpdir" V=1 CC="$CC" CXX="$CXX" clean

    i=$(( i + 1 ))
    echo "ok $i"
done

echo "1..$i"

# vim:set sw=4 sts=4 et ft=sh:
