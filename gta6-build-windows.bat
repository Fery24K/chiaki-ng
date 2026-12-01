@echo off
chcp 65001 >nul
title Build GTA 6 (Chiaki-ng rebrand)
echo Build GTA 6 dari fork Chiaki-ng ini.
echo Butuh MSYS2 di C:\msys64 dan internet. Build pertama bisa 30-60 menit.
echo.
if not exist C:\msys64\msys2_shell.cmd (
  echo MSYS2 tidak ketemu di C:\msys64
  echo Pasang dulu dari https://www.msys2.org/ , lalu jalankan lagi bat ini.
  pause
  exit /b 1
)
if not exist gta6-build-msys2.sh (
  echo gta6-build-msys2.sh tidak ketemu di folder ini.
  echo Jalankan bat ini dari folder repo chiaki-gta6.
  pause
  exit /b 1
)
C:\msys64\msys2_shell.cmd -mingw64 -here -c "bash gta6-build-msys2.sh"
echo.
echo Selesai. Hasilnya ada di folder GTA6-Win\GTA 6.exe
pause
