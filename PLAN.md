# FitizBaby uygulama planı

[SPEC 1.19](SPEC.md) işlevleri ve kabul ölçütlerini tanımlar. Bu plan, kodun nasıl çalıştığını ve demoda hangi davranışların sınanacağını açıklar.

## 1. Giriş ve hesap sınırı

- [main.dart](lib/main.dart) Türkçe giriş ekranını açar. [login.dart](lib/screens/login.dart) e-posta ve parolayı alır. [Türkçe tuşlar](lib/widgets/turkish_input.dart) imleç konumuna karakter ekler.
- [Kaydol](lib/registration.dart) yalnızca kayıt sayfasının adresini Android tarayıcısına gönderir. Sunucu, e-postanın başındaki ve sonundaki boşlukları kaldırır ve adresi küçük harfe çevirir. Kayıtlı adreslerde kod göndermeden uyarı verir. Yeni hesap için Neon Auth kodu doğrulanır. Kullanıcı uygulamaya dönerek giriş yapar.
- [WebHome](lib/screens/web_home.dart) başarılı Android girişinde [FitizSite](android/app/src/main/kotlin/com/fitizbaby/fitizbaby_mobile/FitizSite.kt) üzerinden oturumu WebView’a aktarır. Site kök adresinde üye ana sayfası açılır. **Mobil katalog** düğmesi ürün ve favorileri yükleyip Flutter ekranına geçer. Yerel API denemesinde web adresi boşsa doğrudan Flutter kataloğu açılır.
- [account.dart](lib/account.dart) HTTP isteklerini yönetir. Giriş yanıtındaki oturum çerezi bellekte kalır. İsteklerdeki hesap kimliği, sunucunun oturumla ilişkili kullanıcıyı kontrol etmesini sağlar. Yetki süresi dolarsa giriş ekranına dönülür.
- Çıkışta sunucudan oturumun sonlandırılması istenir. Flutter parolayı kalıcı olarak saklamaz. WebView kapatıldığında oturum çerezi temizlenir.

## 2. Katalog ve ekran geçişleri

- Genel ve kişisel ürünler ayrı isteklerle alınır. [Product](lib/models/product.dart) sayısal ve kişisel ürün kimliklerini metin olarak temsil eder. Hazır katalogda yedi temel değer ve kaynak zorunludur. Lif ve trans yağ yalnızca beyan edilmişse görünür. Eski kişisel kayıtlar korunur.
- [Katalog](lib/screens/products_screen.dart) arama, kategori, marka ve protein koşullarını birlikte uygular. Protein filtresi referans miktar başına en az 10 g eşiğini kullanır. Asistan aynı katalogda anahtar kelime arar.
- [Detay ve karşılaştırma](lib/screens/product_detail_screen.dart) ürünleri kimliklerinden bulur. Seçim kümesi yinelenen kimlikleri önler. İki seçimden önce düğme etkinleşmez. Dört seçimden sonra yeni seçim engellenir. Karşılaştırma her sütunda ürünün kendi referans birimini gösterir.
- Flutter karşılaştırma tablosu yatay kaydırılabilir. Web karşılaştırmasında dar ekranlarda iki ürün yan yana, üç veya dört ürün besin başlığı altında alt alta yer alır. Ana sayfadaki görseller açıklama metniyle birlikte kayar.

### Benzer ürünler

API her hazır ürün için family alanını gönderir. Mobil katalog grup, ürün ve marka adını tarar. [Seçim paneli](lib/widgets/catalog_picker.dart) mevcut ürüne en fazla üç alternatif ekler. Aynı referanstaki ürünler tercih edilir. Beşten az seçenek varsa gruptaki diğer ölçüler de görünür. Katkı ve uyarı filtreleri kişisel veya eksik etiketleri uygun kabul etmez.

### Etiket analizi

[Ortak analiz](https://github.com/huseyin-akkaya/FitizBaby/blob/fd64e6010b399a19664e76ecc2acfc0ba105f250/src/utils/labelReview.js) yalnızca içindekiler metnini tarar. API, ürünle birlikte labelReview alanını döndürür. Flutter [etiket kartı](lib/widgets/label_panel.dart) bu sonuçları gösterir. Eski bir API sonuç göndermediğinde analiz mevcut değil uyarısı çıkar.

[Etiket okuyucu](https://github.com/huseyin-akkaya/FitizBaby/blob/83340178cc2852135d2d53b8ebc7a8cf1462d1a6/src/utils/readPhoto.js) sık yazılı bölümü bulup satır aralıklarını izler. Bölümün başı ve sonu ayırt edilemezse fotoğrafın tamamını okur. Okunan sayılar için otomatik düzeltme yapılmaz. Katalogla kelime benzerliği yüksek ve diğer adaylardan ayrışan bir kayıt varsa kullanıcı onu ayrıca inceleyebilir.

Aynı ad ve kod bir kez sayılır. Sayılar eşitse karşılaştırma eşitlik bildirir. Sıralamada ikinci ölçüt koruyucu sayısıdır. Kişisel, kaynaksız ve çözülemeyen kod içeren kayıtlar sona bırakılır. Web detayında aynı türde daha az katkı eşleşen, koruyucu sayısı daha yüksek olmayan bir ürün varsa doğrudan karşılaştırma açılabilir.

## 3. Hesap verileri

- Favori değişikliğinde sunucudan dönen kimlik listesi kullanılır. Dinleyen ekranlar liste değişince yeniden çizilir.
- [Öğünler](lib/screens/meals.dart) seçilen günün kaydını getirir. Aynı öğündeki aynı ürünün miktarı, birimler uyuşuyorsa artırılır. Kayıtla birlikte günün sürümü gönderilir. Çakışma halinde kullanıcı güncel veriyi yeniden yükleyebilir.
- Her besin için etiket değeri tüketilen miktarla çarpılıp 100’e bölünür. Örneğin 100 gramda 13 g protein içeren bir ürünün 50 gramı toplama 6,5 g protein ekler. Önceki öğünler kaydedildikleri andaki etiketleri kullanır.

## 4. Doğrulama planı

26.12.2026 tarihinde `flutter analyze --no-pub` sorun bildirmedi. `flutter test --no-pub` ile 17 test geçti. Small Phone kontrolleri 320 ve 360 dp genişlikleri ile 320 dp’de 1,6 kat metin boyutunu kapsıyor.

| Ölçüt | Nasıl kontrol edilir? | Mevcut kayıt |
| --- | --- | --- |
| K1–K8 | [Kabul testleri](test/spec_test.dart) ve [ekran testleri](test/widget_test.dart) ile örnek HTTP yanıtları kullanılır. | Katalog, filtre, detay, karşılaştırma, favori, öğün, asistan ve hatalı giriş denendi. K1’in gerçek oturumla ana sayfadan başlayan akışı ayrıca sınanmalı. |
| K9–K10 | Web deposunda kayıt, doğrulama ve eşzamanlı istek testleri çalıştırılır. | Geçici PostgreSQL’de doğrulama senaryoları denendi. Canlı API kodsuz, hatalı kodlu ve yinelenen kayıtları reddetti. |
| K11 | Flutter testinde e-posta alanında imlecin bulunduğu yere @ eklenir. Türkçe harfler yazılır. | Giriş ve dar ekran testleri geçti. |
| K12 | 320 ve 360 piksel genişlikte ana sayfa, besin değerleri, içerik ve alerjenler incelenir. | Örnek verilerle iki ve dört ürün görsel olarak kontrol edildi. Web derlemesi ve 26 test geçti. |
| K13–K15 | [Flutter etiket testleri](test/label_review_test.dart) ve web deposundaki label-review.test.js ile adı, kodu ve eksik etiketleri dene. | Webde 28 içerik testi ve sunucu testi geçti. Katalog, detay ve karşılaştırma 320, 360 ve 1280 pikselde kontrol edildi. Android deneme paketi derlendi. |
| K16–K18 | [Grup, filtre ve seçim testleri](test/catalog_labels_test.dart) ve web katalog denetimi. | 500 ürünün her biri için en az beş farklı alternatif bulundu. 20 Flutter ve 33 web testi geçti. Gerçek PostgreSQL gerektiren iki test atlandı. Webde 320, 360 ve 1280 pikselde taşma görülmedi. |
| K19–K21 | [Katalog denetimi](BESIN-DENETIMI.md), besin alanları, gerçek sıfır, eksik kayıt ve karşılaştırma kontrolleri. | 500 ürün geçti. 22 Flutter testi, 36 web ve sunucu testi ile bir yayın testi geçti. PostgreSQL gerektiren beş test atlandı. 320, 360 ve 1280 pikselde karşılaştırmalar kontrol edildi. Android deneme paketi derlendi. |
| K22 | [Ürün görsellerini](lib/widgets/product_card.dart) ve paketteki önizlemeleri kontrol et. | Webde 500 fotoğraf ve 500 önizleme açıldı. APK’da 500 önizleme bulundu. 23 Flutter, 37 web ve sunucu testi ve bir yayın testi geçti. PostgreSQL gerektiren beş test atlandı. 320, 360 ve 1280 pikselde liste, detay ve karşılaştırma sınandı. |
| K23–K30 | [Porsiyon, tarih, filtre, ölçü ve çıkış senaryoları](SPEC.md#7-kabul-ölçütleri) | SPEC 1.13 ile mevcut işlevler için eklenen elle kontrol adımlarıdır. Tümü için ayrı cihaz testi henüz kaydedilmedi. |
| K31–K34 | Parola sınırları, kişisel ürün formuna geçiş, tutarsız değerler, tekrar uyarısı ve özet. | 24 Flutter testi, 16 web ve sunucu testi ve bir yayın testi geçti. 26 test atlandı. Web formu 320, 360 ve 1280 pikselde yerel deneme verileriyle kontrol edildi. Canlı hesapla uçtan uca deneme yapılmadı. |
| K35–K37 | Fotoğrafı cihazda Türkçe oku, metin düzeltmesini ve aynı gruptaki önerileri kontrol et. | 24 Flutter ve 11 web/sunucu testi geçti. Chrome’da örnek ketçap etiketi okundu. 320, 360 ve 1280 pikselde yatay taşma görülmedi. Fiziksel kamerayla çekim ayrıca sınanmalı. |
| K38–K39 | [Karşılaştırma sonucunu](lib/widgets/quick_comparison.dart) farklı seçim sıraları, beraberlik ve doğrulanmamış etiketlerle sına. | 26 Flutter ve 14 web/sunucu testi geçti. Tarayıcıda 320, 360 ve 1280 pikselde seçim değişikliği ve ayrıntılar kontrol edildi. |
| K1–K39 | [Kabul testleri raporu](TEST-RAPORU.md) | 29.12.2026 tarihinde Flutter, web, yerel PostgreSQL ve Small Phone başlatma kontrolleri yapıldı. Fiziksel kamera ve gerçek posta teslimi açık kaldı. |
| K1, K6, K12, K38–K39 | Android’de hesap verilerine erişim, Filiz ayarları ve üç lavaşın karşılaştırması | 320 × 568 pikselde eski tarayıcı koşullarıyla yeniden deneme, favori kaydı, takvim, Filiz tercihleri ve iki eş lider doğrulandı. [1.18 test kaydı](TEST-RAPORU.md) |
| K35–K37 | İki dilli granola fotoğrafı, hatalı yüzde, alkol katılmadığı açıklaması ve E211 örneği | 320 pikselde lesitin eşleşti, üç alternatif açıldı. Okunan metin değişince onay ve önceki sonuç temizlendi. |

**Cihazda son kontrol** · [Demo yönergesini](DEMO.md) izleyerek aynı hesabın favorisini ve aynı günün öğününü web ile mobilde karşılaştır. Gerçek Android telefonda metni büyüt ve klavye açıkken taşma olup olmadığını dene.

## 5. Sürüm takibi

Sonraki işlev değişikliğinde [SPEC’in 9. bölümüne](SPEC.md#9-değişiklik-günlüğü) sürüm, tarih, değişiklik ve gerekçeyi ekle. İlgili ekranı, kabul ölçütünü ve bu plandaki doğrulama kaydını güncelle. Mobil ve web kodu farklı depolardaysa ilgili Git bağlantılarını ayrı göster. PDF’yi güncel SPEC’ten yeniden oluştur ve README’deki sürüm ile PDF bağlantısını kontrol et. Android paket numarasını yalnızca yeni mobil derlemede artır.
