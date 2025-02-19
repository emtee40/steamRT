# Copyright 2021 Collabora Ltd.
# SPDX-License-Identifier: BSD-3-Clause

# Minimal support for cross-compiling i386 binaries on x86_64
if host_machine.cpu_family() in ['x86_64', 'x86']
    install_data(
        'binutils-2.35.txt',
        'gcc-m32.txt',
        'gcc-9-m32.txt',
        'gcc-10-m32.txt',
        'i686-linux-gnu-clang.txt',
        'i686-linux-gnu-clang-9.txt',
        'i686-linux-gnu-clang-11.txt',
        'i686-linux-gnu-clang-13.txt',
        'i686-linux-gnu-gcc.txt',
        'i686-linux-gnu-gcc-9.txt',
        'i686-linux-gnu-gcc-10.txt',
        'mold.txt',
        install_dir : get_option('datadir') / 'meson' / 'cross',
    )
endif

if host_machine.cpu_family() == 'x86_64'
    install_data(
        'gcc-14-m32.txt',
        'i686-linux-gnu-gcc-14.txt',
        install_dir : get_option('datadir') / 'meson' / 'cross',
    )
endif

# vim:set sw=4 sts=4 et:
