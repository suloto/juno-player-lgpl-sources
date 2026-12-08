#!/bin/bash -e
# LGPL libmpv + FFmpeg native build for Juno (arm64-v8a, armeabi-v7a).
# cores=3 keeps peak memory under about 4 GB; VENV is a Python venv with meson (default: ./venv).
HERE=$(cd "$(dirname "$0")" && pwd)
export PATH=${VENV:-$HERE/venv}/bin:$PATH
export cores=3
cd "$HERE/libmpv-android/buildscripts"
for a in arm64 armv7l; do ./build.sh --arch $a mpv; done
echo NATIVE_BUILD_DONE
