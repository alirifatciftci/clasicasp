@echo off
echo ========================================
echo 401.3 HATASI - IZIN DUZELTME
echo ========================================
echo.
echo Bu dosyayi YONETICI olarak calistirin!
echo (Sag tiklayin -^> Yonetici olarak calistir)
echo.
pause

echo.
echo [1/3] IIS_IUSRS kullanicisina izin veriliyor...
icacls "C:\Users\aliri\klasikasp" /grant "IIS_IUSRS:(OI)(CI)F" /T
if %ERRORLEVEL% EQU 0 (
    echo ✓ Basarili
) else (
    echo ✗ Hata olustu
)

echo.
echo [2/3] IUSR kullanicisina izin veriliyor...
icacls "C:\Users\aliri\klasikasp" /grant "IUSR:(OI)(CI)F" /T
if %ERRORLEVEL% EQU 0 (
    echo ✓ Basarili
) else (
    echo ✗ Hata olustu
)

echo.
echo [3/3] Users grubuna izin veriliyor...
icacls "C:\Users\aliri\klasikasp" /grant "Users:(OI)(CI)RX" /T
if %ERRORLEVEL% EQU 0 (
    echo ✓ Basarili
) else (
    echo ✗ Hata olustu
)

echo.
echo ========================================
echo IZINLER DUZELTILDI!
echo ========================================
echo.
echo Simdi yapmaniz gerekenler:
echo 1. Tarayiciyi TAMAMEN kapatin
echo 2. Yeni bir tarayici penceresi acin
echo 3. http://localhost:8080 adresini ziyaret edin
echo.
pause
