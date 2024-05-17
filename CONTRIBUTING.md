Common tasks
============

Adding a library to the SDK
---------------------------

Suppose you want to add `libfoo-dev` to the SDK.

Install `libfoo-dev` in a container/chroot for this branch, and check what
other packages it pulls in, and where they came from (`steamrt5` or `trixie`).
Check that those packages have acceptable licensing terms.

Check whether you can install `libfoo-dev:amd64` and `libfoo-dev:i386`
in this branch's container/chroot without needing to remove anything else.

Edit `debian/control` and add `libfoo-dev` to an appropriate `Depends`
list. If you can co-install the amd64 and i386 versions of it and it is
likely to be desirable to do so, add it to `steamrt-libdevel`.
If not, add it to `steamrt-libdevel-non-multiarch`.

If you want to be able to ship games that use this library unconditionally,
you'll need to provide the library in the runtime (see below).

Adding a library to the Platform
--------------------------------

Suppose you want to add `libFoo.so.1` to the runtime.

Install `libfoo1` (or whatever is the right package name) in this branch's
container/chroot, and check what other packages it pulls in, and where
they came from (`steamrt5` or `trixie`).  Check that those packages have
acceptable licensing terms.

Edit `abi/steam-runtime-abi.yaml` and add the new library and each of its
(recursive) dependencies. If the name of the package matches the SONAME,
you can just add it to the list as a string, similar to `libX11.so.6`. If
not, you'll have to add it as a dict that contains a `deb:` key, similar
to `libz.so.1` containing `deb: zlib1g`.

For libraries where multiarch co-installation is desirable,
check whether you can install `libfoo1:amd64` and `libfoo1:i386`
in this branch's container/chroot without needing to remove anything else.
If you can't, improve the packaging until you can (install to Multi-Arch
directories and set `Multi-Arch: same`).
Also set `multiarch: true` for the library's entry in
`abi/steam-runtime-abi.yaml`.

After editing `abi/steam-runtime-abi.yaml`, regenerate
the `abi/expectations` directory by running
`abi/maintainer-generate-expectations.py` in this branch's chroot or container.

If you want to be able to compile against this library without downloading
extra packages, you'll need to provide the library in the SDK (see above).

Testing a new container runtime
-------------------------------

### Within Steam

This branch of the container runtime is not yet supported by Steam.

### Outside Steam

Build the runtime using CI or `flatdeb-steam`, as before.
Various artifacts are produced, but the only one we need here is
`com.valvesoftware.SteamRuntime.Platform-amd64,i386-steamrt5-runtime.tar.gz`.

Unpack it into an empty directory, for example `~/tmp/steamrt5`, so that
you have `~/tmp/steamrt5/metadata` and `~/tmp/steamrt5/files/bin/env`.
Create a directory on the same filesystem that can be used for temporary
copies and logs, for example `~/tmp/pressure-vessel-var`.

Download a pressure-vessel relocatable release from
<https://repo.steampowered.com/pressure-vessel/snapshots/> and unpack it
into a directory, or use the one included in `SteamLinuxRuntime_steamrt5`,
or build your own.

Then run a command like:

```
$ .../pressure-vessel/bin/pressure-vessel-wrap \
    --variable-dir ~/tmp/pressure-vessel-var \
    --copy-runtime \
    --runtime ~/tmp/steamrt5 \
    -- \
    xterm
```

Testing a new container runtime SDK
-----------------------------------

Build the runtime using CI or `flatdeb-steam`. Various artifacts are
produced, but the ones we'll need here are
`com.valvesoftware.SteamRuntime.Sdk-amd64,i386-steamrt5-sysroot.tar.gz`
and `com.valvesoftware.SteamRuntime.Sdk-amd64,i386-steamrt5-sysroot.Dockerfile`.
Download them into a new, empty directory and `cd` into that directory.

For Docker users:

    $ sudo docker build -t steamrt5_amd64:latest -f *.Dockerfile .

Then you can use the `steamrt5_amd64` Docker image for builds.

For Podman users: it's the same as Docker, but use `podman build` instead
of `sudo docker build`.

For `schroot` users:

    $ /path/to/steam-runtime/setup_chroot.sh --suite=steamrt5 --amd64 --tarball *-sysroot.tar.gz
