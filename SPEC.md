# FitizBaby — SPEC 1.12

BLP211 Mobil Programlama · İlk sürüm 10.12.2026 · Son işlev değişikliği 27.12.2026

## 1. Uygulamanın özeti

FitizBaby, benzer ürünlerin içeriklerini ve besin değerlerini karşılaştıran bir Android uygulamasıdır. Kullanıcı etikette beyan edilen koruyucuları görür, daha az katkı eşleşen ürünü bulur ve günlük öğünlerini takip eder.

## 2. Kapsam

### 2.1 Zorunlu özellikler

- Ürün fotoğrafını listede, detayda, benzer seçeneklerde ve karşılaştırmada görme.
- Ürün adına göre arama ve kategori, marka veya protein miktarına göre filtreleme.
- 100 g veya 100 ml için yedi temel besin değerini görme ve 2–4 ürünü karşılaştırma.
- Kişisel ürün eklerken yedi değeri de girme. Lif ve trans yağı yalnızca etikette belirtilmişse gösterme.
- Favorilere ürün ekleme, favori listesini görüntüleme ve ürünü listeden çıkarma.
- Öğünlere miktar girme, günlük kalori ve makroları görme, asistanda anahtar kelimeyle ürün arama.
- Web hesabıyla giriş yapma, kayıtlı favorilere ve öğünlere erişme. Yeni hesap için e-posta kodunu doğrulama.
- Koruyucuları ad ve E koduyla görme, ürünleri farklı katkı sayısına göre sıralama ve karşılaştırma.
- Her hazır ürün için aynı grupta en az beş farklı seçenek sunma ve istenmeyen etiket bildirimlerini filtreleme.

### 2.2 Vakit kalırsa

Asistanın doğal dilde soruları yanıtlaması için yapay zekâ desteği eklenebilir. Mevcut asistan katalogda anahtar kelime arar.

### 2.3 Kapsam dışı

Alkol ve tütün ürünleri kataloğa alınmaz. Sipariş, ödeme, teslimat, barkod tarama, fotoğraftan otomatik etiket okuma ve harici sağlık uygulamalarından veya akıllı saatlerden veri aktarma kapsam dışıdır. Ürüne ambalaj fotoğrafı eklemek, etiketi otomatik okumaz.

## 3. Ekranlar ve akış

| Ekran | Üzerinde ne var? | Buradan nereye gidilir? |
| --- | --- | --- |
| Giriş | E-posta, parola, Türkçe tuşlar, Giriş yap, Kaydol ve hata mesajları | Başarılı girişte ana sayfa. Kaydol ile tarayıcı. |
| Kayıt | Ad, e-posta, parola, parola tekrarı ve altı haneli kod | Doğrulamadan sonra uygulamaya dönülür ve giriş yapılır. |
| Ana sayfa | Web menüsü, tanıtım bölümleri ve altta Mobil katalog düğmesi | Web sayfaları veya Flutter kataloğu. |
| Mobil katalog | Arama, filtreler, katkı sıralaması ve koruyucu uyarıları | Detay, karşılaştırma, favoriler, öğünler ve asistan. Geri ile web ekranı. |
| Ürün detayı | Etiket analizi, içindekiler, referans miktarı ve besin değerleri | Benzerlerini karşılaştır, favorilere veya öğüne ekle. |
| Karşılaştırma | 2–4 ürünün katkıları, koruyucuları ve besin değerleri | Kataloğa dön. |
| Favoriler | Kaydedilen ürünler ve listeden çıkarma işlemi | Ürün detayı veya katalog. |
| Öğünler | Tarih, öğün türü, ürün, miktar ve günlük toplamlar | Ürün seçmek için katalog. |
| Beslenme asistanı | Anahtar kelime ve eşleşen ürünler | Ürün detayı veya katalog. |

**Temel akış** · Giriş → Ana sayfa → Mobil katalog → Ürün detayı → Öğünler. Detaya ürün kimliği, karşılaştırmaya seçilen ürünlerin kimlikleri aktarılır.

## 4. Kullanıcı senaryoları

1. Kullanıcı mevcut hesabıyla giriş yapar. Hesabı yoksa Kaydol ile tarayıcıyı açar, e-posta koduyla kaydını tamamlar ve uygulamaya döner.
2. Ana sayfadan Mobil katalog seçeneğini açar. Bir ürün adı yazar ve kategori seçerek sonuçları daraltır.
3. Ürünün detayını açar ve besin değerlerinin hangi miktar için verildiğini kontrol eder.
4. Katalogdan iki ürün seçer. Karşılaştırma ekranında her iki ürünün değerlerini ve birimlerini yan yana görür.
5. Ürünü favorilerine ekler. Favoriler listesini açarak kaydı kontrol eder ve isterse çıkarır.
6. Öğün türünü ve miktarı seçip ürünü kaydeder. Aynı tarihin kalori ve makro toplamlarını kontrol eder.
7. Beslenme asistanına ürün adını yazar ve bulduğu ürünün detayını açar.
8. Kullanıcı lavaş arar. İki markanın içerik listelerini açar, koruyucuları ve eşleşen katkı sayılarını karşılaştırır.
9. Kullanıcı ketçap detayında benzerlerini açar. Alternatifleri inceler, içlerinden seçim yapar ve hangi üründe koruyucu beyanı olduğunu kontrol eder.

## 5. Veri

| Bilgi | Alanları |
| --- | --- |
| Ürün | Kimlik, ad, marka, kategori, ürün grubu, görsel, referans miktar ve birim, kalori, protein, karbonhidrat, şeker, yağ, doymuş yağ ve tuz. Varsa lif ve trans yağ. |
| Etiket | İçindekiler, kaynak, tanınan maddeler, işlevleri, E kodları, içerik uyarıları ve sıralamaya uygunluk |
| Hesap | Kullanıcı kimliği, ad, e-posta ve doğrulama durumu |
| Favori | Kullanıcı kimliği ve ürün kimliği |
| Öğün kaydı | Kayıt ve kullanıcı kimliği, tarih, öğün türü, ürün kimliği, miktar, birim ve kayıt anındaki etiket değerleri |

Katalog, favoriler ve öğünler FitizBaby API’sinden gelir. Favoriler ve öğünler kullanıcı hesabına bağlı olarak sunucuda saklanır. Web tarayıcısındaki misafir kayıtları hesap verilerinden ayrıdır.

## 6. Kısıtlar ve kurallar

- Uygulama Flutter ile geliştirilir. Hedef cihazlar Android emülatörü ve gerçek Android telefondur.
- Flutter tarafında API iletişimi için http, Türkçe arayüz için Flutter SDK içindeki flutter_localizations kullanılır. Android WebView oturum açılmış siteyi gösterir.
- Uygulama giriş ekranıyla başlar. Kayıt tarayıcıda yapılır. Hesap ekranları için geçerli oturum gerekir.
- Değişken ve sınıf adları İngilizcedir. Ürünlerin ölçüleri korunur. Gram ile mililitre birbirine dönüştürülmez.
- Aynı katkının adı ve kodu tek eşleşmedir. Eşleşme sayısından miktar, doğallık veya sağlık puanı çıkarılmaz.
- Katalogda 18 kategori ve 69 grupta 500 ürün vardır. Benzer sayısına seçili ürün ve kişisel kayıtlar dahil edilmez. Aynı markanın farklı ürünleri grupta yer alabilir. Her hazır ürünün fotoğrafı ve Android paketinde küçük önizlemesi bulunur.

## 7. Kabul ölçütleri

| No | Özellik | Adım | Beklenen sonuç |
| --- | --- | --- | --- |
| K1 | Hesap ve sunucu | Kayıtlı favorisi ve öğünü olan hesapla giriş yap. Mobil katalogdan Favoriler ve Öğünler ekranlarını aç. | Önce ana sayfa açılır. Webdeki favori ve seçilen tarihteki öğün ilgili ekranlarda görünür. |
| K2 | Giriş kontrolü | Uygulamayı aç ve yanlış parola gir. | Hata görünür. Ana sayfa ve katalog açılmaz. |
| K3 | Arama ve filtre | Ürün adını ara ve kategorisini seç. | Sonuçlar hem ada hem kategoriye uyar. |
| K4 | Ürün detayı | Katalogda bir ürüne dokun. | Doğru ürünün adı, 100 g veya 100 ml referansı ve besin değerleri görünür. |
| K5 | Karşılaştırma | Mobil katalogda önce tek ürünle dene. İkinci ürünü ekleyip karşılaştır. | Tek ürünle karşılaştırma açılmaz. İki ürün kendi birimleriyle yan yana görünür. En çok dört ürün seçilebilir. |
| K6 | Favoriler | Bir ürünü favorilere ekle, listeyi aç ve ürünü çıkar. | Ürün önce listede görünür, çıkarılınca kaybolur. |
| K7 | Öğün takibi | 100 g referanslı üründen 100 g kaydet. | Günün kalori, protein, karbonhidrat ve yağ toplamları etiketteki değerler kadar artar. |
| K8 | Asistan | Bir ürün adını yaz ve çıkan sonuca dokun. | Eşleşen ürünün detayı açılır. |
| K9 | Yeni hesap | Kaydol ile yeni adres gir. Önce hatalı, sonra geçerli kodla dene. | Geçerli kod olmadan hesap açılmaz. Doğrulamadan sonra aynı bilgilerle giriş yapılır. |
| K10 | Tekil kayıt | Kayıtlı adresi büyük harflerle ve çevresinde boşluklarla tekrar dene. | Kayıtlı adres uyarısı çıkar. Yeni kod gönderilmez ve ikinci hesap açılmaz. |
| K11 | Türkçe giriş | E-postada imlecin bulunduğu yere @ ekle. Parolada ğ ve İ yaz. | İşaret doğru yere eklenir. Türkçe harfler korunur ve küçük ekranda alanlara erişilir. |
| K12 | Dar ekran | Ana sayfayı kaydır. Web karşılaştırmasında iki, sonra dört ürün seç. | Görseller yazıyı örtmez. İki ürün yan yana, dört ürün alt alta okunur. İçerik ve alerjenler ekrana sığar. |
| K13 | Koruyucu | Potasyum sorbat ve E202 yazan bir etiketi aç. | Madde bir kez görünür. “Koruyucu içermez” beyanı uyarı üretmez. |
| K14 | Katkı farkı | UNO Geleneksel ile Aly Tam Buğdaylı lavaşı karşılaştır. | UNO’da 11, Aly’de 8 farklı katkı eşleşir. İkisinde de iki koruyucu görünür. |
| K15 | Eksik etiket | Kaynaksız veya kişisel bir ürünle karşılaştır. | Mevcut eşleşmeler gösterilir. Eksik veriden üstünlük sonucu çıkarılmaz. |
| K16 | Benzer ürünler | Ketçap detayını aç. Katalogdaki tüm grupların kimliklerini denetle. | Her ürüne aynı gruptan en az beş farklı alternatif çıkar. Ürün kendini önermez. |
| K17 | Etiket uyarıları | Kafein, tatlandırıcı ve un işlem maddesi olarak sülfit içeren örnekleri incele. | İlgili işaretler görünür. Un işlem maddesi koruyucu sayılmaz. |
| K18 | Filtre ve seçim | Koruyucu filtresini aç. Flutter’da detaydan üç alternatif seç. | Koruyucu beyanlı ve belirsiz etiketler sonuçtan çıkar. İlk ürünle birlikte en çok dört ürün karşılaştırılır. |
| K19 | Tam tablo | Katalogdaki her ürünün miktarını, değerlerini ve kaynağını denetle. | 500 ürünün her birinde yedi değer ve besin kaynağı vardır. |
| K20 | Sıfır ve eksik | Doritos Nacho ile Teksüt Lor’un değerlerini incele. | Cipste trans yağ 0 g görünür. Beyan olmayan lora sıfır atanmaz. |
| K21 | Ürün ekleme | Yeni üründe tuzu boş bırak. Ardından etiketteki değeri gir. | Eksik ürün kaydedilmez. Etiketteki sıfır kabul edilir. |
| K22 | Fotoğraflar | 500 görseli aç. Lavaş ara, detaya gir ve benzer iki ürünü seç. | Her ürünün önizlemesi ve fotoğrafı açılır. Görseller oranını korur. |

## 8. Açık sorular ve varsayımlar

- Android uygulaması web ve API için aynı HTTPS adresini kullanır. Demo için internet ve yeni kayıtta erişilebilir bir e-posta kutusu gerekir. Ücretsiz sunucunun ilk açılışı gecikebilir.
- Gerçek Android telefonda büyütülmüş yazıyla giriş, katalog ve aynı hesabın web verileriyle eşleşmesi ayrıca kontrol edilecektir.

## 9. Değişiklik günlüğü

Tarih sütunu ilgili değişikliğin tarihini gösterir. Sürüm numaraları, mobil uygulamayı ve kullandığı web hizmetini birlikte kapsar. Bağlantılar ilgili kod değişikliğini açar.

| Sürüm | Tarih | Ne değişti? | Neden? |
| --- | --- | --- | --- |
| 1.0 | 10.12.2026 | İlk sürümde beş zorunlu özellik, yedi kullanıcı senaryosu ve K1–K8 kabul ölçütleri tanımlandı. | Mobil uygulamanın kapsamı ve teslimde sınanacak davranışlar belirlensin. |
| 1.1 | 24.12.2026 | Web sitesi, kayıt sayfası ve katalog API’si aynı HTTPS adresinde yayımlandı. Render ve Neon bağlandı. [Web · 6a8d572](https://github.com/huseyin-akkaya/FitizBaby/commit/6a8d572733da474c5d0db1cdf6b14383e7da63d0) | Dersi değerlendiren kişi kendi bilgisayarında sunucu veya veritabanı kurmadan demoyu açabilsin. |
| 1.2 | 24.12.2026 | Android’de web hesabıyla giriş ve tarayıcıda kayıt eklendi. Flutter kataloğu, filtreler, detay, karşılaştırma, favoriler, öğünler ve asistan K1–K8 ile eşleştirildi. Small Phone düzeni korundu. [Mobil · dc75d60](https://github.com/huseyin-akkaya/FitizBaby-Mobile/commit/dc75d60667888eb052bf6ad04049fec99d20a69b) | Aynı hesabın webdeki verilerine telefondan erişilsin. Ders kapsamındaki ekranlar küçük telefonda da kullanılabilsin. |
| 1.3 | 25.12.2026 | Yeni kayıtlarda Neon Auth ile altı haneli kod zorunlu oldu. Web formuna @ ve Türkçe harf tuşları, aramaya Türkçe karakter desteği eklendi. [Web · 41c6061](https://github.com/huseyin-akkaya/FitizBaby/commit/41c60613bb00566285d4be593ceae14ca4f1d19d) | E-posta kutusuna erişim doğrulansın. Klavye düzeni kayıt ve aramayı engellemesin. |
| 1.4 | 25.12.2026 | FitizBaby demo adresi Neon’da tanımlandı. Sunucu doğrulama isteklerine sitenin Origin bilgisini ekledi. [Web · 06ee5bd](https://github.com/huseyin-akkaya/FitizBaby/commit/06ee5bdcb990ab6ebf678ef95665650c2744fdef) | Neon, kaynak adresi eksik olan kod isteklerini reddediyordu. |
| 1.5 | 25.12.2026 | Android giriş ekranı, logo ve Türkçe tuşlar yenilendi. Web arayüzü aynı oturumla açıldı. Mobil katalog geçişi, ürün görselleri ve fotoğraf seçici eklendi. [Mobil · 0f95ca9](https://github.com/huseyin-akkaya/FitizBaby-Mobile/commit/0f95ca93a553df461e4376d96f9d8eff06ea7cfb) | Giriş görseli kesilmesin. Kullanıcı web özelliklerine ve Flutter ekranlarına tekrar giriş yapmadan ulaşabilsin. |
| 1.6 | 25.12.2026 | Kayıtlı e-posta kontrolü kod isteme ve kayıt adımlarına eklendi. Eşzamanlı isteklerde tek kayıt korunuyor. [Web · 8e49ed4](https://github.com/huseyin-akkaya/FitizBaby/commit/8e49ed4ff8ffa2202442e73da0222677bd673450) | Mevcut kullanıcıya gereksiz kod gönderilmesin. Aynı adresle ikinci bir hesap açılmasın. |
| 1.7 | 25.12.2026 | Android’de girişten sonra ürün listesi yerine üye ana sayfası açılmaya başladı. K1 ve uygulama akışı bu geçişi kapsıyor. [Mobil · 5b4e7e6](https://github.com/huseyin-akkaya/FitizBaby-Mobile/commit/5b4e7e6a45c8ab470aa5cd785600883ab8af9ee3) | Kullanıcı önce ana menüyü görsün ve gitmek istediği bölümü seçsin. |
| 1.8 | 25.12.2026 | Dar ekranda ana sayfa görselleri ve Filiz içerikle kayıyor. Web karşılaştırmasında iki ürün yan yana, üç veya dört ürün alt alta gösteriliyor. İçerik ve alerjen satırları da düzenlendi. [Web · b7fb942](https://github.com/huseyin-akkaya/FitizBaby/commit/b7fb942bdbed7d9db96aeffa9c63db2d9587a6a8) | Sabit panel metni örtmesin. Ürün adları, değerleri ve birimleri yatay kaydırma gerektirmeden okunabilsin. |
| 1.9 | 26.12.2026 | Web ve Flutter’a etiket analizi, koruyucu uyarısı ve katkı sıralaması eklendi. K13–K15 iki lavaş örneğini ve eksik verileri kapsar. [Web · 25f5a6d](https://github.com/huseyin-akkaya/FitizBaby/commit/25f5a6df5ef2f089d0561cf3bc06407abd8c1e09) [Mobil · 16b348b](https://github.com/huseyin-akkaya/FitizBaby-Mobile/commit/16b348b2ae7f366a81c25998ef738d3262f53cfb) | Kullanıcı benzer ürünlerde hangi katkıların bildirildiğini görsün ve daha az katkı eşleşen seçeneği bulabilsin. |
| 1.10 | 26.12.2026 | 500 ürün ve 69 grup için benzer ürünler, etiket filtreleri ve hızlı karşılaştırma eklendi. K16–K18 tanımlandı. [Web · fd64e60](https://github.com/huseyin-akkaya/FitizBaby/commit/fd64e6010b399a19664e76ecc2acfc0ba105f250) [Mobil · 4b5de0e](https://github.com/huseyin-akkaya/FitizBaby-Mobile/commit/4b5de0ee620362c3871b57533d2b0c2f9c9f7903) | Her üründe en az beş alternatife ulaşmak ve içerik tercihine göre seçim yapmak. |
| 1.11 | 27.12.2026 | 83 üründe besin tablosu tamamlandı. 27 ürün yerine tam etiketli 27 ürün eklendi. K19–K21 tanımlandı. [Web · bb784b8](https://github.com/huseyin-akkaya/FitizBaby/commit/bb784b85f32358bf920cc830d1aa3dd0133bfb7f) [Mobil · 093f1f0](https://github.com/huseyin-akkaya/FitizBaby-Mobile/commit/093f1f0f8c783859c2736e8d469fa99b2ea8ce25) | Yedi değeri eksiksiz karşılaştırmak ve beyan edilmeyen lif ya da trans yağı sıfır saymamak. |
| 1.12 | 27.12.2026 | 477 çizim yerini ürün fotoğrafına bıraktı. 500 önizleme Android paketine eklendi. K22 tanımlandı. [Web · df2c497](https://github.com/huseyin-akkaya/FitizBaby/commit/df2c4975ef76ed644eb064f37e1f0b1504a3fa2d) [Mobil · 6434fe4](https://github.com/huseyin-akkaya/FitizBaby-Mobile/commit/6434fe4a5bb4a0249abf8d0e9f5ab1f77add83f7) | Benzer paketleri ayırt etmek ve mobil listede görsel indirme süresini azaltmak. |
