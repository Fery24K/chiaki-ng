#!/usr/bin/env bash
# Build "GTA 6" (fork Chiaki-ng, rebrand saja) di MSYS2 mingw64.
# Langkah ini mengikuti .github/workflows/build-msys2.yml (CI resmi proyek).
# Jalankan dari dalam MSYS2 mingw64, di folder repo:
#   bash gta6-build-msys2.sh
# Atau klik dua kali build-windows.bat (dia yang membuka MSYS2).
set -euo pipefail
cd "$(dirname "$0")"

echo "== 1. Pasang paket build =="
pacman -S --noconfirm git make unzip zip diffutils
pacboy -S --noconfirm \
  ca-certificates:p cc:p cmake:p curl:p fast_float:p fftw:p json-c:p \
  libevent:p lcms2:p libdovi:p meson:p miniupnpc:p gcc:p nasm:p ninja:p \
  openssl:p opus:p pkgconf:p protobuf:p python:p python-psutil:p \
  python-glad:p python-jinja:p python-pip:p qt6-base:p qt6-declarative:p \
  qt6-svg:p shaderc:p speexdsp:p spirv-cross:p vulkan:p vulkan-headers:p
pip install protobuf

echo "== 2. Build libplacebo =="
scripts/build-libplacebo-windows.sh

echo "== 3. Siapkan FFmpeg =="
curl -LO https://github.com/streetpea/FFmpeg-Builds/releases/download/latest/ffmpeg-n9.0-latest-win64-gpl-shared-9.0.zip
unzip -o ffmpeg-n9.0-latest-win64-gpl-shared-9.0.zip
cp -a "ffmpeg-n9.0-latest-win64-gpl-shared-9.0/bin/." /mingw64/bin
cp -a "ffmpeg-n9.0-latest-win64-gpl-shared-9.0/include/." /mingw64/include
cp -a "ffmpeg-n9.0-latest-win64-gpl-shared-9.0/lib/." /mingw64/lib

echo "== 4. Build sdl2-compat + hidapi =="
INSTALL_PREFIX=/mingw64 scripts/build-sdl2-compat.sh .
INSTALL_PREFIX=/mingw64 scripts/build-hidapi.sh .
cp /mingw64/lib/pkgconfig/sdl2-compat.pc /mingw64/lib/pkgconfig/sdl2.pc

echo "== 5. Configure + build GTA 6 =="
cmake -S . -B build -G "Ninja" -DCMAKE_BUILD_TYPE=Release -DCHIAKI_ENABLE_CLI=OFF
cmake --build build --config Release --clean-first --target chiaki

echo "== 6. Deploy ke folder GTA6-Win =="
./scripts/deploy-windows-msys2.sh GTA6-Win "build/gui/GTA 6.exe" "$PWD/build/third-party/cpp-steam-tools" /mingw64 gui/src/qml

echo
echo "SELESAI. Jalankan: GTA6-Win/GTA 6.exe"
echo "(Jangan pindah exe-nya sendirian, DLL di sebelahnya wajib ikut.)"
