# Juno Player: LGPL media library sources

Juno Player for Android includes FFmpeg, mpv and a few other libraries under the GNU Lesser General
Public License, as separate shared libraries (`lib*.so`). This repository is where their exact sources,
patches and build scripts are published, as those licences require.

**Full source archive (everything needed to rebuild the libraries exactly as shipped):**
[Releases](../../releases): the latest release's `juno-lgpl-media-src-<version>.tar.xz` matches the
current Juno Player; each release says which app versions it applies to. SHA-256 sums are in the
`.sha256` file next to each archive.

This repository itself holds the patches against upstream and the build driver; the current archive's
own README follows.

---

This archive holds the exact sources, patches and build scripts for the LGPL libraries Juno Player
ships as shared libraries (`lib*.so`) in `juno-media-lgpl-1.0.2.aar`. Built 2026-12-08.

Changes since 1.0.1: mpv gains one audio filter, `junostretch` (`patches/mpv-junostretch.patch`): tempo change
with pitch kept, using Signalsmith Stretch 1.1.0 (MIT), for clearer sound when a video is slowed down.
Juno's additions to mpv are under LGPL v2.1 or later, like mpv. Nothing else changed.

Changes in 1.0.1 (since 1.0.0): FFmpeg is configured with `--disable-filters` plus
`--enable-filter=aformat,anull,aresample,volume,equalizer,lowshelf,highshelf,acompressor,alimiter`
(all LGPL), for Juno's equaliser and night mode in mpv. Nothing else changed.

## What ships in the app

| File | What | Licence |
| --- | --- | --- |
| libavcodec.so, libavformat.so, libavutil.so, libavfilter.so, libavdevice.so, libswresample.so, libswscale.so | FFmpeg 8.1 (tag `n8.1`), built **without** `--enable-gpl` and without `--enable-nonfree`; `--enable-version3` because Mbed TLS is Apache-2.0 | LGPL v3 or later |
| libmpv.so | mpv 0.41.0 (tag `v0.41.0`) built with `-Dgpl=false`; statically contains libass, FreeType, HarfBuzz, FriBidi, fontconfig, libunibreak, libxml2, Lua 5.2.4, libplacebo | LGPL v2.1 or later |
| libplayer.so + `dev.jdtech.mpv.MPVLib` | libmpv-android v1.0.0 JNI glue | MIT |
| libffmpegJNI.so + `androidx.media3.decoder.ffmpeg.*` | androidx/media tag 1.9.4, `libraries/decoder_ffmpeg`, unmodified, linked against the shared FFmpeg above | Apache-2.0 |
| libjunothumb.so + `app.juno.media.FfmpegFrameGrabber` | Juno's thumbnail glue, linked against the shared FFmpeg above | Juno (included so the AAR rebuilds as shipped) |
| libjunostretch.so + `app.juno.media.SignalsmithStretch` | Signalsmith Stretch 1.1.0 with Juno's JNI glue, for the Media3 engine (the same stretcher is inside libmpv.so as the `junostretch` filter) | MIT (Signalsmith); Juno's glue included so the AAR rebuilds as shipped |
| libc++_shared.so | Android NDK r29 (29.0.14206865) | Apache-2.0 with LLVM exception |

Statically linked into the FFmpeg/mpv libraries: dav1d 1.5.3 (BSD-2), Mbed TLS 3.6.6 (Apache-2.0),
libxml2 2.15.2 (MIT), Signalsmith Stretch 1.1.0 (MIT, inside libmpv.so), libass 0.17.4 (ISC), FreeType 2.14.3 (FTL), HarfBuzz 14.1.0 (MIT), FriBidi 1.0.16
(LGPL-2.1+), fontconfig 2.17.1 (MIT-style), libunibreak 6.1 (zlib), Lua 5.2.4 (MIT), libplacebo 7.360.1
(LGPL-2.1+, with header-only fast_float under MIT). No GPL component is included; libpostproc is not built.

FFmpeg 8.1 marks a few obscure game-audio decoders as GPL-only (`ahx`, `adpcm_circus`, `adpcm_ima_escape`,
`adpcm_ima_hvqm2/4`, `adpcm_ima_magix`, `adpcm_ima_pda`, `adpcm_n64`, `adpcm_psxc`) and the `ahx` parser /
`ahx_to_mp2` bitstream filter; an LGPL configure leaves those out. Everything else is identical to the
previous (GPL) build.

## Layout

- `libmpv-android/` — github.com/jarnedemeulemeester/libmpv-android at tag v1.0.0
  (commit fcf6745703dc1265bca88f12fee8fc355ddf251e) with `patches/libmpv-android-lgpl.patch` applied.
  `buildscripts/deps/` holds every dependency source exactly as built (build directories removed).
- `androidx-media-decoder_ffmpeg/` — github.com/androidx/media tag 1.9.4
  (commit 75ccb55ec085d76cbbf12e2f1af8241d378a753a), `libraries/decoder_ffmpeg`.
- `juno-media/` — the Gradle library project that packages everything into the AAR.
- `build-native.sh` — the native build driver. `patches/` — every change made to upstream sources.

## Rebuild

Debian 13 host: `apt install ninja-build nasm pkgconf autoconf automake libtool gperf python3-venv`,
`python3 -m venv venv && venv/bin/pip install meson jinja2`, Android SDK with `ndk;29.0.14206865` and
`cmake;4.1.2`, JDK 21.

1. `cd libmpv-android/buildscripts && mkdir -p sdk/bin && ln -s $ANDROID_HOME sdk/android-sdk-linux`
   and put FFmpeg's `gas-preprocessor.pl` in `sdk/bin/`.
2. `PATH=$PWD/../../venv/bin:$PATH cores=3 ./build.sh --arch arm64 mpv && ./build.sh --arch armv7l mpv`
   (or run `build-native.sh`, adjusting its paths).
3. Copy `prefix/<abi>/lib/lib{avcodec,avformat,avutil,avfilter,avdevice,swresample,swscale,mpv}.so`
   to `juno-media/media-lgpl/src/main/jniLibs/<abi>/` and `prefix/<abi>/include` to
   `juno-media/media-lgpl/native-include/<abi>/`.
4. `cd juno-media && gradle :media-lgpl:assembleRelease` (AGP 9.4.1, Gradle 9.8).

To use your own build of an LGPL library with Juno, replace the matching `lib*.so` in the APK
(`lib/<abi>/`) and re-sign it, or rebuild the AAR as above.
