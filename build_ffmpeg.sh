#!/usr/bin/env bash

# Exit immediately if a command exits with a non-zero status
set -e

# Configuration variables
FFMPEG_VERSION="7.0.1"
SOURCE_TAR="ffmpeg-${FFMPEG_VERSION}.tar.xz"
SOURCE_DIR="ffmpeg-${FFMPEG_VERSION}"
OUTPUT_DIR="lightmux_bin"

echo "========================================"
echo " Starting minimal FFmpeg build process  "
echo "========================================"

# 1. Download FFmpeg source if not already present
if [ ! -f "$SOURCE_TAR" ]; then
    echo "[1/4] Downloading FFmpeg version $FFMPEG_VERSION..."
    wget "https://ffmpeg.org/releases/$SOURCE_TAR"
else
    echo "[1/4] Source archive $SOURCE_TAR already exists, skipping download."
fi

# 2. Extract the source code
if [ ! -d "$SOURCE_DIR" ]; then
    echo "[2/4] Extracting $SOURCE_TAR..."
    tar -xf "$SOURCE_TAR"
else
    echo "[2/4] Source directory $SOURCE_DIR already exists, skipping extraction."
fi

# Move into the source directory
cd "$SOURCE_DIR"

# 3. Configure the minimal build
echo "[3/4] Configuring FFmpeg for minimal muxing footprint..."
./configure \
  --disable-everything \
  --enable-ffmpeg \
  --disable-ffplay \
  --disable-ffprobe \
  --disable-doc \
  --disable-network \
  --disable-autodetect \
  --enable-protocol=file \
  --enable-demuxer=mov,mp4,m4a,3gp,3g2,mj2 \
  --enable-demuxer=matroska \
  --enable-muxer=mp4 \
  --enable-muxer=matroska \
  --disable-encoders \
  --disable-decoders \
  --disable-hwaccels \
  --disable-filters

# 4. Compile the source code using all available CPU cores
echo "[4/4] Compiling FFmpeg..."
make -j$(nproc)

# 5. Extract the compiled binary
cd ..
mkdir -p "$OUTPUT_DIR"
cp "$SOURCE_DIR/ffmpeg" "$OUTPUT_DIR/ffmpeg"

# Strip debug symbols to make the binary even smaller (optional but highly recommended)
strip "$OUTPUT_DIR/ffmpeg" 2>/dev/null || true

echo "========================================"
echo " Build complete! "
echo "========================================"
echo "Your minimal FFmpeg binary is located in: ./$OUTPUT_DIR/ffmpeg"
ls -lh "$OUTPUT_DIR/ffmpeg"