# Copyright 2021-2025 Collabora Ltd.
# SPDX-License-Identifier: BSD-3-Clause

install_data(
    'clang.cmake',
    'gcc.cmake',
    'i686-linux-gnu-clang.cmake',
    'i686-linux-gnu-gcc.cmake',
    install_dir : get_option('datadir') / 'steamrt' / 'cmake',
)

foreach compiler : [
    { 'prefix': 'gcc', 'versions': [gcc_major], },
    { 'prefix': 'clang', 'versions': [clang_major], },
]
    prefix = compiler['prefix']
    suffix = compiler.get('suffix', '')
    foreach version : compiler['versions']
        configure_file(
            configuration: { 'VERSION': version },
            input: '@0@-@1@@2@.in'.format(prefix, 'VERSION', suffix),
            output: '@0@-@1@@2@.cmake'.format(prefix, version, suffix),
            install_dir : get_option('datadir') / 'steamrt' / 'cmake',
        )
    endforeach
endforeach

# vim:set sw=4 sts=4 et:
