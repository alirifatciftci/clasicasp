# Görselleri Nasıl Ekleyeceğiniz

Gönderdiğiniz 2 görseli emlak sitesine eklemek için aşağıdaki adımları izleyin:

## 📸 Gönderdiğiniz Görseller

1. **Modern Banliyö Evi** (alacakaranlıkta, sıcak ışıklar)

   - Bu görsel **ev4.jpg** olarak kaydedilecek
   - **Emlak:** Geniş Bahçeli Müstakil - İzmir

2. **Geleneksel Beyaz Ahşap Ev** (veranda ve balkonlu)
   - Bu görsel **ev1.jpg** olarak kaydedilecek
   - **Emlak:** Modern Daire - İstanbul Kadıköy

## 📁 Görselleri Ekleme Adımları

### Yöntem 1: Dosya Gezgini ile (En Kolay)

1. **Görsellerinizi hazırlayın**

   - İki görseli bilgisayarınızda bulun
   - İsimlerini değiştirin:
     - Modern banliyö evi → `ev4.jpg`
     - Beyaz ahşap ev → `ev1.jpg`

2. **images klasörüne kopyalayın**

   - Dosya Gezgini'ni açın
   - `C:\Users\aliri\klasikasp\images` klasörüne gidin
   - Görselleri bu klasöre kopyalayın/yapıştırın

3. **Dosya isimlerini kontrol edin**
   - `ev1.jpg` ve `ev4.jpg` olarak kaydedildiğinden emin olun
   - JPG veya PNG formatında olmalı

### Yöntem 2: Komut Satırı ile

1. **Görselleri hazırlayın ve isimlerini değiştirin**

2. **Komut İstemi veya PowerShell'de:**
   ```cmd
   copy "C:\Yol\Görsel1.jpg" "C:\Users\aliri\klasikasp\images\ev1.jpg"
   copy "C:\Yol\Görsel2.jpg" "C:\Users\aliri\klasikasp\images\ev4.jpg"
   ```

## ✅ Kontrol

Görseller eklendikten sonra:

1. **Tarayıcınızda siteyi açın:** `http://localhost:8080`
2. **Ana sayfada görseller görünmeli:**

   - İlk emlak kartında (Modern Daire - Kadıköy) → Beyaz ahşap ev
   - Dördüncü emlak kartında (Müstakil - İzmir) → Modern banliyö evi

3. **Eğer görseller görünmüyorsa:**
   - Dosya isimlerinin doğru olduğundan emin olun (`ev1.jpg`, `ev4.jpg`)
   - Dosyaların `images` klasöründe olduğunu kontrol edin
   - Tarayıcıyı yenileyin (Ctrl+F5)

## 🎨 Görsel Boyutları

- **Önerilen boyut:** 800x600 piksel veya daha büyük
- **Format:** JPG veya PNG
- **Dosya boyutu:** 500 KB'dan küçük olması önerilir (daha hızlı yükleme için)

## 📝 Not

- Görseller eklendikten sonra sayfayı yenilemeniz yeterlidir
- Görseller otomatik olarak yüklenir ve gösterilir
- Diğer evler için (ev2.jpg, ev3.jpg, ev5.jpg, ev6.jpg) görseller eklemediyseniz, site placeholder gösterecektir

## 🔧 Sorun Giderme

**Görseller görünmüyor:**

- IIS'de Static Content özelliğinin aktif olduğundan emin olun
- Dosya izinlerini kontrol edin (images klasörüne okuma izni olmalı)
- Tarayıcı konsolunu açın (F12) ve hataları kontrol edin

**Görseller çok yavaş yükleniyor:**

- Görselleri optimize edin (boyut küçültme)
- JPG formatı PNG'den daha hızlıdır

---

**Hazır! Görselleri ekledikten sonra siteniz tamamen hazır olacak! 🎉**
