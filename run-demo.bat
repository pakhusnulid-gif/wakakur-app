@echo off
title WAKAKUR-GEN - Demo Launcher
echo ===================================================
echo     WAKAKUR-GEN - Demo Generator Dokumen Kurikulum
echo ===================================================
echo Membuka aplikasi SPA di browser default Anda...
start "" "%~dp0index.html"
echo Selesai! Aplikasi berjalan secara offline.
timeout /t 3 >nul
exit

