#!/bin/bash -e
# LGPL libmpv + FFmpeg native build for Juno (arm64-v8a, armeabi-v7a). cores=3 keeps CT105 under 4 GB.
export PATH=/opt/juno-native/venv/bin:$PATH
export cores=3
cd /opt/juno-native/libmpv-android/buildscripts
for a in arm64 armv7l; do ./build.sh --arch $a mpv; done
echo NATIVE_BUILD_DONE
