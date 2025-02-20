# Copyright 2021-2025 Collabora Ltd.
# SPDX-License-Identifier: BSD-3-Clause

gcc_versions = [9, gcc_major]
clang_versions = [9, clang_major, 13]

if host_machine.cpu_family() != 'x86'
    gcc_versions += '14'
endif

# Minimal support for cross-compiling i386 binaries on x86_64
if host_machine.cpu_family() in ['x86_64', 'x86']
    install_data(
        'binutils-2.35.txt',
        'gcc-m32.txt',
        'i686-linux-gnu-clang.txt',
        'i686-linux-gnu-gcc.txt',
        'mold.txt',
        install_dir : get_option('datadir') / 'meson' / 'cross',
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
                output: '@0@-@1@@2@.txt'.format(prefix, version, suffix),
                install_dir : get_option('datadir') / 'meson' / 'cross',
            )
        endforeach
    endforeach
endif

# vim:set sw=4 sts=4 et:
