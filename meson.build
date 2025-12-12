# Copyright 2021 Collabora Ltd.
# SPDX-License-Identifier: BSD-3-Clause
# (See debian/copyright)

project(
    'steamrt', 'c',
    default_options: [
        'c_std=c99',
        'warning_level=3',
    ],
    meson_version : '>=0.56.0',
)

major_version = '4'
codename = 'steamrt' + major_version
debian_codename = 'trixie'

gcc_major = run_command('gcc', '-dumpversion', check: true).stdout().strip()
clang_major = run_command(
    'clang', '-dumpversion',
    check: true,
).stdout().strip().split('.')[0]

data_config = configuration_data()
data_config.set('codename', codename)
data_config.set('debian_codename', debian_codename)
data_config.set('major_version', major_version)
data_config.set('gcc_major', gcc_major)
data_config.set('clang_major', clang_major)

python = find_program('python3', required : true)

subdir('abi')
subdir('apt-prefs')
subdir('cmake')
subdir('data')
subdir('dpkg')
subdir('fonts')
subdir('meson')
subdir('pulseaudio')
subdir('tests')

# vim:set sw=4 sts=4 et:
