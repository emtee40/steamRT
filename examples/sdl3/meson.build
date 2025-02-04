# Copyright © 2019-2025 Collabora Ltd.
# SPDX-License-Identifier: BSD-3-Clause
# (See debian/copyright)

project('hello', 'c')
sdl3dep = dependency('sdl3')
imgdep = dependency('sdl3-image')
ttfdep = dependency('sdl3-ttf')
executable('hello', 'hello.c', dependencies : sdl3dep)
executable('showfont', 'showfont.c', 'editbox.c', dependencies : [sdl3dep, ttfdep])
executable('showimage', 'showimage.c', dependencies : [sdl3dep, imgdep])
