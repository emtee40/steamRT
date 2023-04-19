# Copyright 2021 Collabora Ltd.
# SPDX-License-Identifier: BSD-3-Clause

# Minimal support for cross-compiling i386 binaries on x86_64
if host_machine.cpu_family() in ['x86_64', 'x86']
    install_data(
        'binutils-2.35.txt',
        'gcc-4.6-m32.txt',
        'gcc-4.8-m32.txt',
        'gcc-5-m32.txt',
        'gcc-9-m32.txt',
        'gcc-12-m32.txt',
        'gcc-m32.txt',
        install_dir : get_option('datadir') / 'meson' / 'cross',
    )
endif

# vim:set sw=4 sts=4 et:
