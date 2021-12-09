# Copyright 2021 Collabora Ltd.
# SPDX-License-Identifier: BSD-3-Clause

# A mock implementation of libcurl with CURL_OPENSSL_3 symbols,
# used during unit testing and to compile print-version.
mock_libcurl = shared_library(
    'curl',
    '../mock-scout-curl.c',
    link_args : [
        '-Wl,--version-script,@0@/../3.versionscript'.format(
            meson.current_source_dir()
        ),
    ],
    version : '3',
    soversion : '3',
    install : false,
)

executable(
    'print-version',
    '../print-version.c',
    link_with : mock_libcurl,
    install : false,
)

# vim:set sw=4 sts=4 et:
