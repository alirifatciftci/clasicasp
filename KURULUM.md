# Klasik ASP Emlak Sitesi - Hızlı Kurulum Kılavuzu

## Adım 1: IIS (Internet Information Services) Kurulumu

### Yöntem 1: PowerShell ile Kurulum (Önerilen - Yönetici olarak çalıştırın)

1. **PowerShell'i Yönetici olarak açın:**

   - Windows tuşuna basın
   - "PowerShell" yazın
   - "Windows PowerShell" üzerine sağ tıklayın
   - "Yönetici olarak çalıştır" seçeneğini seçin

2. **Şu komutları sırayla çalıştırın:**

```powershell
# IIS ve gerekli bileşenleri yükle
Enable-WindowsOptionalFeature -Online -FeatureName IIS-WebServerRole -All
Enable-WindowsOptionalFeature -Online -FeatureName IIS-WebServer -All
Enable-WindowsOptionalFeature -Online -FeatureName IIS-CommonHttpFeatures -All
Enable-WindowsOptionalFeature -Online -FeatureName IIS-HttpErrors -All
Enable-WindowsOptionalFeature -Online -FeatureName IIS-ApplicationInit -All
Enable-WindowsOptionalFeature -Online -FeatureName IIS-ASPNET45 -All

# Klasik ASP desteğini ekle
Enable-WindowsOptionalFeature -Online -FeatureName IIS-ASP -All
```

3. **Kurulum tamamlandıktan sonra bilgisayarı yeniden başlatın** (genellikle gerekli değildir ama önerilir)

### Yöntem 2: Windows Özelliklerinden Kurulum

1. **Windows Özelliklerini açın:**

   - Windows + R tuşlarına basın
   - `appwiz.cpl` yazın ve Enter'a basın
   - Sol taraftan "Windows özelliklerini aç veya kapat" seçeneğine tıklayın

2. **IIS'i etkinleştirin:**

   - "Internet Information Services" kutusunu işaretleyin
   - Genişletin ve şunları işaretleyin:
     - ✅ World Wide Web Hizmetleri
       - ✅ Uygulama Geliştirme Özellikleri
         - ✅ ASP (önemli!)
         - ✅ .NET Extensibility (opsiyonel)
       - ✅ Web Yönetim Araçları
         - ✅ IIS Yönetim Konsolu

3. "Tamam" butonuna tıklayın ve kurulumun tamamlanmasını bekleyin

## Adım 2: Web Sitesini IIS'e Ekleme

### Yöntem 1: IIS Yöneticisi ile (Görsel Arayüz)

1. **IIS Yöneticisini açın:**

   - Windows + R tuşlarına basın
   - `inetmgr` yazın ve Enter'a basın

2. **Web Sitesi ekleyin:**
   - Sol panelde bilgisayar adınıza (üstteki node) sağ tıklayın
   - "Add Website" (Web Sitesi Ekle) seçeneğine tıklayın
3. **Site ayarlarını yapın:**
   - **Site name:** `EmlakSite` (istediğiniz ismi verebilirsiniz)
   - **Application pool:** `DefaultAppPool` veya `EmlakSite` (otomatik oluşturulur)
   - **Physical path:** `C:\Users\aliri\klasikasp` (projenizin tam yolu)
   - **Binding:**
     - Type: `http`
     - IP Address: `All Unassigned`
     - Port: `8080` (80 portu kullanılıyorsa farklı bir port kullanın, örn: 8080, 8081, 8888)
     - Host name: boş bırakın
4. **"OK" butonuna tıklayın**

5. **Application Pool ayarlarını kontrol edin:**
   - Sol panelde "Application Pools" seçin
   - Site için oluşturulan pool'u bulun
   - Sağ tıklayıp "Basic Settings" seçin
   - ".NET CLR Version" için "No Managed Code" seçin (Klasik ASP için)
   - "OK" butonuna tıklayın

### Yöntem 2: PowerShell ile Site Ekleme (Yönetici olarak)

