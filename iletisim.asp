<!--#include file="header.asp"-->

<%
Dim mesaj
Dim isim, email, telefon, mesajMetni
Dim gonderildi

gonderildi = False

If Request.Form("gonder") = "1" Then
    isim = Trim(Request.Form("isim"))
    email = Trim(Request.Form("email"))
    telefon = Trim(Request.Form("telefon"))
    mesajMetni = Trim(Request.Form("mesaj"))
    
    If isim <> "" And email <> "" And mesajMetni <> "" Then
        ' Normalde burada e-posta gönderilir veya veritabanına kaydedilir
        gonderildi = True
        mesaj = "Mesajınız başarıyla gönderildi! En kısa sürede size dönüş yapacağız."
    Else
        mesaj = "Lütfen tüm zorunlu alanları doldurun."
    End If
End If

Dim emlakId
emlakId = Request.QueryString("emlak")
%>

<div class="iletisim-sayfasi">
    <h1>İletişim</h1>
    
    <%If mesaj <> "" Then%>
    <div class="mesaj <%=IIf(gonderildi, "mesaj-basarili", "mesaj-hata")%>">
        <%=mesaj%>
    </div>
    <%End If%>
    
    <div class="iletisim-icerik">
        <div class="iletisim-formu">
            <h2>Bize Ulaşın</h2>
            <form method="post" action="iletisim.asp">
                <input type="hidden" name="gonder" value="1">
                
                <div class="form-grup">
                    <label for="isim">Adınız Soyadınız *</label>
                    <input type="text" id="isim" name="isim" required 
                           value="<%=Server.HTMLEncode(Request.Form("isim"))%>">
                </div>
                
                <div class="form-grup">
                    <label for="email">E-posta Adresiniz *</label>
                    <input type="email" id="email" name="email" required
                           value="<%=Server.HTMLEncode(Request.Form("email"))%>">
                </div>
                
                <div class="form-grup">
                    <label for="telefon">Telefon Numaranız</label>
                    <input type="tel" id="telefon" name="telefon"
                           value="<%=Server.HTMLEncode(Request.Form("telefon"))%>">
                </div>
                
                <div class="form-grup">
                    <label for="mesaj">Mesajınız *</label>
                    <textarea id="mesaj" name="mesaj" rows="5" required><%=Server.HTMLEncode(Request.Form("mesaj"))%></textarea>
                </div>
                
                <button type="submit" class="btn-gonder">Gönder</button>
            </form>
        </div>
        
        <div class="iletisim-bilgileri">
            <h2>İletişim Bilgileri</h2>
            <div class="bilgi-item">
                <strong>Adres:</strong>
                <p>İstanbul, Türkiye</p>
            </div>
            <div class="bilgi-item">
                <strong>Telefon:</strong>
                <p>+90 (212) 123 45 67</p>
            </div>
            <div class="bilgi-item">
                <strong>E-posta:</strong>
                <p>info@emlaksatis.com</p>
            </div>
            <div class="bilgi-item">
                <strong>Çalışma Saatleri:</strong>
                <p>Pazartesi - Cuma: 09:00 - 18:00<br>
                Cumartesi: 10:00 - 16:00</p>
            </div>
        </div>
    </div>
</div>

<!--#include file="footer.asp"-->
