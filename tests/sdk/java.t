#!/bin/bash
# Copyright © 2019 Collabora Ltd.
# SPDX-License-Identifier: BSD-3-Clause
# (See debian/copyright)

set -e
set -u
set -x

# Assert that the JRE is available

echo "1..1"

if version="$(java -version 2>&1)"; then
    echo "ok 1 - can run java -version"
else
    echo "not ok 1 - java -version exited $?"
    echo "# $version"
    exit 1
fi

# vim:set sw=4 sts=4 et ft=sh:
