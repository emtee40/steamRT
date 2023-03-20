#!/bin/bash
# Copyright © 2019-2023 Collabora Ltd.
# SPDX-License-Identifier: BSD-3-Clause
# (See debian/copyright)

set -e
set -u
set -x

# Test that we can compile a simple project using meson and ninja.

tmpdir="$(mktemp -d)"
cleanup () {
    rm -fr "$tmpdir"
}
trap cleanup 0 INT QUIT ABRT PIPE TERM

# Meson wants a real locale
export LC_ALL=C.UTF-8

n=0

meson setup "$tmpdir/b" "$(pwd)/examples/meson-glib"
ninja -v -C "$tmpdir/b"
"$tmpdir/b/hello"
ninja -v -C "$tmpdir/b" clean
n=$((n + 1))
echo "ok $n"
rm -fr "$tmpdir/b"

for compiler in \
    '' \
    binutils-2.35 \
    clang \
    clang-7 \
    gcc \
    gcc-5 \
    gcc-8 \
    gcc-9 \
    gcc-12 \
; do
    case "$compiler" in
        ('' | clang | clang-7 | gcc | gcc-8)
            # default version, guaranteed to be present in SDK
            ;;

        (gcc-5 | gcc-9 | gcc-12)
            # explicitly included in SDK
            ;;

        (binutils-2.35)
            # explicitly included in SDK
            ;;

        (*)
            if ! command -v "$compiler" >/dev/null; then
                n=$((n + 1))
                echo "ok $n # SKIP $compiler not in PATH"
                continue
            fi
            ;;
    esac

    meson setup \
        ${compiler:+--native-file "${compiler}.txt"} \
        "$tmpdir/b" \
        "$(pwd)/examples/meson-glib"
    ninja -v -C "$tmpdir/b"
    "$tmpdir/b/hello"
    ninja -v -C "$tmpdir/b" clean
    n=$((n + 1))
    echo "ok $n - ${compiler:-default}"
    rm -fr "$tmpdir/b"
done

echo "1..$n"

# vim:set sw=4 sts=4 et ft=sh:
