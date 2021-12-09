# Copyright 2021 Collabora Ltd.
# SPDX-License-Identifier: BSD-3-Clause

# Minimal support for cross-compiling i386 binaries on x86_64
if host_machine.cpu_family() in ['x86_64', 'x86', 'i686']
    install_data(
        'gcc-m32.txt',
        install_dir : get_option('datadir') / 'meson' / 'cross',
    )
endif

# vim:set sw=4 sts=4 et:
