#!/bin/bash
# Copyright © 2021 Collabora Ltd.
# SPDX-License-Identifier: BSD-3-Clause
# (See debian/copyright)

set -eux
set -o pipefail

exec 3>&1
exec >&2
echo "1..1" >&3

tmpdir="$(mktemp -d)"
cleanup () {
   rm -fr "$tmpdir"
}
trap cleanup 0 INT QUIT ABRT PIPE TERM

cp "$G_TEST_BUILDDIR/../libcurl/3/libcurl.so.3" "$tmpdir/libsteam-runtime-our-libcurl.so.4"
cp "$G_TEST_BUILDDIR/../libcurl/4/libcurl.so.4" "$tmpdir/libsteam-runtime-system-libcurl.so.4"
cp "$G_TEST_BUILDDIR/../libcurl/libsteam-runtime-shim-libcurl.so.4" "$tmpdir/libcurl.so.4"
cp "$G_TEST_BUILDDIR/../libcurl/libsteam-runtime-shim-libcurl.so.4" "$tmpdir/libcurl.so.3"
cp "$G_TEST_BUILDDIR/../libcurl/3/print-version" "$tmpdir/print-version-3"
cp "$G_TEST_BUILDDIR/../libcurl/4/print-version" "$tmpdir/print-version-4"

chrpath -d "$tmpdir/libsteam-runtime-system-libcurl.so.4"
chrpath -d "$tmpdir/libsteam-runtime-our-libcurl.so.4"
chrpath -d "$tmpdir/libcurl.so.4"
chrpath -d "$tmpdir/print-version-3"
chrpath -d "$tmpdir/print-version-4"

objdump -T -x "$tmpdir/libsteam-runtime-system-libcurl.so.4"
objdump -T -x "$tmpdir/libsteam-runtime-our-libcurl.so.4"
objdump -T -x "$tmpdir/libcurl.so.4"

test "$(LD_DEBUG=all LD_LIBRARY_PATH="$tmpdir" "$tmpdir/print-version-3")" = 'mock scout libcurl'
test "$(LD_DEBUG=all LD_LIBRARY_PATH="$tmpdir" "$tmpdir/print-version-4")" = 'mock system libcurl'

cp "$G_TEST_BUILDDIR/../libcurl/3/libcurl.so.3" "$tmpdir/libsteam-runtime-our-libcurl.so.4"
cp "$G_TEST_BUILDDIR/../libcurl/libcurl.so.4" "$tmpdir/libsteam-runtime-system-libcurl.so.4"
cp "$G_TEST_BUILDDIR/../libcurl/libsteam-runtime-shim-libcurl.so.4" "$tmpdir/libcurl.so.4"
cp "$G_TEST_BUILDDIR/../libcurl/libsteam-runtime-shim-libcurl.so.4" "$tmpdir/libcurl.so.3"

chrpath -d "$tmpdir/libsteam-runtime-system-libcurl.so.4"
chrpath -d "$tmpdir/libsteam-runtime-our-libcurl.so.4"
chrpath -d "$tmpdir/libcurl.so.4"
chrpath -d "$tmpdir/print-version-3"
chrpath -d "$tmpdir/print-version-4"

objdump -T -x "$tmpdir/libsteam-runtime-system-libcurl.so.4"
objdump -T -x "$tmpdir/libsteam-runtime-our-libcurl.so.4"
objdump -T -x "$tmpdir/libcurl.so.4"

test "$(LD_DEBUG=all LD_LIBRARY_PATH="$tmpdir" "$tmpdir/print-version-3")" = 'mock system libcurl (CURL_OPENSSL_3 ABI)'
test "$(LD_DEBUG=all LD_LIBRARY_PATH="$tmpdir" "$tmpdir/print-version-4")" = 'mock system libcurl (CURL_OPENSSL_4 ABI)'

echo "ok 1" >&3

# vim:set sw=4 sts=4 et ft=sh:
