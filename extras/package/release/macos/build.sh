#!/usr/bin/env bash
# Builds "VLC new.app" for this Mac with the steps of the release workflow.
# The app and its archive end up in build-release-output.
set -euo pipefail
cd "$(dirname "$0")/../../../.."

QT_VERSION=6.8.3
AQT_VERSION=3.3.0

brew install meson ninja cmake pkg-config python@3.13 bison flex gettext \
    ffmpeg lua gnutls libarchive libpng freetype harfbuzz fribidi \
    libass libgcrypt dav1d opus libvorbis flac mpg123 x264 libmatroska libebml taglib libdvbpsi

sdk="$PWD/build-release-qt/$QT_VERSION/macos"
if [[ ! -x "$sdk/bin/qmake" ]]; then
    rm -rf build-release-qt
    "$(brew --prefix python@3.13)/bin/python3.13" -m venv build-release-tools
    build-release-tools/bin/pip install "aqtinstall==$AQT_VERSION"
    # The mirror is explicit because the automatic choice can stall. Archives are
    # still verified against the checksums on download.qt.io.
    build-release-tools/bin/aqt install-qt mac desktop "$QT_VERSION" clang_64 -O build-release-qt \
        -m qtshadertools --base https://mirrors.dotsrc.org/qtproject --timeout 60
fi

export QT_ROOT_DIR="$sdk"
export JOBS="${JOBS:-8}"
# Homebrew bottles can claim a newer system than the application needs.
export MACOS_MINIMUM="${MACOS_MINIMUM:-$(sw_vers -productVersion | cut -d. -f1).0}"
rm -rf build-release-output/macos-arm64 build-release-output/macos-x86_64
bash extras/package/release/build-native.sh
