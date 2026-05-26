#!/usr/bin/env bash
set -e

FFMPEG_VERSION="7.0.1"
SOURCE_TAR="ffmpeg-${FFMPEG_VERSION}.tar.xz"
SOURCE_DIR="ffmpeg-${FFMPEG_VERSION}"

echo "Starting Windows (MinGW) minimal FFmpeg build..."

if [ ! -f "$SOURCE_TAR" ]; then
    curl -O "https://ffmpeg.org/releases/$SOURCE_TAR"
fi

if [ ! -d "$SOURCE_DIR" ]; then
    tar -xf "$SOURCE_TAR"
fi

cd "$SOURCE_DIR"

# Note the --target-os and --arch flags for Windows compilation
./configure \
  --target-os=mingw32 --arch=x86_64 \
  --disable-everything --enable-ffmpeg --disable-ffplay --disable-ffprobe \
  --disable-doc --disable-network --disable-autodetect \
  --enable-protocol=file \
  --enable-demuxer=mov,mp4,m4a,3gp,3g2,mj2 --enable-demuxer=matroska \
  --enable-muxer=mp4 --enable-muxer=matroska \
  --disable-encoders --disable-decoders --disable-hwaccels --disable-filters

make -j$(nproc)

cd ..
mkdir -p lightmux/bin
cp "$SOURCE_DIR/ffmpeg.exe" lightmux/bin/ffmpeg.exe
strip lightmux/bin/ffmpeg.exe 2>/dev/null || true

echo "Windows build complete! Binary is at lightmux/bin/ffmpeg.exe"