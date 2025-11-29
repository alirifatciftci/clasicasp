<!--#include file="header.asp"-->

<%
Dim emlakId
Dim emlak
Dim i
Dim bulundu

emlakId = Request.QueryString("id")

If emlakId = "" Then
    Response.Redirect("index.asp")
End If

' Emlak verilerini yeniden tanımla (normalde veritabanından çekilir)
Dim Emlaklar(5)

' Emlak 1
Set Emlaklar(0) = CreateObject("Scripting.Dictionary")
Emlaklar(0)("id") = 1
Emlaklar(0)("baslik") = "Modern Daire - İstanbul Kadıköy"
Emlaklar(0)("tip") = "Daire"
Emlaklar(0)("oda") = "3+1"
Emlaklar(0)("metrekare") = 120
Emlaklar(0)("fiyat") = 2500000
Emlaklar(0)("aciklama") = "Geleneksel mimariye sahip, veranda ve balkonlu, şık bahçeli daire. Merkezi konumda, denize yakın. Balkonlu, güney cepheli, güneş alan bir konumdadır. Otopark, güvenlik ve asansör bulunmaktadır."
Emlaklar(0)("resim") = "ev1.jpg"
Emlaklar(0)("adres") = "Kadıköy, İstanbul"
Emlaklar(0)("yas") = 5
Emlaklar(0)("kat") = "5/10"
Emlaklar(0)("isinma") = "Doğalgaz Kombi"
Emlaklar(0)("esyali") = "Eşyalı"

' Emlak 2
Set Emlaklar(1) = CreateObject("Scripting.Dictionary")
Emlaklar(1)("id") = 2
Emlaklar(1)("baslik") = "Lüks Villa - Antalya Kemer"
Emlaklar(1)("tip") = "Villa"
Emlaklar(1)("oda") = "5+2"
Emlaklar(1)("metrekare") = 350
Emlaklar(1)("fiyat") = 8500000
Emlaklar(1)("aciklama") = "Deniz manzaralı, havuzlu, bahçeli lüks villa. Geniş bahçesi, özel havuzu ve garajı bulunmaktadır. Yazlık olarak da kullanılabilir."
Emlaklar(1)("resim") = "ev2.jpg"
Emlaklar(1)("adres") = "Kemer, Antalya"
Emlaklar(1)("yas") = 3
Emlaklar(1)("kat") = "2 Kat"
Emlaklar(1)("isinma") = "Klima"
Emlaklar(1)("esyali") = "Eşyasız"

' Emlak 3
Set Emlaklar(2) = CreateObject("Scripting.Dictionary")
Emlaklar(2)("id") = 3
Emlaklar(2)("baslik") = "Şehir Merkezi Ofis - Ankara"
Emlaklar(2)("tip") = "Ofis"
Emlaklar(2)("oda") = "Açık Plan"
Emlaklar(2)("metrekare") = 200
Emlaklar(2)("fiyat") = 3200000
Emlaklar(2)("aciklama") = "Ticari amaçlı kullanıma uygun, şehir merkezinde ofis. Toplu ulaşıma yakın, çalışan dostu bir konumdadır."
Emlaklar(2)("resim") = "ev3.jpg"
Emlaklar(2)("adres") = "Çankaya, Ankara"
Emlaklar(2)("yas") = 10
Emlaklar(2)("kat") = "3/5"
Emlaklar(2)("isinma") = "Merkezi Sistem"
Emlaklar(2)("esyali") = "Eşyasız"

' Emlak 4
Set Emlaklar(3) = CreateObject("Scripting.Dictionary")
Emlaklar(3)("id") = 4
Emlaklar(3)("baslik") = "Geniş Bahçeli Müstakil - İzmir"
Emlaklar(3)("tip") = "Müstakil"
Emlaklar(3)("oda") = "4+1"
Emlaklar(3)("metrekare") = 280
Emlaklar(3)("fiyat") = 4500000
Emlaklar(3)("aciklama") = "Modern mimarili, geniş bahçeli, iki katlı müstakil ev. Garajlı, sıcak aydınlatmalı ve aileye uygun. Alacakaranlıkta sıcak ışıklandırması ile huzurlu bir atmosfer sunar."
Emlaklar(3)("resim") = "ev4.jpg"
Emlaklar(3)("adres") = "Bornova, İzmir"
Emlaklar(3)("yas") = 15
Emlaklar(3)("kat") = "2 Kat"
Emlaklar(3)("isinma") = "Doğalgaz Kombi"
Emlaklar(3)("esyali") = "Eşyalı"

