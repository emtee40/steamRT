# Copyright 2021 Collabora Ltd.
# SPDX-License-Identifier: BSD-3-Clause

install_data(
    'binutils-2.35.txt',
    'clang.txt',
    'clang-9.txt',
    'clang-11.txt',
    'clang-13.txt',
    'gcc.txt',
    'gcc-9.txt',
    'gcc-10.txt',
    'mold.txt',
    install_dir : get_option('datadir') / 'meson' / 'native',
)

if host_machine.cpu_family() != 'x86'
    install_data(
        'gcc-14.txt',
        install_dir : get_option('datadir') / 'meson' / 'native',
    )
endif

# vim:set sw=4 sts=4 et:
