# Copyright 2021 Collabora Ltd.
# SPDX-License-Identifier: BSD-3-Clause
# (See debian/copyright)

project(
    'steamrt', 'c',
    default_options: [
        'c_std=c99',
        'warning_level=3',
    ],
    meson_version : '>=0.49.0',
)

python = find_program('python3', required : true)

subdir('abi')
subdir('fonts')
subdir('meson')
subdir('pkg-config')
subdir('pulseaudio')
subdir('tests')

# vim:set sw=4 sts=4 et:
