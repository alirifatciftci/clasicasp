@echo off
echo ========================================
echo IIS Klasor Izinlerini Duzeltme
echo ========================================
echo.

echo IIS_IUSRS kullanicisina izin veriliyor...
icacls "C:\Users\aliri\klasikasp" /grant "IIS_IUSRS:(OI)(CI)RX" /T

echo.
echo IUSR kullanicisina izin veriliyor...
icacls "C:\Users\aliri\klasikasp" /grant "IUSR:(OI)(CI)RX" /T

echo.
echo ========================================
echo Izinler duzeltildi!
echo ========================================
echo.
echo Tarayicinizda tekrar deneyin: http://localhost:8080
echo.
pause
