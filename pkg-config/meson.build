# Copyright 2021 Collabora Ltd.
# SPDX-License-Identifier: BSD-3-Clause

# Minimal support for cross-compiling i386 binaries on x86_64
if host_machine.cpu_family() == 'x86_64'
    install_data(
        'i686-linux-gnu-pkg-config',
        install_dir : get_option('bindir'),
        install_mode : 'rwxr-xr-x',
    )
endif

# vim:set sw=4 sts=4 et:
