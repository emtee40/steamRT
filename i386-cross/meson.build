# Copyright 2024 Collabora Ltd.
# SPDX-License-Identifier: BSD-3-Clause

if host_machine.cpu_family() == 'x86_64'
    install_data(
        'i686-linux-gnu-g++',
        install_dir : get_option('bindir'),
        install_mode : 'rwxr-xr-x',
    )

    configure_file(
        configuration: data_config,
        input: 'i686-linux-gnu-g++-GCC_MAJOR.in',
        output: 'i686-linux-gnu-g++-@0@'.format(gcc_major),
        install_dir : get_option('bindir'),
        install_mode : 'rwxr-xr-x',
    )
endif

# vim:set sw=4 sts=4 et:
