# Copyright 2021 Collabora Ltd.
# SPDX-License-Identifier: BSD-3-Clause

install_data(
    'clang.txt',
    'clang-14.txt',
    'gcc.txt',
    'gcc-12.txt',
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
