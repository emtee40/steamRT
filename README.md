Steam Runtime 1½ 'heavy'
========================

heavy is a miniature Steam Runtime formerly used to run Steam's embedded web
browser (`steamwebhelper`). It is not intended to be used by games, or
by untrusted web content.

It's based on Debian 8 'jessie' so that it can (just about) still work with
the version of glibc used in the oldest platforms we still try to support
(SteamOS 2, Debian 8 and Ubuntu 14.04).

Since February 2024, `steamwebhelper` requires
[Steam Linux Runtime 3.0 'sniper'][sniper] instead, and heavy is no
longer in active use.

* [General information about the `LD_LIBRARY_PATH` runtimes][ldlp]
* [Release notes][]

Wait, did you say 1½?
---------------------

Yes. [Version 2 of the Steam Runtime][soldier] was already under development
at the time we discovered we needed some newer libraries for `steamwebhelper`.

heavy is also not a complete runtime (it doesn't have all the libraries
you would need for games), so "... and a half" seems appropriate.

Requirements
------------

The various Steam Runtime components share several
[assumptions about the host distribution][distro assumptions] with
the Steam client.

Release notes
-------------

[Release notes for heavy updates are available][Release notes].

Where can I get it?
-------------------

The `heavy` `LD_LIBRARY_PATH`-based Steam Runtime is no longer included
in Steam.

<https://repo.steampowered.com/steamrt1.5/images/> contains
historical versions of heavy. Each version's subdirectory contains:

* source code in the `sources` subdirectory
* container images that can run games
  (`*.Platform-*-runtime.tar.gz`, which can also be converted into Flatpak
  runtimes)
* container images that can run games with debugging tools available
  (`*.Sdk-*-runtime.tar.gz` and `*.Sdk-*-debug.tar.gz`,
  which can also be converted into Flatpak runtimes)
* container images for compiling `heavy`-dependent software such as
  `steamwebhelper`
  (`*.Sdk-*-sysroot.tar.gz`, and `*.Sdk-*-sysroot.Dockerfile`, which can
  also be converted into a Docker image)

What's in this repository?
--------------------------

This repository mostly provides "metapackages". This is Debian jargon for
a package that is (almost) empty, and pulls in desired packages by having
dependencies on them.

Developing software that runs in heavy
--------------------------------------

Please don't.

Older software (such as legacy games), and newer software that needs to run
on as many platforms as possible (such as [pressure-vessel][]),
should use [scout][] instead.

Newer games and other software with modern dependencies
(such as [Retroarch][]) can use [sniper][] instead.

Backporting policy
------------------

heavy is no longer maintained, and nothing else will be backported into it.

<!-- References: -->

[Guide for game developers]: https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/docs/slr-for-game-developers.md
[Platform]: https://gitlab.steamos.cloud/steamrt/heavy/platform
[Release notes]: https://gitlab.steamos.cloud/steamrt/steamrt/-/wikis/Heavy-release-notes
[Retroarch]: https://github.com/libretro/RetroArch/issues/14266
[SDK]: https://gitlab.steamos.cloud/steamrt/heavy/sdk
[container runtime]: https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/docs/container-runtime.md
[distro assumptions]: https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/docs/distro-assumptions.md
[flatdeb-steam]: https://gitlab.steamos.cloud/steamrt/flatdeb-steam
[ldlp]: https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/docs/ld-library-path-runtime.md
[pressure-vessel]: https://gitlab.steamos.cloud/steamrt/steam-runtime-tools/-/blob/main/docs/pressure-vessel.md
[scout]: https://gitlab.steamos.cloud/steamrt/steamrt/-/blob/steamrt/scout/README.md
[soldier]: https://gitlab.steamos.cloud/steamrt/steamrt/-/blob/steamrt/soldier/README.md
[sniper]: https://gitlab.steamos.cloud/steamrt/steamrt/-/blob/steamrt/sniper/README.md
[steam-runtime-tools]: https://gitlab.steamos.cloud/steamrt/steam-runtime-tools
[steam-runtime]: https://github.com/ValveSoftware/steam-runtime
