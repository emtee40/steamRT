Steam Runtime 1½ 'heavy'
========================

heavy is a miniature Steam Runtime used to run Steam's embedded web
browser (`steamwebhelper`). It is not intended to be used by games, or
by untrusted web content.

It's based on Debian 8 'jessie' so that it can (just about) still work with
the version of glibc used in the oldest platforms we still try to support
(SteamOS 2, Debian 8 and Ubuntu 14.04).

Wait, did you say 1½?
---------------------

Yes. Version 2 of the Steam Runtime 2 was already under development at
the time we discovered we needed some newer libraries for `steamwebhelper`.

It's also not a complete runtime (it doesn't have all the libraries
you would need for games), so "... and a half" seems appropriate.

Where can I get it?
-------------------

<https://repo.steampowered.com/steamrt-images-heavy/snapshots/> contains
several versions of heavy. Each version's subdirectory contains:

* source code in the `sources` subdirectory
* container images that can run games
  (`*.Platform-*-runtime.tar.gz`, which can also be converted into Flatpak
  runtimes)
* container images that can run games with debugging tools available
  (`*.Sdk-*-runtime.tar.gz` and `*.Sdk-*-debug.tar.gz`,
  which can also be converted into Flatpak runtimes)
* container images for compiling your own software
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