PowerShell'i yönetici olarak açın ve şu komutu çalıştırın:

```powershell
# Site oluştur
New-WebSite -Name "EmlakSite" -Port 8080 -PhysicalPath "C:\Users\aliri\klasikasp" -ApplicationPool "DefaultAppPool"

# Application Pool'u klasik ASP için ayarla
Set-ItemProperty "IIS:\AppPools\DefaultAppPool" -Name managedRuntimeVersion -Value ""

# Klasör izinlerini ayarla
icacls "C:\Users\aliri\klasikasp" /grant "IIS_IUSRS:(OI)(CI)F"
```

## Adım 3: Siteyi Tarayıcıda Açma

Kurulum tamamlandıktan sonra:

1. **Tarayıcınızı açın** (Google Chrome, Edge, Firefox vb.)

2. **Adres çubuğuna şu adresi yazın:**

```
http://localhost:8080
```

veya 80 portu kullandıysanız:

```
http://localhost
```

3. **Site açılmalı!** 🎉

## Sorun Giderme

### Site açılmıyor - "Sayfa görüntülenemiyor" hatası

1. **IIS'in çalıştığından emin olun:**

   - Windows + R → `services.msc` → "World Wide Web Publishing Service" servisinin "Çalışıyor" olduğunu kontrol edin

2. **Port kontrolü:**

   - Başka bir port deneyin (8081, 8888 vb.)
   - IIS Yöneticisinde sitenin bağlantı ayarlarını kontrol edin

3. **Klasör izinleri:**
   - Proje klasörüne sağ tıklayın → Özellikler → Güvenlik
   - "IIS_IUSRS" kullanıcısının "Okuma ve çalıştırma" iznine sahip olduğundan emin olun

### ASP sayfaları çalışmıyor - HTML olarak görünüyor

1. **ASP handler'ının aktif olduğundan emin olun:**

   - IIS Yöneticisinde sitenizi seçin
   - "Handler Mappings" (İşleyici Eşlemeleri) çift tıklayın
   - "\*.asp" için "ASPClassic" handler'ının olduğunu kontrol edin

2. **IIS-ASP özelliğinin yüklü olduğundan emin olun:**
   - PowerShell'de (yönetici olarak):
   ```powershell
   Get-WindowsOptionalFeature -Online | Where-Object {$_.FeatureName -like "*IIS-ASP*"}
   ```
   - State'in "Enabled" olduğunu kontrol edin

### Görseller görünmüyor

1. **images klasörünün var olduğundan emin olun**
2. **Static Content özelliğinin aktif olduğundan emin olun:**
   - IIS Yöneticisinde → bilgisayar adı → "World Wide Web Services" → "Common HTTP Features" → "Static Content" işaretli olmalı

### "403 Forbidden" hatası

1. **Klasör izinlerini kontrol edin:**
   - Proje klasörüne sağ tıklayın → Özellikler → Güvenlik
   - "IIS_IUSRS" ve "IUSR" kullanıcılarına "Okuma ve çalıştırma" izni verin

## Hızlı Test

Kurulumun çalıştığını test etmek için:

1. Tarayıcıda: `http://localhost:8080/default.asp` adresini açın
2. Ana sayfaya yönlendirme yapmalı

Veya doğrudan: `http://localhost:8080/index.asp`

## İpuçları

- Siteyi çalıştırmak için IIS servisinin sürekli çalışır durumda olması gerekir
- Kodlarda değişiklik yaptığınızda genellikle sayfayı yenilemek yeterlidir (Yeniden başlatma gerekmez)
- Port numarasını değiştirmek isterseniz IIS Yöneticisinden "Bindings" bölümünden değiştirebilirsiniz

## Yardım

Sorun yaşarsanız:

1. IIS Yöneticisindeki hata loglarını kontrol edin
2. Windows Event Viewer'da uygulama loglarını kontrol edin
3. Tarayıcının geliştirici araçlarını açın (F12) ve hataları kontrol edin
