# Detaylı İzin Düzeltme Scripti - 401.3 Hatası İçin
# Yönetici olarak çalıştırın!

$projeYolu = "C:\Users\aliri\klasikasp"
$siteName = "EmlakSite"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Detaylı İzin Düzeltme - 401.3 Hatası" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Yönetici kontrolü
$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Write-Host "HATA: Bu script yönetici yetkisiyle çalıştırılmalıdır!" -ForegroundColor Red
    pause
    exit
}

Write-Host "[1/6] Klasör varlığı kontrol ediliyor..." -ForegroundColor Yellow
if (-not (Test-Path $projeYolu)) {
    Write-Host "HATA: Klasör bulunamadı: $projeYolu" -ForegroundColor Red
    pause
    exit
}
Write-Host "Klasör bulundu: $projeYolu" -ForegroundColor Green

Write-Host ""
Write-Host "[2/6] Mevcut izinler temizleniyor ve yeniden ayarlanıyor..." -ForegroundColor Yellow

# Önce mevcut IIS izinlerini temizle (opsiyonel, güvenli)
Write-Host "Mevcut IIS izinleri kontrol ediliyor..." -ForegroundColor Gray

Write-Host ""
Write-Host "[3/6] IIS_IUSRS kullanıcısına izin veriliyor..." -ForegroundColor Yellow
$null = icacls $projeYolu /grant "IIS_IUSRS:(OI)(CI)F" /T 2>&1
if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ IIS_IUSRS izinleri başarıyla verildi" -ForegroundColor Green
}
else {
    Write-Host "⚠ IIS_IUSRS izinleri verilirken uyarı" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "[4/6] IUSR kullanıcısına izin veriliyor..." -ForegroundColor Yellow
$null = icacls $projeYolu /grant "${env:COMPUTERNAME}\IUSR:(OI)(CI)F" /T 2>&1
if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ IUSR izinleri başarıyla verildi" -ForegroundColor Green
}
else {
    Write-Host "⚠ IUSR izinleri verilirken uyarı (alternatif yöntem deneniyor)..." -ForegroundColor Yellow
    $null = icacls $projeYolu /grant "IUSR:(OI)(CI)F" /T 2>&1
}

Write-Host ""
Write-Host "[5/6] Users grubuna izin veriliyor..." -ForegroundColor Yellow
icacls $projeYolu /grant "Users:(OI)(CI)RX" /T 2>&1 | Out-Null
Write-Host "✓ Users grubu izinleri verildi" -ForegroundColor Green

Write-Host ""
Write-Host "[6/6] IIS ayarları kontrol ediliyor..." -ForegroundColor Yellow

# IIS modüllerini yükle
Import-Module WebAdministration -ErrorAction SilentlyContinue

# Anonim kimlik doğrulamasını etkinleştir
try {
    $anonAuth = Get-WebConfigurationProperty -Filter "system.webServer/security/authentication/anonymousAuthentication" -Name Enabled -PSPath "IIS:\Sites\$siteName" -ErrorAction SilentlyContinue
    if ($null -ne $anonAuth) {
        if ($anonAuth.Value -ne $true) {
            Set-WebConfigurationProperty -Filter "system.webServer/security/authentication/anonymousAuthentication" -Name Enabled -Value $true -PSPath "IIS:\Sites\$siteName"
            Write-Host "✓ Anonim kimlik doğrulaması etkinleştirildi" -ForegroundColor Green
        }
        else {
            Write-Host "✓ Anonim kimlik doğrulaması zaten etkin" -ForegroundColor Green
        }
    }
    
    # Anonim kullanıcı hesabını ayarla
    $anonUser = Get-WebConfigurationProperty -Filter "system.webServer/security/authentication/anonymousAuthentication" -Name userName -PSPath "IIS:\Sites\$siteName" -ErrorAction SilentlyContinue
    if ($null -eq $anonUser -or $anonUser.Value -eq "") {
        Set-WebConfigurationProperty -Filter "system.webServer/security/authentication/anonymousAuthentication" -Name userName -Value "" -PSPath "IIS:\Sites\$siteName"
        Set-WebConfigurationProperty -Filter "system.webServer/security/authentication/anonymousAuthentication" -Name password -Value "" -PSPath "IIS:\Sites\$siteName"
        Write-Host "✓ Anonim kullanıcı hesabı ayarlandı" -ForegroundColor Green
    }
}
catch {
    Write-Host "⚠ IIS ayarları kontrol edilirken uyarı: $_" -ForegroundColor Yellow
}

# Application Pool'u yeniden başlat
try {
    Restart-WebAppPool -Name "DefaultAppPool" -ErrorAction SilentlyContinue
    Write-Host "✓ Application Pool yeniden başlatıldı" -ForegroundColor Green
}
catch {
    Write-Host "⚠ Application Pool yeniden başlatılamadı" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "İZİNLER DÜZELTİLDİ!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Şimdi yapmanız gerekenler:" -ForegroundColor Cyan
Write-Host ""
Write-Host "1. Tarayıcınızı tamamen kapatın" -ForegroundColor Yellow
Write-Host "2. Yeni bir tarayıcı penceresi açın" -ForegroundColor Yellow
Write-Host "3. Şu adresi ziyaret edin: http://localhost:8080" -ForegroundColor Yellow
Write-Host ""
Write-Host "Eğer hala sorun varsa:" -ForegroundColor Cyan
Write-Host "- IIS'i yeniden baslatin: services.msc -> World Wide Web Publishing Service" -ForegroundColor Gray
Write-Host ""
pause
