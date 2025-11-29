# Klasik ASP Emlak Satış Sitesi

Klasik ASP (VBScript) kullanılarak geliştirilmiş, veritabanı olmadan çalışan örnek emlak satış web sitesi.

## Özellikler

- ✅ Ana sayfa ile emlak listesi
- ✅ Emlak detay sayfası
- ✅ İletişim formu
- ✅ Modern ve responsive tasarım
- ✅ Veritabanı kullanmadan örnek verilerle çalışır

## Dosya Yapısı

```
klasikasp/
├── index.asp          # Ana sayfa - emlak listesi
├── detay.asp          # Emlak detay sayfası
├── iletisim.asp       # İletişim formu
├── default.asp        # IIS için varsayılan sayfa
├── config.asp         # Site ayarları
├── header.asp         # Sayfa başlığı (include)
├── footer.asp         # Sayfa alt bilgisi (include)
├── style.css          # CSS stilleri
└── images/            # Görsel dosyaları klasörü
    └── placeholder.jpg
```

## Kurulum

### 1. IIS (Internet Information Services) Kurulumu

**Windows'ta IIS kurulumu:**

1. Windows özelliklerini açın:
   - Windows + R tuşlarına basın
   - `appwiz.cpl` yazın ve Enter'a basın
   - "Windows özelliklerini aç veya kapat" seçeneğini tıklayın

2. IIS'i etkinleştirin:
   - "Internet Information Services" seçeneğini işaretleyin
   - "World Wide Web Hizmetleri" altında:
     - "Uygulama Geliştirme Özellikleri" → "ASP" işaretleyin
     - "ASP.NET" (opsiyonel) işaretleyin

3. "Tamam" butonuna tıklayın ve kurulumun tamamlanmasını bekleyin

### 2. IIS'de Web Sitesi Oluşturma

1. IIS Yöneticisini açın:
   - Windows + R tuşlarına basın
   - `inetmgr` yazın ve Enter'a basın

2. Yeni Web Sitesi ekleyin:
   - Sol panelde bilgisayar adınıza sağ tıklayın
   - "Add Website" (Web Sitesi Ekle) seçeneğini seçin
   - Site adı: `EmlakSite` (istediğiniz ismi verebilirsiniz)
   - Physical path: `C:\Users\aliri\klasikasp` (projenizin yolu)
   - Port: `80` (veya boş bir port numarası, örn: 8080)
   - "OK" butonuna tıklayın

3. ASP'yi etkinleştirin:
   - Oluşturduğunuz siteye sağ tıklayın
   - "Manage Application" → "Advanced Settings" seçin
   - Veya "Handler Mappings" bölümünden ASP handler'ının aktif olduğundan emin olun

### 3. Erişim

Tarayıcınızda şu adresi açın:
```
http://localhost
```
veya port belirttiyseniz:
```
http://localhost:8080
```

## Görsel Dosyaları

Site, görseller için `images/` klasöründeki dosyaları kullanır. Örnek görseller için:

- `images/ev1.jpg`
- `images/ev2.jpg`
- `images/ev3.jpg`
- `images/ev4.jpg`
- `images/ev5.jpg`
- `images/ev6.jpg`

Bu görselleri ekleyebilir veya placeholder görseller kullanabilirsiniz. Görsel bulunamazsa otomatik olarak placeholder gösterilecektir.

## Özelleştirme

### Emlak Verilerini Değiştirme

Emlak verileri `index.asp` ve `detay.asp` dosyalarında Dictionary nesneleri olarak tanımlanmıştır. Bu verileri değiştirerek yeni emlaklar ekleyebilir veya mevcut emlakları düzenleyebilirsiniz.

### Site Ayarları

`config.asp` dosyasından site adını ve URL'ini değiştirebilirsiniz.

### Stil Değişiklikleri

`style.css` dosyasından tüm görsel stilleri özelleştirebilirsiniz.

## Notlar

- Bu site örnek amaçlıdır ve veritabanı kullanmaz
- Gerçek bir uygulama için Access veya SQL Server veritabanı eklenebilir
- İletişim formu şu anda sadece mesajı gösterir, e-posta gönderme özelliği eklenebilir

## Sorun Giderme

### ASP Sayfaları Çalışmıyor

1. IIS'de ASP'nin etkin olduğundan emin olun
2. Handler Mappings'de `*.asp` için handler'ın olduğunu kontrol edin
3. Web sitesi klasörüne doğru izinlerin verildiğinden emin olun

### Görseller Görünmüyor

1. `images/` klasörünün mevcut olduğundan emin olun
2. Görsel dosyalarının doğru isimlerle kaydedildiğini kontrol edin
3. IIS'de Static Content özelliğinin etkin olduğundan emin olun

## Lisans

Bu proje örnek amaçlıdır ve serbestçe kullanılabilir.
