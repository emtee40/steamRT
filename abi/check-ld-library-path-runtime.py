#!/usr/bin/env python3
# Copyright 2019 Collabora Ltd.
# SPDX-License-Identifier: BSD-3-Clause
# (See debian/copyright)

import fnmatch
import logging
import os
import subprocess
import sys

try:
    from typing import (
        List,
        Set,
    )
except ImportError:
    pass

from steamrt_abi import AbiData


logger = logging.getLogger('check-ld-library-path-runtime')


DEBIAN_ARCHS = {
    'amd64': 'x86_64-linux-gnu',
    'i386': 'i386-linux-gnu',
}


def main() -> None:
    abi = AbiData()
    failed = False

    runtime = sys.argv[1]

    multiarchs = sys.argv[2:] or [
        'i386-linux-gnu',
        'x86_64-linux-gnu',
    ]

    expected_sonames = set()    # type: Set[str]

    for arch, multiarch in DEBIAN_ARCHS.items():
        if multiarch not in multiarchs:
            continue

        for lib in abi.shared_libraries:
            expected_sonames.add(lib.soname)

            for libdir in (
                os.path.join(runtime, arch, 'lib', multiarch),
                os.path.join(runtime, arch, 'usr', 'lib', multiarch),
            ):
                if os.path.exists(os.path.join(libdir, lib.soname)):
                    break
            else:
                if not lib.from_host_system:
                    logger.error('%s/%s not found', multiarch, lib.soname)
                    failed = True

            for alias in lib.aliases:
                for libdir in (
                    os.path.join(runtime, arch, 'lib', multiarch),
                    os.path.join(runtime, arch, 'usr', 'lib', multiarch),
                ):
                    if os.path.exists(os.path.join(libdir, alias)):
                        break
                else:
                    logger.error(
                        '%s/%s not found (should be symlink to %s)',
                        multiarch, alias, lib.soname,
                    )
                    failed = True

    libdirs = []    # type: List[str]

    for arch, multiarch in DEBIAN_ARCHS.items():
        if multiarch in multiarchs:
            for prefix in (
                os.path.join(runtime, arch, 'lib'),
                os.path.join(runtime, arch, 'usr', 'lib'),
            ):
                libdirs.append(os.path.join(prefix, multiarch))

    sonames = set()     # type: Set[str]

    with subprocess.Popen([
        '/sbin/ldconfig', '-X', '-n', '-v',
    ] + libdirs, stdout=subprocess.PIPE, universal_newlines=True) as ldconfig:
        for line in ldconfig.stdout:
            line = line.strip()

            if ' -> ' in line:
                soname, real_name = line.split(' -> ', 1)
                sonames.add(soname)

    for soname in sorted(sonames):
        if soname in expected_sonames:
            continue

        logger.info('%s', soname)

        for private_library_data in abi.data['private_libraries']:
            assert isinstance(private_library_data, dict)
            assert len(private_library_data) == 1
            pattern = next(iter(private_library_data))
            if fnmatch.fnmatchcase(soname, pattern):
                logger.info('%s matches %s', soname, pattern)
                break
        else:
            logger.error('Unexpected SONAME %s found', soname)
            failed = True

    if failed:
        sys.exit(1)


if __name__ == '__main__':
    logging.basicConfig()
    main()
