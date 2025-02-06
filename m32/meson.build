# Copyright 2021-2025 Collabora Ltd.
# SPDX-License-Identifier: BSD-3-Clause

if host_machine.cpu_family() == 'x86_64'
    foreach version : ['14']
        gcc_prefix = '/usr/lib/gcc-@0@'.format(version)
        gcc_bindir = gcc_prefix / 'bin'
        gcc_libexecdir = gcc_prefix / 'libexec'

        foreach compiler : [ 'c++', 'g++', 'gcc' ]
            versioned_compiler = compiler + '-' + version
            configure_file(
                configuration: {
                    'compiler': versioned_compiler,
                },
                input: 'compiler.in',
                output: 'i686-linux-gnu-@0@'.format(compiler),
                install_dir : gcc_bindir,
                install_mode : 'rwxr-xr-x',
            )
            configure_file(
                configuration: {
                    'compiler': versioned_compiler,
                },
                input: 'compiler.in',
                output: 'i686-linux-gnu-@0@'.format(versioned_compiler),
                install_dir : gcc_bindir,
                install_mode : 'rwxr-xr-x',
            )
            configure_file(
                configuration: {
                    'compiler': versioned_compiler,
                },
                input: 'compiler.in',
                output: 'i686-linux-gnu-@0@'.format(versioned_compiler),
                install_dir : get_option('bindir'),
                install_mode : 'rwxr-xr-x',
            )
        endforeach

        foreach linker : [ 'ar', 'nm', 'ranlib' ]
            real_linker = 'i686-linux-gnu-' + linker
            configure_file(
                configuration: {
                    'VERSION': version,
                    'libexecdir': gcc_libexecdir,
                    'linker': real_linker,
                },
                input: 'linker.in',
                output: 'i686-linux-gnu-gcc-@0@'.format(linker),
                install_dir : gcc_bindir,
                install_mode : 'rwxr-xr-x',
            )
            configure_file(
                configuration: {
                    'VERSION': version,
                    'libexecdir': gcc_libexecdir,
                    'linker': real_linker,
                },
                input: 'linker.in',
                output: 'i686-linux-gnu-gcc-@0@-@1@'.format(linker, version),
                install_dir : gcc_bindir,
                install_mode : 'rwxr-xr-x',
            )
            configure_file(
                configuration: {
                    'VERSION': version,
                    'libexecdir': gcc_libexecdir,
                    'linker': real_linker,
                },
                input: 'linker.in',
                output: 'i686-linux-gnu-gcc-@0@-@1@'.format(linker, version),
                install_dir : get_option('bindir'),
                install_mode : 'rwxr-xr-x',
            )
        endforeach
    endforeach
endif

# vim:set sw=4 sts=4 et:
