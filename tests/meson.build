# Copyright 2021 Collabora Ltd.
# SPDX-License-Identifier: BSD-3-Clause
# (See debian/copyright)

test_env = environment()
test_env.set('G_TEST_SRCDIR', meson.current_source_dir())
test_env.set('G_TEST_BUILDDIR', meson.current_build_dir())

find_program('chrpath', required: true)

tests = [
    'libcurl-shim.sh',
    'load.py',
]

foreach test_name : tests
    timeout = 30

    if meson.version().version_compare('>=0.50')
        test(
            test_name, files(test_name),
            env : test_env,
            protocol : 'tap',
            timeout : timeout,
        )
    else
        test(
            test_name, files(test_name),
            env : test_env,
            timeout : timeout,
        )
    endif
endforeach

lint_scripts = [
    'mypy.sh',
    'pycodestyle.sh',
    'pyflakes.sh',
    'shellcheck.sh',
    'sh.sh',
]

foreach test_name : lint_scripts
    timeout = 30

    if meson.version().version_compare('>=0.50')
        test(
            test_name, files(test_name),
            env : test_env,
            suite : 'lint',
            protocol : 'tap',
            timeout : timeout,
        )
    else
        test(
            test_name, files(test_name),
            env : test_env,
            suite : 'lint',
            timeout : timeout,
        )
    endif
endforeach

# vim:set sw=4 sts=4 et:
