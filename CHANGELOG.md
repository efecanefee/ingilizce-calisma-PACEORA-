# Değişiklik günlüğü

## 1.4.3

### Değişen
- **Kız arkadaşın adı Pia:** Paci'nin adı Pia oldu. Türkçe ekler yeni ada
  uyar (Pia'nın, Pia'ya, Pia'yla, Pia'da). Daha önce Paci'yi seçenlerin
  seçimi korunur.

### Düzeltilen
- "Pace'li" gibi sahiplik ekleri yanlışlıkla "-yli" diye yazılabiliyordu.

## 1.4.2

### Yeni
- **Paci, Pace'in kız versiyonu:** İsim adımında "Çalışma arkadaşın" seçimi.
  Yazılan isimden kız/erkek tahmini yapılır ve seçim önceden işaretlenir (tahmin
  tamamen cihazda, hiçbir yere gönderilmez); elle seçilince tahmin karışmaz.
  Ayarlar > Görünüm'den sonradan değiştirilebilir.
- Paci seçiliyse: varsayılan vurgu gül rengi (kullanıcının seçtiği renk
  korunur), Paci'nin ruh hâli görselleri, 20 pozu ve rozeti, açılış animasyonunda
  Paci rozeti, pembe şimşekli kutlama afişi.
- Konuşma balonları, tanıtım turu, dolap, bildirim ve erişilebilirlik
  metinlerinde ad seçilen arkadaşa göre değişir; Türkçe ekler uyumlanır
  (Pace'in → Paci'nin, Pace'e → Paci'ye).
- **Avatar kategorileri:** Hayvanlar, Yüzler, Spor, Araçlar, Yiyecek ve Doğa
  sekmeleri; 16 avatar 76'ya çıktı.
- **Her telefonda aynı emojiler:** Uygulamadaki emojiler küçük bir gömülü
  emoji yazı tipiyle (Noto Color Emoji alt kümesi, ~230 KB) çizilir.
  Yeni emoji eklenince `tool/emoji_font.py` ile yeniden üretilir.
- **Tepki emojileri:** Doğru cevapta 🎉 ✨ 💪, yanlışta 🤔 💡 gibi kısa
  süre beliren bir emoji; seviye, rozet ve seri kutlamalarında alttan
  yükselen emojiler. "Animasyonları azalt" açıkken gösterilmez.
- Boş ekran ve bildirim metinlerine emojiler.
- **Emoji dili:** Her anlam için tek emoji (`Emojis`) ve tek çizim kuralı
  (`AppEmoji`: sabit boyut ölçeği, yazı büyütmede taşmaz, süs emojileri
  ekran okuyucuda atlanır).
- **Avatar araması:** Türkçe adla arama (kedi, araba, pizza…) ve son
  seçilen avatarlar.
- **Ayarlar > Görünüm > Tepki emojileri:** Kapalı / Az (yalnızca
  kutlamalar) / Normal.

## 1.4.1

### Yeni
- **Kelime kutusu:** Çeviride ipucundan eklenen kelimenin üstü çizilir; "Geri al"
  son eklenen kelimeyi yazıdan çıkarır.
- **Kelime Rallisi seviyene göre:** 8 seviye için 480 kelime. Seviyenin bütün
  kelimeleri, bir alt seviyeden biraz pekiştirme ve destenden birkaç kart gelir;
  oyun yalnız o günkü derse bağlı değil. Karıştırılan kelime desteye eklenir.
- **Yeni sesler:** Daha tok ve sıcak, marimba tınılı cevap, bitiş, rozet ve
  seviye sesleri. Bildirimlerin de kendi sesi var.

### Düzeltilen
- Rallide yeni çift her zaman az önce boşalan iki yere geliyor, okumadan
  eşleştirilebiliyordu. Yeni çiftler artık üçer üçer ve karışık yerlere gelir.
- Rallide kutucuğa sığmayan cümleler ve soru metinleri çıkabiliyordu.

## 1.4.0

1.3 için planlanan değişiklikler ayrıca yayımlanmadı; bu sürümde birlikte geldi.

### Yeni
- **Program başladığın günden başlar:** Haftalar ilk günden itibaren 7 günlük
  bloklar; önceki günler "kaçırıldı" sayılmaz. Mevcut kullanıcıların haftası
  kaymaz.
- **Aylık takvim:** Çalışılan günler, puana göre ton ve ay özeti. Güne dokununca
  dersi tekrar çözme, kaçırılan günü telafi etme ya da konuyu değiştirme.
- **Pace tanıtım turu:** İlk kurulumda 5 sekmeyi gezdirir; Ayarlar > Hakkında'dan
  yeniden izlenir. Pace'in 20 yeni pozu ve hareketli kutlama.
- **Türkçe yardım:** Derslerde, hikayede, sohbette, konuşmada, yazmada ve
  kartlarda "Türkçesi" düğmesi. Hikayenin tamamı Türkçe okunabilir.
- **Çeviri ipuçları:** Cümlenin başı verilir; istenirse kelime kutusu açılır.
- **Yazma pratiği:** Yapay zeka hataları işaretler ve Türkçe açıklar.
- **Seviye atlama sınavı:** 10 soru, 7 doğruyla bir üst seviye.
- **Yeni seviye testi:** 20 soru; dilbilgisi, kelime, okuma ve dinleme.
- **Akıllı tekrar:** Yanlış yapılan ifadeler 1, 3 ve 7 gün sonra derse döner.
- **Vaktim az:** O güne özel 5 dakikalık ders. Yarının dersi önceden hazırlanır.
- **Arama:** Kelimeler, hata defteri ve program konuları.
- **Bildirimler:** Haftalık rapor, günün kelimesi ve önerilen hatırlatma saati.
- **Android ana ekran widget'ı:** Seri ve günün kelimesi.
- **Konuşma:** Yanlış kelimeye dokununca okunur; zorlanılan kelimeler listesi.

### Değişen
- **Anahtarsız yapay zeka:** Firebase AI Logic üzerinden çalışır; kendi Gemini
  anahtarın isteğe bağlı (Ayarlar > Gelişmiş).
- **Pratik sekmesi** ayrıldı; ana ekran ve Pratik kartları sadeleşti.
- **Ayarlar** kategori kartlarına ayrıldı, simgeler nötr renkte.
- **Günlük süreler** 5, 15, 30 ve 60 dakika. Koyu tema varsayılan.
- iOS için en düşük sürüm 15.
- **Seviye testi** cevaplara göre ilerler; zorlanan kişiye üst düzey soru gelmez.
- **Kart aralıkları** nota göre ayrışır: bugün, 1, 3 ya da 5 gün.
- **Günlük bildirimler** ilk açılışta izin istenip açılır.
- **İlerleme** kutuları ve haftalık skor çubukları ayrıntı açar.

### Düzeltilen
- Sesler telefon titreşimdeyken duyulmuyordu; ders bitişi, rozet ve seviye
  sesleri eklendi. Yavaş okuma gerçekten yavaşladı.
- Bitiş, rozet ve seviye sesleri üst üste biniyordu; artık önemli olan çalar.
- Hikaye, sohbet, konuşma, seviye testi, sınav, tekrar ve telafi dersi sessiz
  bitiyordu. Raporla seviye atlama da artık kutlanır.
- Doğru/yanlış sesleri diğerlerinden çok kısıktı.
- Verileri sıfırlayınca yazma XP'si kalıyordu; yedek geri yüklenince ses ayarı
  yeniden açılışa kadar uygulanmıyordu.
- Ana ekran widget'ı yüklenmiyordu.
- AI sohbet anlamadığı mesajda sahneye devam ediyordu.
- Telafi dersi hazırlanamayınca bugünü tamamlayabiliyordu.
- "Tekrar" denen kart bir sonraki notta haftalarca ileri gidebiliyordu.

## 1.2.0

### Yeni
- **Yeni logo ve maskot Pace:** Lime halka içinde Pace rozeti ve PACEORA
  kelime markası. Android, iOS, web ve Windows ikonları yenilendi; Android 8+
  için uyarlanabilir ikon, Android 12+ için sistem açılış ekranı eklendi.
- **Pace:** Koşu, kutlama, çalışma ve şaşkın pozları. Ana ekranda serinin
  durumuna göre poz değiştirir; dokununca dolabı açılır.
- **Vurgu rengi:** Ayarlar > Görünüm'de 6 vurgu rengi. Grafit zemin ve
  açık/koyu mod korunur.
- **Pace'in dolabı:** Harcanabilir XP ile 6 forma; satın almadan önce onay,
  sonra kutlama.
- **A2 ve C1 seviyeleri:** Başlangıç ve ileri seviye kullanıcılar için yeni
  kademeler; yedek haftalık program ve seviye önizlemeleriyle.
- **Kısa seviye testi:** Onboarding'de 16 soru. Her seferinde havuzdan karışık
  sorular, sonunda yanlışların incelemesi, yarıda çıkarken onay.
- **Seviye önizlemesi:** Seviye seçildikten sonra odak konuları ve isteğe bağlı
  4 soruluk kontrol; sonuca göre alt/üst seviye önerisi.
- **"Bu hafta" kutucukları:** Ana ekranda dokunulabilir gün kutucukları; günün
  konusunu açar.
- **Seri hedefleri:** Seri rozetinde dönen alev çerçevesi ve hedef barı;
  3, 7, 14, 30, 50, 100, 200, 365 güne ulaşınca kutlama.
- **Yedekleme:** Ayarlar > Verilerim'den tüm ilerlemeyi dosyaya aktarma ve
  yedekten geri yükleme.
- **Hazır dersler:** Gemini'ye ulaşılamadığında 24 konuluk yerleşik ders
  havuzundan çalışma; A2, B1, B2 ve C1 için programdaki konuyla aynı ders.
- **Süre seçenekleri:** 5, 10, 15, 20, 30, 45 ve 60 dakika, açıklamalarıyla.
  30, 45 ve 60 dakikada ders de uzar (daha çok kelime ve alıştırma).
- **Animasyonlu açılış:** Sistem açılış ekranının devamı; rozetin çevresinde
  dönen hale, üstte harf harf beliren PACEORA, solarak uygulamaya geçiş.
  Karşılama ekranındaki logo da hareketli.
- **Doğru/yanlış sesleri:** Derslerde, eşleştirmede ve seviye testinde kısa
  sesler; telefon sessizdeyse çalmaz. Ayarlar > Ses efektleri ile kapatılır.
- **Seviye testinde renkli geri bildirim:** Seçilen cevap yeşil/kırmızı,
  doğru seçenek işaretlenir.
- **Pace'in konuşma balonu:** Güne, seriye ve saate göre kısa mesajlar.
- **Kişisel hatırlatma:** Bildirim metni seriye göre değişir; o gün
  çalışıldıysa hatırlatma gelmez.
- **Geri bildirim:** Ayarlar > Geri bildirim gönder; hata kaydı isteğe bağlı.
- **Mağaza puanlama isteği:** 7 günlük seride bir kez.

### Gizlilik ve güvenlik
- Gemini API anahtarı cihazın güvenli kasasında (Keystore/Keychain) saklanır.
- Kullanıcının adı Gemini'ye hiçbir zaman gönderilmez.
- Ayarlar > Gizlilik metni düzeltildi; ayrıntılı açıklama ve
  `docs/gizlilik-politikasi.md`.
- Dağıtım derlemesi anahtarsız (`surum: paylasim`) ya da kişisel (anahtarlı)
  seçilebilir; AAB ve kod gizleme.
- Android: kesin alarm izni kaldırıldı, yedekleme kuralları eklendi.
  iOS: gizlilik bildirimi (PrivacyInfo.xcprivacy).

### Değişti
- Ayarlar'da seviye, seviye testi çözülmeden değiştirilemez.
- Yüklenemeyen ekranlarda teknik hata yerine anlaşılır mesaj ve Tekrar dene.
- Uygulama dikey yöne kilitli; iOS'ta yalnız iPhone.
- Inter yazı tipi uygulamayla birlikte gelir (çevrimdışı da aynı görünüm).
- Android 14+ öngörülü geri hareketi.
- Açık modda Program başlık kartı ve ders sonu XP rozeti daha okunaklı.
- Vurgu renkleri tema uzantısından okunur; renk değişince her ekran anında
  güncellenir.

### Erişilebilirlik ve performans
- "Animasyonları azalt" açıksa Pace, seri çerçevesi, parıltı ve alev durur;
  açılış animasyonu kısalır.
- Dokunma alanları en az 48 dp, düğmelerde etiket, kontrast iyileştirmeleri.
- Cihazda İngilizce ses yoksa sesli okumanın nasıl açılacağı anlatılır.
- Pace görselleri 1x/2x/3x çözünürlükte ve açılışta önbelleğe alınır.
- Ekran okuyucu Pace'in pozunu ve gün kutucuklarının durumunu okur.

### Düzeltildi
- Verileri sıfırla, forma dolabını ve seviye testi kaydını da temizler.

### Geliştirme
- PR'larda analiz, testler, kapsam özeti ve Android derlemesi
  (`kontrol.yml`); emülatörde uçtan uca test (`entegrasyon.yml`, elle).
- Genel hata yakalama ve cihazda tutulan hata kaydı.
- Veritabanı göç altyapısı ve şema dökümü; tarihe bağlı kodda `clock`.
- Ek lint kuralları; golden, erişilebilirlik, gizlilik ve ayarlar testleri
  (304 test).
- Mağaza materyalleri: `docs/magaza/` (metinler, veri güvenliği, ekran
  görüntüleri, öne çıkan görsel).
- PR ve konu şablonları, dependabot.
