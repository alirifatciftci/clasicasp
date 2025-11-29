# Klasik ASP Emlak Sitesi - Otomatik Kurulum Scripti
# Yönetici olarak çalıştırın!

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Klasik ASP Emlak Sitesi Kurulum Scripti" -ForegroundColor Cyan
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

$projeYolu = "C:\Users\aliri\klasikasp"
$siteAdi = "EmlakSite"
$port = 8080

Write-Host "[1/5] IIS ve gerekli bileşenlerin kontrol edilmesi..." -ForegroundColor Yellow

# IIS kurulu mu kontrol et
$iisFeature = Get-WindowsOptionalFeature -Online -FeatureName IIS-WebServerRole -ErrorAction SilentlyContinue
if ($iisFeature.State -ne "Enabled") {
    Write-Host "IIS bulunamadı. Kurulum başlatılıyor..." -ForegroundColor Yellow
    
    # IIS ve gerekli bileşenleri yükle
    Write-Host "IIS kuruluyor... (bu biraz zaman alabilir)" -ForegroundColor Yellow
    Enable-WindowsOptionalFeature -Online -FeatureName IIS-WebServerRole -All -NoRestart | Out-Null
    Enable-WindowsOptionalFeature -Online -FeatureName IIS-WebServer -All -NoRestart | Out-Null
    Enable-WindowsOptionalFeature -Online -FeatureName IIS-CommonHttpFeatures -All -NoRestart | Out-Null
    Enable-WindowsOptionalFeature -Online -FeatureName IIS-HttpErrors -All -NoRestart | Out-Null
    Enable-WindowsOptionalFeature -Online -FeatureName IIS-ApplicationInit -All -NoRestart | Out-Null
    
    Write-Host "Klasik ASP desteği ekleniyor..." -ForegroundColor Yellow
    Enable-WindowsOptionalFeature -Online -FeatureName IIS-ASP -All -NoRestart | Out-Null
    
    Write-Host "IIS başarıyla kuruldu!" -ForegroundColor Green
} else {
    Write-Host "IIS zaten kurulu." -ForegroundColor Green
}

Write-Host ""
Write-Host "[2/5] Web sitesi oluşturuluyor..." -ForegroundColor Yellow

# Mevcut site var mı kontrol et
Import-Module WebAdministration -ErrorAction SilentlyContinue
$existingSite = Get-Website -Name $siteAdi -ErrorAction SilentlyContinue

if ($existingSite) {
    Write-Host "Site zaten mevcut. Siliniyor..." -ForegroundColor Yellow
    Remove-WebSite -Name $siteAdi
}

# Yeni site oluştur
try {
    New-WebSite -Name $siteAdi -Port $port -PhysicalPath $projeYolu -ApplicationPool "DefaultAppPool" -ErrorAction Stop | Out-Null
    Write-Host "Site başarıyla oluşturuldu!" -ForegroundColor Green
} catch {
    Write-Host "Site oluşturulurken hata oluştu: $_" -ForegroundColor Red
    pause
    exit
}

Write-Host ""
Write-Host "[3/5] Application Pool ayarları yapılıyor..." -ForegroundColor Yellow

# Application Pool'u klasik ASP için ayarla
try {
    Set-ItemProperty "IIS:\AppPools\DefaultAppPool" -Name managedRuntimeVersion -Value "" -ErrorAction Stop | Out-Null
    Write-Host "Application Pool ayarlandı!" -ForegroundColor Green
} catch {
    Write-Host "Application Pool ayarlanırken uyarı: $_" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "[4/5] Klasör izinleri ayarlanıyor..." -ForegroundColor Yellow

# Klasör izinlerini ayarla
try {
    $acl = Get-Acl $projeYolu
    $permission = "IIS_IUSRS","ReadAndExecute","ContainerInherit,ObjectInherit","None","Allow"
    $accessRule = New-Object System.Security.AccessControl.FileSystemAccessRule $permission
    $acl.SetAccessRule($accessRule)
    Set-Acl $projeYolu $acl
    Write-Host "Klasör izinleri ayarlandı!" -ForegroundColor Green
} catch {
    Write-Host "Klasör izinleri ayarlanırken uyarı: $_" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "[5/5] IIS servisinin başlatılması..." -ForegroundColor Yellow

# IIS servisini başlat
$service = Get-Service -Name "W3SVC" -ErrorAction SilentlyContinue
if ($service) {
    if ($service.Status -ne "Running") {
        Start-Service -Name "W3SVC"
        Write-Host "IIS servisi başlatıldı!" -ForegroundColor Green
    } else {
        Write-Host "IIS servisi zaten çalışıyor." -ForegroundColor Green
    }
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "KURULUM TAMAMLANDI!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Siteyi açmak için tarayıcınızda şu adresi ziyaret edin:" -ForegroundColor Cyan
Write-Host "http://localhost:$port" -ForegroundColor White -BackgroundColor DarkBlue
Write-Host ""
Write-Host "veya doğrudan:" -ForegroundColor Cyan
Write-Host "http://localhost:$port/index.asp" -ForegroundColor White -BackgroundColor DarkBlue
Write-Host ""
Write-Host "NOT: Eğer site açılmazsa, tarayıcıyı birkaç saniye bekleyip tekrar deneyin." -ForegroundColor Yellow
Write-Host ""

# Tarayıcıyı otomatik açmak ister misiniz?
$ac = Read-Host "Tarayıcıyı otomatik açmak ister misiniz? (E/H)"
if ($ac -eq "E" -or $ac -eq "e") {
    Start-Process "http://localhost:$port"
}

Write-Host ""
Write-Host "Kurulum scripti tamamlandı. Herhangi bir tuşa basarak çıkabilirsiniz." -ForegroundColor Gray
pause
