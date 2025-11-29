# Izin Duzeltme Scripti - 401.3 Hatasi Icin
# Yonetici olarak calistirin!

$projeYolu = "C:\Users\aliri\klasikasp"
$siteName = "EmlakSite"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Izin Duzeltme - 401.3 Hatasi" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Yonetici kontrolu
$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Write-Host "HATA: Bu script yonetici yetkisiyle calistirilmalidir!" -ForegroundColor Red
    pause
    exit
}

Write-Host "[1/4] Klasor varligi kontrol ediliyor..." -ForegroundColor Yellow
if (-not (Test-Path $projeYolu)) {
    Write-Host "HATA: Klasor bulunamadi: $projeYolu" -ForegroundColor Red
    pause
    exit
}
Write-Host "Klasor bulundu: $projeYolu" -ForegroundColor Green

Write-Host ""
Write-Host "[2/4] IIS_IUSRS kullanicisina izin veriliyor..." -ForegroundColor Yellow
$null = icacls $projeYolu /grant "IIS_IUSRS:(OI)(CI)F" /T 2>&1
if ($LASTEXITCODE -eq 0) {
    Write-Host "Basarili: IIS_IUSRS izinleri verildi" -ForegroundColor Green
} else {
    Write-Host "Uyari: IIS_IUSRS izinleri verilirken sorun olustu" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "[3/4] IUSR kullanicisina izin veriliyor..." -ForegroundColor Yellow
$null = icacls $projeYolu /grant "IUSR:(OI)(CI)F" /T 2>&1
if ($LASTEXITCODE -eq 0) {
    Write-Host "Basarili: IUSR izinleri verildi" -ForegroundColor Green
} else {
    Write-Host "Uyari: IUSR izinleri verilirken sorun olustu" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "[4/4] Users grubuna izin veriliyor..." -ForegroundColor Yellow
$null = icacls $projeYolu /grant "Users:(OI)(CI)RX" /T 2>&1
Write-Host "Basarili: Users grubu izinleri verildi" -ForegroundColor Green

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "IZINLER DUZELTILDI!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Simdi yapmaniz gerekenler:" -ForegroundColor Cyan
Write-Host ""
Write-Host "1. Tarayicinizi tamamen kapatin" -ForegroundColor Yellow
Write-Host "2. Yeni bir tarayici penceresi acin" -ForegroundColor Yellow
Write-Host "3. Su adresi ziyaret edin: http://localhost:8080" -ForegroundColor Yellow
Write-Host ""
Write-Host "Eger hala sorun varsa IIS'i yeniden baslatin:" -ForegroundColor Cyan
Write-Host "services.msc -> World Wide Web Publishing Service" -ForegroundColor Gray
Write-Host ""
pause
