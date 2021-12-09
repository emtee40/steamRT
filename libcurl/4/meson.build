# Copyright 2021 Collabora Ltd.
# SPDX-License-Identifier: BSD-3-Clause

# A mock implementation of libcurl with CURL_OPENSSL_4 symbols,
# used during unit testing and to compile print-version.
mock_libcurl = shared_library(
    'curl',
    '../mock-system-curl.c',
    link_args : [
        '-Wl,--version-script,@0@/../4.versionscript'.format(
            meson.current_source_dir()
        ),
    ],
    version : '4',
    soversion : '4',
    install : false,
)

executable(
    'print-version',
    '../print-version.c',
    link_with : mock_libcurl,
    install : false,
)

# vim:set sw=4 sts=4 et:
