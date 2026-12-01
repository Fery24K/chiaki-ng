# Build "GTA 6" di Windows (dari fork Chiaki-ng ini)

Aplikasi ini adalah Chiaki-ng yang diganti namanya jadi **GTA 6** — judul
jendela, ikon, nama exe, dan About semuanya GTA 6. Logika streaming tidak
diubah sama sekali. Pemakaian pribadi saja, jangan disebarluaskan sebagai
aplikasi sendiri: lisensi aslinya AGPLv3, berkas `COPYING` dan `LICENSES`
tetap ada di repo ini.

## Yang perlu disiapkan (sekali saja)

1. **Git untuk Windows** — https://git-scm.com/download/win
   (saat instal, biarkan pilihan bawaannya).
2. **MSYS2** — https://www.msys2.org/ — pasang di `C:\msys64`
   (ini cara build resmi proyek Chiaki-ng untuk Windows, sesuai file
   `.github/workflows/build-msys2.yml` di repo ini).
3. Ruang kosong sekitar 10 GB dan internet — build pertama lama
   (libplacebo + FFmpeg di-build dari sumber, bisa 30–60 menit).

## Cara build (dua klik)

1. Salin folder repo ini ke laptop Windows, misal `C:\GTA6\chiaki-gta6`.
   **Penting:** di dalam repo ini jangan ada spasi di jalurnya.
2. Klik dua kali **`gta6-build-windows.bat`** di folder repo.
   Script itu membuka MSYS2 (mingw64) dan menjalankan
   `gta6-build-msys2.sh`, yang isinya persis langkah CI resmi proyek:
   - pasang paket (Qt6, CMake, Ninja, OpenSSL, Opus, protobuf, dll.)
   - build libplacebo (`scripts/build-libplacebo-windows.sh`)
   - unduh FFmpeg build jadi dan salin ke `/mingw64`
   - build sdl2-compat + hidapi
   - `cmake -S . -B build -G "Ninja" -DCMAKE_BUILD_TYPE=Release -DCHIAKI_ENABLE_CLI=OFF`
   - `cmake --build build --config Release --clean-first --target chiaki`
   - deploy ke folder `GTA6-Win` (`scripts/deploy-windows-msys2.sh`)
3. Hasilnya ada di folder **`GTA6-Win`** di dalam repo:
   **`GTA 6.exe` + DLL-DLL Qt dan FFmpeg.**
   Jalankan `GTA 6.exe` dari folder itu — **jangan pindah exe-nya
   sendirian**, DLL di sebelahnya wajib ikut.

## Kalau mau build manual (di dalam MSYS2 mingw64)

```bash
cd /c/GTA6/chiaki-gta6
bash gta6-build-msys2.sh
```

## Yang berubah dari Chiaki-ng asli (rebrand saja)

| Bagian | Sebelum | Sesudah |
|---|---|---|
| Judul jendela (utama + stream) | `chiaki-ng:Fero` | `GTA 6` |
| Ikon jendela + logo About | logo Chiaki | logo GTA 6 (`gui/res/gta6.png`) |
| Nama exe hasil build | `chiaki.exe` | `GTA 6.exe` |
| Info versi Windows (.rc) | chiaki-ng | GTA 6 |
| Dialog About | chiaki-ng by Street Pea | GTA 6 |
| Nama shortcut Steam | chiaki-ng … | GTA 6 |
| Installer (.iss) | chiaki-ng | GTA 6 |

## Penting: data PS5 kamu tidak hilang

Nama internal untuk penyimpanan pengaturan **sengaja tidak diubah**
(`Chiaki` di `gui/src/main.cpp`). Jadi PS5 yang sudah terdaftar
(PS5-848), profil `Fero`, dan pengaturannya tetap terbaca oleh
`GTA 6.exe` ini — tidak perlu daftar ulang atau minta PIN baru.
Yang berubah hanya tampilannya.

## Kalau build gagal

- `pacman` gagal / paket tidak ketemu: buka MSYS2 mingw64, jalankan
  `pacman -Syu` sampai selesai, lalu ulangi `gta6-build-windows.bat`.
- `libplacebo` gagal: pastikan tidak ada spasi di jalur repo dan
  jalankan lagi — script ini aman diulang.
- Hasil build tetap `chiaki.exe`, bukan `GTA 6.exe`: berarti patch
  `OUTPUT_NAME` di `gui/CMakeLists.txt` tidak ikut — cek `git status`
  di repo, lalu ulangi dari repo yang sudah di-patch ini.
