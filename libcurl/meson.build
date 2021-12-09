# Copyright 2021 Collabora Ltd.
# SPDX-License-Identifier: BSD-3-Clause

# A mock implementation of libcurl with both CURL_OPENSSL_3 and
# CURL_OPENSSL_4 symbols, used during unit testing.
shared_library(
    'curl',
    'mock-both-curl.c',
    link_args : [
        '-Wl,--version-script,@0@/both.versionscript'.format(
            meson.current_source_dir()
        ),
    ],
    version : '4',
    soversion : '4',
    install : false,
)

foreach suffix : ['', '-gnutls']
    # A mock implementation of libcurl that exists only to give
    # libsteam-runtime-shim-libcurl.so.4 the desired dependency,
    # DT_NEEDED: libsteam-runtime-system-libcurl.so.4.
    # Not installed.
    sys_lib = shared_library(
        'steam-runtime-system-libcurl' + suffix,
        'mock-system-curl.c',
        link_args : [
            '-Wl,--version-script,@0@/4@1@.versionscript'.format(
                meson.current_source_dir(),
                suffix,
            ),
        ],
        version : '4',
        soversion : '4',
        install : false,
    )

    # A mock implementation of libcurl that exists only to give
    # libsteam-runtime-shim-libcurl.so.4 the desired dependency,
    # DT_NEEDED: libsteam-runtime-our-libcurl.so.4.
    # Not installed.
    our_lib = shared_library(
        'steam-runtime-our-libcurl' + suffix,
        'mock-scout-curl.c',
        link_args : [
            '-Wl,--version-script,@0@/3@1@.versionscript'.format(
                meson.current_source_dir(),
                suffix,
            ),
        ],
        version : '4',
        soversion : '4',
        install : false,
    )

    # Shim library that loads both -system and -our versions of libcurl,
    # in that order. We have to be very specific about how we link this,
    # so it's open-coded as a custom target instead of using shared_library.
    custom_target(
        'steam-runtime-shim-libcurl' + suffix,
        output : 'libsteam-runtime-shim-libcurl@0@.so.4'.format(suffix),
        input : 'empty.c',
        command : [
            meson.get_compiler('c').cmd_array(),
            '-shared',
            '-o', '@OUTPUT@',
            '@INPUT@',
            '-Wl,-soname,libsteam-runtime-shim-libcurl@0@.so.4'.format(suffix),
            '-Wl,--no-as-needed',
            '-Wl,--version-script,@0@/both@1@.versionscript'.format(
                meson.current_source_dir(),
                suffix,
            ),
            '-L@0@'.format(meson.current_build_dir()),
            '-lsteam-runtime-system-libcurl' + suffix,
            '-lsteam-runtime-our-libcurl' + suffix,
        ],
        depends : [
            sys_lib,
            our_lib,
        ],
        install : true,
        install_dir : get_option('libdir'),
    )
endforeach

subdir('3')
subdir('4')

# vim:set sw=4 sts=4 et:
