<!--#include file="header.asp"-->

<%
' Örnek emlak verileri (veritabanı yerine)
Dim Emlaklar(5)
Dim i

' Emlak 1
Set Emlaklar(0) = CreateObject("Scripting.Dictionary")
Emlaklar(0)("id") = 1
Emlaklar(0)("baslik") = "Modern Daire - İstanbul Kadıköy"
Emlaklar(0)("tip") = "Daire"
Emlaklar(0)("oda") = "3+1"
Emlaklar(0)("metrekare") = 120
Emlaklar(0)("fiyat") = 2500000
Emlaklar(0)("aciklama") = "Geleneksel mimariye sahip, veranda ve balkonlu, şık bahçeli daire. Merkezi konumda, denize yakın."
Emlaklar(0)("resim") = "ev1.jpg"
Emlaklar(0)("adres") = "Kadıköy, İstanbul"
Emlaklar(0)("yas") = 5

' Emlak 2
Set Emlaklar(1) = CreateObject("Scripting.Dictionary")
Emlaklar(1)("id") = 2
Emlaklar(1)("baslik") = "Lüks Villa - Antalya Kemer"
Emlaklar(1)("tip") = "Villa"
Emlaklar(1)("oda") = "5+2"
Emlaklar(1)("metrekare") = 350
Emlaklar(1)("fiyat") = 8500000
Emlaklar(1)("aciklama") = "Deniz manzaralı, havuzlu, bahçeli lüks villa."
Emlaklar(1)("resim") = "ev2.jpg"
Emlaklar(1)("adres") = "Kemer, Antalya"
Emlaklar(1)("yas") = 3

' Emlak 3
Set Emlaklar(2) = CreateObject("Scripting.Dictionary")
Emlaklar(2)("id") = 3
Emlaklar(2)("baslik") = "Şehir Merkezi Ofis - Ankara"
Emlaklar(2)("tip") = "Ofis"
Emlaklar(2)("oda") = "Açık Plan"
Emlaklar(2)("metrekare") = 200
Emlaklar(2)("fiyat") = 3200000
Emlaklar(2)("aciklama") = "Ticari amaçlı kullanıma uygun, şehir merkezinde ofis."
Emlaklar(2)("resim") = "ev3.jpg"
Emlaklar(2)("adres") = "Çankaya, Ankara"
Emlaklar(2)("yas") = 10

' Emlak 4
Set Emlaklar(3) = CreateObject("Scripting.Dictionary")
Emlaklar(3)("id") = 4
Emlaklar(3)("baslik") = "Geniş Bahçeli Müstakil - İzmir"
Emlaklar(3)("tip") = "Müstakil"
Emlaklar(3)("oda") = "4+1"
Emlaklar(3)("metrekare") = 280
Emlaklar(3)("fiyat") = 4500000
Emlaklar(3)("aciklama") = "Modern mimarili, geniş bahçeli, iki katlı müstakil ev. Garajlı, sıcak aydınlatmalı ve aileye uygun."
Emlaklar(3)("resim") = "ev4.jpg"
Emlaklar(3)("adres") = "Bornova, İzmir"
Emlaklar(3)("yas") = 15

' Emlak 5
Set Emlaklar(4) = CreateObject("Scripting.Dictionary")
Emlaklar(4)("id") = 5
Emlaklar(4)("baslik") = "Studio Daire - İstanbul Beşiktaş"
Emlaklar(4)("tip") = "Daire"
Emlaklar(4)("oda") = "Studio"
Emlaklar(4)("metrekare") = 45
Emlaklar(4)("fiyat") = 1800000
Emlaklar(4)("aciklama") = "Genç profesyonellere uygun, modern studio daire."
Emlaklar(4)("resim") = "ev5.jpg"
Emlaklar(4)("adres") = "Beşiktaş, İstanbul"
Emlaklar(4)("yas") = 2

' Emlak 6
Set Emlaklar(5) = CreateObject("Scripting.Dictionary")
Emlaklar(5)("id") = 6
Emlaklar(5)("baslik") = "Lüks Penthouse - İstanbul Bebek"
Emlaklar(5)("tip") = "Daire"
Emlaklar(5)("oda") = "4+1"
Emlaklar(5)("metrekare") = 280
Emlaklar(5)("fiyat") = 12500000
Emlaklar(5)("aciklama") = "Bosphorus manzaralı, teraslı, lüks penthouse."
Emlaklar(5)("resim") = "ev6.jpg"
Emlaklar(5)("adres") = "Bebek, İstanbul"
Emlaklar(5)("yas") = 1
%>

<div class="hero">
    <h1>Hayalinizdeki Evi Bulun</h1>
    <p>Binlerce emlak seçeneği arasından size en uygun olanı keşfedin</p>
</div>

<div class="emlak-listesi">
    <h2>Öne Çıkan Emlaklar</h2>
    <div class="emlak-grid">
        <%
        For i = 0 To UBound(Emlaklar)
            Dim emlak
            Set emlak = Emlaklar(i)
        %>
        <div class="emlak-kart" data-emlak-id="<%=emlak("id")%>">
            <div class="emlak-resim">
                <img src="images/<%=emlak("resim")%>" alt="<%=emlak("baslik")%>" onerror="this.onerror=null; var kart=this.closest('.emlak-kart'); if(kart) kart.style.display='none';">
                <span class="emlak-tip"><%=emlak("tip")%></span>
            </div>
            <div class="emlak-icerik">
                <h3><%=emlak("baslik")%></h3>
                <p class="emlak-adres"><%=emlak("adres")%></p>
                <div class="emlak-ozellikler">
                    <span><strong><%=emlak("oda")%></strong></span>
                    <span><strong><%=emlak("metrekare")%> m²</strong></span>
                    <span><strong><%=emlak("yas")%> Yaş</strong></span>
                </div>
                <div class="emlak-fiyat">
                    <strong><%=FormatNumber(emlak("fiyat"), 0) & " ₺"%></strong>
                </div>
                <a href="detay.asp?id=<%=emlak("id")%>" class="btn-detay">Detayları Gör</a>
            </div>
        </div>
        <%
        Next
        %>
    </div>
</div>

<script>
// Görsel yüklenemeyen kartları gizle
document.addEventListener('DOMContentLoaded', function() {
    var kartlar = document.querySelectorAll('.emlak-kart');
    kartlar.forEach(function(kart) {
        var img = kart.querySelector('.emlak-resim img');
        if (img) {
            // Görsel yüklenemezse kartı gizle
            img.addEventListener('error', function() {
                this.closest('.emlak-kart').style.display = 'none';
            });
            
            // Görsel yüklendiyse kontrol et
            if (img.complete && img.naturalHeight === 0) {
                kart.style.display = 'none';
            }
        }
    });
});
</script>

<!--#include file="footer.asp"-->