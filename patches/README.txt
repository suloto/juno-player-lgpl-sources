libmpv-android-lgpl.patch: drops --enable-gpl from FFmpeg (and the libpostproc link), adds -Dgpl=false to mpv.
mpv-junostretch.patch: adds the "junostretch" audio filter to mpv 0.41.0 (audio/filter/af_junostretch.c and
audio/filter/junostretch/, which holds Signalsmith Stretch 1.1.0, MIT, unmodified, plus a small C wrapper),
registers it in filters/user_filters.[ch] and builds it from meson.build. deps/mpv in this archive already has it applied.
No other dependency source is modified. androidx/media decoder_ffmpeg is unmodified; its CMakeLists.txt is
replaced by juno-media/media-lgpl/src/main/cpp/CMakeLists.txt, which links the shared FFmpeg instead of
static libraries built by build_ffmpeg.sh.
