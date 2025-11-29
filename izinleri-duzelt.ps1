# IIS Klasör İzinlerini Düzeltme Scripti
# Yönetici olarak çalıştırın!

$projeYolu = "C:\Users\aliri\klasikasp"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "IIS Klasör İzinlerini Düzeltme" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Yönetici kontrolü
$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Write-Host "HATA: Bu script yönetici yetkisiyle çalıştırılmalıdır!" -ForegroundColor Red
    Write-Host "PowerShell'i sağ tıklayıp 'Yönetici olarak çalıştır' seçeneğini kullanın." -ForegroundColor Yellow
    pause
    exit
}

if (-not (Test-Path $projeYolu)) {
    Write-Host "HATA: Klasör bulunamadı: $projeYolu" -ForegroundColor Red
    pause
    exit
}

Write-Host "[1/3] Mevcut izinler kontrol ediliyor..." -ForegroundColor Yellow

# Klasör izinlerini ayarla
Write-Host "[2/3] IIS kullanıcılarına izin veriliyor..." -ForegroundColor Yellow

try {
    # icacls komutu ile izinleri ayarla
    $null = icacls $projeYolu /grant "IIS_IUSRS:(OI)(CI)RX" /T
    Write-Host "IIS_IUSRS izinleri verildi." -ForegroundColor Green
    
    $null = icacls $projeYolu /grant "IUSR:(OI)(CI)RX" /T
    Write-Host "IUSR izinleri verildi." -ForegroundColor Green
    
    # Ayrıca Network Service'e de izin verelim (bazı durumlarda gerekli)
    $null = icacls $projeYolu /grant "Users:(OI)(CI)RX" /T
    Write-Host "Users grubu izinleri verildi." -ForegroundColor Green
    
}
catch {
    Write-Host "İzinler ayarlanırken hata: $_" -ForegroundColor Red
}

Write-Host ""
Write-Host "[3/3] Anonim kimlik doğrulaması kontrol ediliyor..." -ForegroundColor Yellow

# IIS'de anonim kimlik doğrulamasını etkinleştir
try {
    Import-Module WebAdministration -ErrorAction SilentlyContinue
    $siteName = "EmlakSite"
    $site = Get-WebSite -Name $siteName -ErrorAction SilentlyContinue
    
    if ($site) {
        $anonAuth = Get-WebConfigurationProperty -Filter "system.webServer/security/authentication/anonymousAuthentication" -Name Enabled -Location $siteName -ErrorAction SilentlyContinue
        if ($anonAuth.Value -ne $true) {
            Set-WebConfigurationProperty -Filter "system.webServer/security/authentication/anonymousAuthentication" -Name Enabled -Value $true -Location $siteName
            Write-Host "Anonim kimlik doğrulaması etkinleştirildi." -ForegroundColor Green
        }
        else {
            Write-Host "Anonim kimlik doğrulaması zaten etkin." -ForegroundColor Green
        }
    }
}
catch {
    Write-Host "Anonim kimlik doğrulaması ayarlanırken uyarı: $_" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "İZİNLER DÜZELTİLDİ!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Şimdi tarayıcınızda tekrar deneyin:" -ForegroundColor Cyan
Write-Host "http://localhost:8080" -ForegroundColor White -BackgroundColor DarkBlue
Write-Host ""
Write-Host "Eğer hala sorun varsa IIS'i yeniden başlatmayı deneyin." -ForegroundColor Yellow
Write-Host ""
pause
