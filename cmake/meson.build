# Copyright 2021-2025 Collabora Ltd.
# SPDX-License-Identifier: BSD-3-Clause

install_data(
    'clang.cmake',
    'gcc.cmake',
    'i686-linux-gnu-clang.cmake',
    'i686-linux-gnu-gcc.cmake',
    install_dir : get_option('datadir') / 'steamrt' / 'cmake',
)

gcc_versions = [gcc_major]
clang_versions = [clang_major]

if host_machine.cpu_family() != 'x86'
    gcc_versions += '14'
endif

foreach compiler : [
    { 'prefix': 'gcc', 'versions': gcc_versions, },
    { 'prefix': 'clang', 'versions': clang_versions, },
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

# Minimal support for cross-compiling i386 binaries on x86_64
if host_machine.cpu_family() in ['x86_64', 'x86']
    install_data(
        'gcc-m32.cmake',
        install_dir : get_option('datadir') / 'steamrt' / 'cmake',
    )

    foreach compiler : [
        { 'prefix': 'gcc', 'suffix': '-m32', 'versions': gcc_versions, },
        { 'prefix': 'i686-linux-gnu-gcc', 'versions': gcc_versions, },
        { 'prefix': 'i686-linux-gnu-clang', 'versions': clang_versions, },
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
endif

# vim:set sw=4 sts=4 et:
