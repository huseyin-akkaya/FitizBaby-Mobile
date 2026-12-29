# FitizBaby kabul testleri

29.12.2026 · Android 1.2.7+10 · [SPEC 1.19](SPEC.md)

SPEC 1.18, önceki 39 ölçütü korur. Aşağıdaki tablo hangi adımların ekranda, hangilerinin uygulama kodu veya sunucu üzerinden kontrol edildiğini belirtir.

## 1.19 etiket tarama

- Yerel Chrome’da 320 piksel genişlikte iki dilli, kıvrımlı granola ambalajı denendi. İlk sürümde üretici açıklaması nedeniyle alkol uyarısı oluştu. Düzeltilen sürümde Türkçe listenin sonundaki iz uyarısı korundu. İkinci dil ve üretici adresi analiz alanına girmedi.
- Ayçiçek lesitini bir kez E322 olarak eşleşti. Granola grubunda üç öneri görüldü. Benzer katalog kaydı fotoğraftan okunan metni değiştirmedi.
- Bazı yüzdeler ve kelimeler yanlış okundu. Sayıya dokununca metindeki yeri seçildi. Metin değişikliği onayı ve sonucu sıfırladı. Belirsiz E2O2 kodunda öneri çıkmadı. Düz bir test etiketinde E211 korundu.
- Web ve sunucu testlerinden 83’ü geçti. Ayrı veritabanı gereken 61 test için geçici PostgreSQL denetimleri de çalıştırıldı. Üç grupta 97, 7 ve 2 test geçti. Derleme ve kod denetimi başarılıydı.
- Tarayıcı testi fiziksel kamera denemesi veya genel bir doğruluk ölçümü değildir. Android 1.2.7 paketinde değişiklik yok.

## 1.18 telefon kontrolleri

- Eski Android tarayıcısını taklit etmek için önce `AbortSignal.any` kapatıldı. Önceki sürümde ürünler, favoriler ve beslenme kayıtları aynı anda hata verdi. Düzeltmeden sonra hem bu özellik hem de `AbortSignal.timeout` kapalıyken yerel deneme hesabında ürünler, Teksüt Lor detayı, Bugünüm ve İlerlemem açıldı.
- Favori ve beslenme istekleri özellikle engellendi. Yükleniyor yazısı hatayla birlikte görünmedi. Bağlantı geri geldiğinde yeniden deneme ile kaydedilen favori sayfa yenilendiğinde korundu ve haftalık takvim yüklendi.
- 320 × 568 pikselde menüden Filiz kapatıldı. Karşılaştırmada tercih korundu ve aynı menüden tekrar etkinleştirildi. Etiket tarama ekranında ve 1280 piksel genişlikte de ayarlar açıldı.
- Karşılaştırmada Aly 390 g ve Aly Grilled 520 g eş lider oldu. UNO Tam Buğday 325 g için 11 katkı ve 2 koruyucu eşleşti. Açık adla birlikte yazılmayan E500 için otomatik alt tür atanmadı.
- Flutter’da 30 test, web ve sunucuda 79 test geçti. Ayrı PostgreSQL çalıştırmalarında 97, 7 ve 2 test geçti. Ortak testler nedeniyle bu sayılar toplanmaz. Flutter analizi, web derlemesi ve kod denetimi tamamlandı. Canlı sürümün dosya adı yerel derlemeyle eşleşti, sağlık kontrolü 200 döndürdü.
- Geçici Small Phone emülatöründe 1.2.6 üzerine 1.2.7 kuruldu. Android soğuk başlatmayı başarılı bildirdi. Uygulamanın çalıştığı ve yüklü sürümün 1.2.7 olduğu doğrulandı.
- Fiziksel telefonda oturum açılarak geri tuşu ve Filiz etkileşimi denenmedi.

## 1.17 sonuçları

| Ortam | Sonuç |
| --- | --- |
| Flutter | 30 test geçti. Kod analizinde sorun bildirilmedi. |
| Android Small Phone | Geçici emülatöre debug APK kuruldu. Android soğuk başlatmayı başarılı bildirdi. Uygulamanın çalıştığı ve sürümün 1.2.6 olduğu doğrulandı. |
| Web ve sunucu | 76 test geçti. 61 test için ayrı veritabanı gerekti. Bir denemede işletim sisteminin atadığı bağlantı noktası reddedildi. Aynı test tek başına ve sonraki tam çalıştırmada geçti. |
| Geçici PostgreSQL | Üç grupta 97, 7 ve 2 test geçti. Önceki çalıştırmada atlanan 61 testin tamamı bu gruplarda yer alıyor. Gruplarda ortak testler olduğundan sayılar toplanmadı. |
| Tarayıcı | 320 pikselde kayıt, hatalı ve doğru giriş, favori, ürün ekleme, karşılaştırma ve etiket okuma denendi. Üye ana sayfası, Teksüt Lor, Doritos Nacho, UNO ve Aly detayları 320, 360 ve 1280 pikselde yatay taşma açısından kontrol edildi. |

## Kabul ölçütleri