' Emlak 5
Set Emlaklar(4) = CreateObject("Scripting.Dictionary")
Emlaklar(4)("id") = 5
Emlaklar(4)("baslik") = "Studio Daire - İstanbul Beşiktaş"
Emlaklar(4)("tip") = "Daire"
Emlaklar(4)("oda") = "Studio"
Emlaklar(4)("metrekare") = 45
Emlaklar(4)("fiyat") = 1800000
Emlaklar(4)("aciklama") = "Genç profesyonellere uygun, modern studio daire. Tüm günlük ihtiyaçlarınızı karşılayacak şekilde düzenlenmiştir."
Emlaklar(4)("resim") = "ev5.jpg"
Emlaklar(4)("adres") = "Beşiktaş, İstanbul"
Emlaklar(4)("yas") = 2
Emlaklar(4)("kat") = "8/15"
Emlaklar(4)("isinma") = "Kombi"
Emlaklar(4)("esyali") = "Eşyalı"

' Emlak 6
Set Emlaklar(5) = CreateObject("Scripting.Dictionary")
Emlaklar(5)("id") = 6
Emlaklar(5)("baslik") = "Lüks Penthouse - İstanbul Bebek"
Emlaklar(5)("tip") = "Daire"
Emlaklar(5)("oda") = "4+1"
Emlaklar(5)("metrekare") = 280
Emlaklar(5)("fiyat") = 12500000
Emlaklar(5)("aciklama") = "Bosphorus manzaralı, teraslı, lüks penthouse. Panoramik manzara ve özel terası ile benzersiz bir yaşam sunmaktadır."
Emlaklar(5)("resim") = "ev6.jpg"
Emlaklar(5)("adres") = "Bebek, İstanbul"
Emlaklar(5)("yas") = 1
Emlaklar(5)("kat") = "20/20"
Emlaklar(5)("isinma") = "Yerden Isıtma"
Emlaklar(5)("esyali") = "Eşyalı"

' Emlak bul
bulundu = False
For i = 0 To UBound(Emlaklar)
    If CStr(Emlaklar(i)("id")) = CStr(emlakId) Then
        Set emlak = Emlaklar(i)
        bulundu = True
        Exit For
    End If
Next

If Not bulundu Then
    Response.Redirect("index.asp")
End If
%>

<div class="emlak-detay">
    <div class="detay-geri">
        <a href="index.asp">&larr; Geri Dön</a>
    </div>
    
    <div class="detay-ust">
        <div class="detay-resim">
            <img src="images/<%=emlak("resim")%>" alt="<%=emlak("baslik")%>" onerror="this.style.display='none'; this.parentElement.innerHTML='<div style=\'padding:2rem; text-align:center; color:white;\'><h3>Görsel Yüklenemedi</h3><p>Görsel dosyası bulunamadı.</p></div>';">
        </div>
        <div class="detay-ozet">
            <h1><%=emlak("baslik")%></h1>
            <p class="detay-adres"><%=emlak("adres")%></p>
            <div class="detay-fiyat">
                <strong><%=FormatNumber(emlak("fiyat"), 0) & " ₺"%></strong>
            </div>
            
            <div class="detay-ozellikler-kart">
                <div class="ozellik-item">
                    <span class="ozellik-label">Tip</span>
                    <span class="ozellik-deger"><%=emlak("tip")%></span>
                </div>
                <div class="ozellik-item">
                    <span class="ozellik-label">Oda Sayısı</span>
                    <span class="ozellik-deger"><%=emlak("oda")%></span>
                </div>
                <div class="ozellik-item">
                    <span class="ozellik-label">Metrekare</span>
                    <span class="ozellik-deger"><%=emlak("metrekare")%> m²</span>
                </div>
                <div class="ozellik-item">
                    <span class="ozellik-label">Yaş</span>
                    <span class="ozellik-deger"><%=emlak("yas")%> Yıl</span>
                </div>
                <div class="ozellik-item">
                    <span class="ozellik-label">Kat</span>
                    <span class="ozellik-deger"><%=emlak("kat")%></span>
                </div>
                <div class="ozellik-item">
                    <span class="ozellik-label">Isınma</span>
                    <span class="ozellik-deger"><%=emlak("isinma")%></span>
                </div>
                <div class="ozellik-item">
                    <span class="ozellik-label">Eşya Durumu</span>
                    <span class="ozellik-deger"><%=emlak("esyali")%></span>
                </div>
            </div>
        </div>
    </div>
    
    <div class="detay-alt">
        <div class="detay-aciklama">
            <h2>Detaylı Açıklama</h2>
            <p><%=emlak("aciklama")%></p>
        </div>
        
        <div class="iletisim-kutusu">
            <h3>İletişime Geçin</h3>
            <p>Bu emlak hakkında daha fazla bilgi almak için bizimle iletişime geçin.</p>
            <a href="iletisim.asp?emlak=<%=emlak("id")%>" class="btn-iletisim">İletişim Formu</a>
        </div>
    </div>
</div>

<!--#include file="footer.asp"-->
