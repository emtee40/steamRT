# Copyright 2019 Collabora Ltd.
# SPDX-License-Identifier: BSD-3-Clause
# (See debian/copyright)

import os
try:
    from typing import (
        Any,
        List,
    )
except ImportError:
    pass

import json


class Library:
    """
    A shared library.
    """

    def __init__(
        self,
        data        # type: Any
    ) -> None:
        """
        Construct from the data found in steam-runtime-abi.yaml or
        steam-runtime-abi.json, which is one of:

        - a string, the SONAME of the shared library
        - a dict with exactly one key, the SONAME. The corresponding
            value is a dict which may contain these optional keys:
            - deb: Name of the Debian package containing this shared
                library. The default is as per Debian Policy §8.1,
                e.g. libattr.so.1 -> libattr1, libX11.so.6 -> libx11-6.
            - aliases: Alternative names for this library
        """
        if isinstance(data, str):
            data = {data: {}}

        assert isinstance(data, dict)
        assert len(data) == 1
        for k, v in data.items():
            self.soname = k                         # type: str
            self.deb = v.get('deb', '')             # type: str
            self.aliases = v.get('aliases', [])     # type: List[str]
            self.from_host_system = v.get(
                'from_host_system', False)          # type: bool
            self.generate_dependency = v.get(
                'generate_dependency', True)        # type: bool

        if not self.deb:
            # Derive the canonical package name from the SONAME according
            # to the rules in Debian Policy §8.1 [3]
            if '.so.' in self.soname:
                head, tail = self.soname.rsplit('.so.', 1)

                if head[-1].isdecimal():
                    self.deb = head + '-' + tail
                else:
                    self.deb = head + tail

            elif self.soname.endswith('.so'):
                self.deb = self.soname[:-3]

            else:
                raise ValueError('Unexpected SONAME {}'.format(self.soname))

            self.deb = self.deb.lower().replace('_', '-')


class AbiData:
    """
    The ABI of the Steam Runtime.
    """
    def __init__(self) -> None:
        self.shared_libraries = []      # type: List[Library]

        filename = os.path.join(
            os.path.dirname(__file__),
            'steam-runtime-abi.json',
        )

        with open(filename, 'r') as reader:
            self.data = json.load(reader)   # type: Any

        for item in self.data['shared_libraries']:
            self.shared_libraries.append(Library(item))