| No | Kontrol ve gözlem |
| --- | --- |
| K1 | Yerel tarayıcıda oluşturulan hesabın favorisi Flutter istemcisinde görüldü. Mobil istemcinin kaldırdığı favori webde kayboldu. Kayıtlı öğünün yüklenmesi ayrıca Flutter ekran testinde doğrulandı. Canlı hesapla iki cihaz birlikte denenmedi. |
| K2 | Yanlış parola reddedildi. Doğru parolayla üye ana sayfası açıldı. |
| K3–K4 | Arama ve kategori seçimi Flutter örnek verisiyle, gerçek Teksüt Lor kaydı tarayıcı ve yerel API üzerinden kontrol edildi. |
| K5 | Webde bir ürünle başlatma ve beşinci ürünü ekleme engellendi. İki ve dört ürünle karşılaştırma açıldı. |
| K6 | Favori değişikliği iki istemciye yansıdı. Flutter liste testi ayrıca geçti. |
| K7 | 100 g lor için 81 kcal, 15,3 g protein, 2,7 g karbonhidrat ve 1 g yağ hesaplandı. |
| K8 | Asistanın “yulaf” araması ve seçilen ürünün detayı Flutter testinde açıldı. |
| K9–K10 | Kayıt adresi, yanlış kod, geçerli kod ve kayıtlı e-postaya tekrar kod göndermeme sınandı. Kod sağlayıcısı test yanıtları kullandı. Gerçek posta kutusuna kod gönderilmedi. |
| K11 | Flutter giriş testinde imleç konumu, @, Türkçe karakterler ve parola görünürlüğü kontrol edildi. |
| K12 | Küçük ekran ve büyütülmüş yazı testleri geçti. Dört ürün besin satırında yer aldı. Fiziksel telefonda klavye ve kaydırma birlikte denenmedi. |
| K13–K15 | Koruyucu adı ve kodu tek sayıldı. UNO ve Aly arasında üç katkı farkı görüldü. Eksik etiketle kazanan seçilmedi. |
| K16–K18 | 500 üründe aynı gruptan en az beş seçenek kontrol edildi. Kafein, tatlandırıcı, un işlem maddesi ve filtre kuralları test edildi. Webde koruyucu filtresi Calve’yi gizledi ve Heinz listede kaldı. Filtre kalkınca Calve tekrar göründü. Calve detayında Heinz bulundu, üç alternatif seçildi ve dördüncü alternatif devre dışı kaldı. |
| K19–K22 | 500 hazır üründe yedi besin değeri, kaynak, fotoğraf ve önizleme kontrol edildi. Eksik değer ile sıfırın ayrımı sınandı. Form boş tuza izin vermedi, sıfırla kaydetti. Fotoğrafların tamamı tek tek ambalajla karşılaştırılmadı. |
| K23–K24 | Flutter ekranında 50,0 g ve 50 g aynı satırda 100 g oldu. İlk toplam 40,50 kcal ve 7,65 g protein, son toplam 81 kcal ve 15,30 g protein oldu. |
| K25 | Sıfır, eksi, boş, geçersiz ayraç, sayı olmayan değerler, onaltılık gösterim, üs gösterimi ve üst sınır kontrol edildi. Toplamı 100.000 üzerine taşıyan ekleme sunucuya gitmedi. |
| K26 | Boş gün seçildi ve önceki güne dönüldüğünde 100 g kaydı yeniden görüldü. |
| K27–K28 | Flutter ekranında protein filtresi ardından boş arama sonucu ve aramayı temizleme kontrol edildi. Webde “lavaş” aramasında tost ekmeği görünmedi. |
| K29 | Teksüt Lor ve Pepsi için 100 g ile 100 ml farkı açıklandı. |
| K30 | Flutter istemcisi yerel sunucuda çıkıp yeniden giriş yaptı. Favori ve öğün korundu. Android alt çubuğundan canlı çıkış ayrıca denenmedi. |
| K31 | Yedi karakterle kayıt ilerlemedi. Sekiz karakterle yerel kayıt tamamlandı. Kod adımı sunucu testleriyle ayrı kontrol edildi. |
| K32 | Bulunamayan ürün için mobil ekleme isteği Flutter testinde doğrulandı. Web formu ayrıca açıldı. |
| K33–K34 | Karbonhidratı aşan şekerle kayıt engellendi. Düzeltme sonrası özette aynı marka ve ad uyarısı çıktı. Geri dönüşte değer korundu. |
| K35–K37 | Tarayıcıda örnek Türkçe etiket görseli okundu ve büyütüldü. E211 için üç ketçap önerildi. E999 eklenince onay ve sonuç temizlendi, tekrar incelemede öneri çıkmadı. Gerçek kamerayla çekim denenmedi. |
| K38–K39 | UNO ve Aly için kazanan ve gerekçe üstteydi. Beraberlik, farklı ürün grupları, karşıt ölçütler ve doğrulanmamış etiketler sınandı. |

## Tekrar çalıştırma

Mobil proje kökünde `flutter analyze --no-pub`, `flutter test --no-pub` ve `flutter build apk --debug --no-pub` çalıştırılır. Yeni testler [kabul testleri](test/acceptance_test.dart) ve [etiket testleri](test/catalog_labels_test.dart) içindedir.

Web projesinin demo dalında bağımlılıklar kurulduktan sonra `npm run build`, `npm run lint` ve `node --test --test-concurrency=1 server/tests/*.test.js server/tests/site.smoke.js` çalıştırılır. Yerel PostgreSQL araçlarıyla `npm run test:integration -- --pg-bin "POSTGRESQL_BIN_DIZINI"` ayrı bir test veritabanı oluşturur. Tarayıcıda elle tekrar için [demo adımlarını](DEMO.md) izleyin.
