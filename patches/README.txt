libmpv-android-lgpl.patch: drops --enable-gpl from FFmpeg (and the libpostproc link), adds -Dgpl=false to mpv.
No dependency source is modified. androidx/media decoder_ffmpeg is unmodified; its CMakeLists.txt is
replaced by juno-media/media-lgpl/src/main/cpp/CMakeLists.txt, which links the shared FFmpeg instead of
static libraries built by build_ffmpeg.sh.
