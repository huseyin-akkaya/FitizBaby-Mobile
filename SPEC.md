# SPEC.md – Final Projesi Spesifikasyonu

**BLP211 Mobil Programlama · Final Projesi**

| Proje bilgileri | FitizBaby |
| --- | --- |
| Ad Soyad | Teslim nüshasında |
| Öğrenci No | Teslim nüshasında |
| Uygulamanın adı | FitizBaby |
| Sürüm | 1.19 |
| Tarih | 29.12.2026 |

## 1. Uygulamanın özeti

Markette iki lavaş paketini elime aldığımda hangisinde daha az katkı maddesi olduğunu ve hangi koruyucuların kullanıldığını görmek istiyorum. FitizBaby, paketli gıdaların etiketlerini karşılaştırmak isteyenler için geliştirdiğim bir Android uygulaması. Kullanıcı ürünleri fotoğraflarından tanır, içeriklerini ve aynı miktardaki besin değerlerini karşılaştırır. Seçtiği ürünü favorilerine ekleyebilir ve ne kadar yediğini kaydederek günlük kalori, protein, karbonhidrat ve yağ toplamlarını takip edebilir.

## 2. Kapsam

### 2.1 Zorunlu özellikler

1. Kullanıcı katalogda ürün arar ve sonuçları kategoriye, markaya veya protein miktarına göre süzer.
2. Kullanıcı ürünün 100 g ya da 100 ml için verilen besin değerlerini görür ve seçtiği iki ila dört ürünü karşılaştırır.
3. Kullanıcı ürünleri favorilerine ekler, favori listesini açar ve istediği ürünü listeden çıkarır.
4. Kullanıcı beslenme asistanında ürün arar, tükettiği miktarı öğününe kaydeder ve günün toplamlarını görür.
5. Kullanıcı FitizBaby web hesabıyla giriş yapar ve aynı hesaptaki favorilerine ve öğünlerine telefondan erişir.

**İlk teslimden sonra eklenen özellikler**

- Hesabı olmayan kullanıcı “Kaydol” ile tarayıcıda kayıt sayfasını açar. E-postasına gelen altı haneli kodu doğruladıktan sonra uygulamaya dönüp giriş yapar.
- Kullanıcı ürün fotoğrafını ve içindekiler listesini görür. Koruyucuları adları ve E kodlarıyla inceler, ürünleri farklı katkı sayısına göre sıralar ve istemediği içerikleri filtreler.
- Her hazır ürünün aynı grupta en az beş alternatifi vardır. Kullanıcı bu seçeneklerden en fazla üçünü ilk ürünle karşılaştırır.
- Kullanıcı içindekiler listesinin fotoğrafını çeker. Okunan metni kontrol eder, katkıları görür ve ürün grubunu seçerek aynı gruptaki alternatiflere bakar.
- Kullanıcı bulamadığı ürünü mobil katalogdan veya webden ekler. Yedi besin değerini ve içindekileri girer, isterse fotoğraf ekler. Özeti kontrol edip ürünü kendi hesabına kaydeder.

### 2.2 Vakit kalırsa

- Kullanıcının “Kahvaltı için hangi peynirlerde daha çok protein var?” gibi sorularına katalogdan örneklerle yanıt veren bir asistan eklemek istiyorum. Şu an asistan, yazılan ürün veya marka adına göre arama yapıyor.

### 2.3 Kapsam dışı

- Alkol ve tütün ürünleri katalogda yer almaz.
- Ürün siparişi, ödeme ve teslimat yapılmaz.
- Kamerayla barkod taranmaz. Fotoğraftan besin tablosu okunmaz.
- Akıllı saatlerden ve başka sağlık uygulamalarından veri alınmaz.
- Katkı sayısına göre sağlık puanı verilmez ve kişiye özel diyet hazırlanmaz.

## 3. Ekranlar ve akış

| Ekran | Üzerinde ne var? | Buradan nereye gidilir? |
| --- | --- | --- |
| Giriş | FitizBaby görseli, e-posta, parola, Türkçe harfler, @ işareti, “Giriş yap” ve “Kaydol” | Doğru bilgilerle ana sayfa açılır. “Kaydol” tarayıcıyı açar. |
| Kayıt | Ad, e-posta, parola, parola tekrarı ve e-posta doğrulama kodu | Kayıt tamamlanınca kullanıcı uygulamaya döner ve giriş yapar. |
| Ana sayfa | Menüde “Filiz ayarları”, altta “Mobil katalog”, “Etiketi tara”, “Yenile” ve “Çıkış” | Web sayfalarına veya mobil kataloğa geçilir. Çıkışta giriş ekranı açılır. |
| Web ürünleri | Ürün kartları, grup seçimi, etiket tercihleri ve ürün ekleme düğmesi | Seçilen ürünün detayı, karşılaştırma veya kişisel ürün formu açılır. |
| Ürün ekleme | Ad, marka, kategori, ölçü, besin tablosu, içindekiler ve isteğe bağlı fotoğraf | “Bilgileri kontrol et” ile özet açılır. Kullanıcı düzeltebilir veya kaydedebilir. |
| Etiketi tara | Kamera, galeri, büyütme, düzenlenebilir metin, şüpheli sayılar, varsa benzer etiket, ürün grubu ve onay | Alt çubuktan veya Ürünler sayfasından açılır. Öneriye dokununca ürün detayına geçilir. |
| Mobil katalog | Arama, kategori, marka, protein ve etiket filtreleri, sıralama, fotoğraflı kartlar, kalp ve “Kıyasla” | Ürün detayı veya karşılaştırma açılır. Sağ üst menüden favorilere, öğünlere ve asistana geçilir. |
| Ürün detayı | Fotoğraf, marka, ölçü, besin tablosu, kaynak, içindekiler ve koruyucu uyarıları | “Benzerleri karşılaştır” seçim listesini, “Öğüne ekle” seçilen ürünle öğün ekranını açar. |
| Benzer ürünler | İlk ürünün adı, aynı gruptaki alternatifler, fotoğraflar ve seçim kutuları | “Etiketleri karşılaştır” ile ilk ürün ve seçilen alternatifler birlikte açılır. |
| Karşılaştırma | Üstte sonuç ve kısa gerekçe, altında ürün fotoğrafları ve sayılar | Ürüne dokununca detayı açılır. İçerikler ve besin değerleri başlığa dokununca görünür. |
| Favoriler | Kullanıcının kalple işaretlediği ürünler ve listeden çıkarma seçeneği | Ürüne dokununca detay açılır. Menüden kataloğa dönülür. |
| Öğünler | Tarih, öğün türü, ürün, miktar, “Kaydet”, günlük toplamlar ve kayıtlar | Seçilen günün kayıtları görülür. Ürün seçmek için kataloğa dönülür. |
| Beslenme asistanı | Arama kutusu ve yazılan sözcükle eşleşen ürünler | Sonuca dokununca o ürünün detayı açılır. |

**Ekranlar arasında hangi bilgi taşınır?**

- Giriş → Ana sayfa → Mobil katalog. Aynı hesapla devam edilir, yeniden parola istenmez.
- Mobil katalog → Ürün ekle → Etiketle karşılaştır → Ürünü kaydet. Menüden veya sonuçsuz aramadan aynı oturumdaki web formuna geçilir.
- Katalog → Ürün detayı → Benzer ürünler → Karşılaştırma. Önce seçilen ürünün, ardından karşılaştırılacak ürünlerin kimlikleri taşınır.
- Ürün detayı → Öğünler → Kaydet. Ürünün adı ve ölçü birimi hazır gelir. Kullanıcı günü, öğün türünü ve miktarı seçer.
- Katalog → Favoriler veya Beslenme asistanı → Ürün detayı. Dokunulan karttaki ürün açılır.

## 4. Kullanıcı senaryoları

1. Ayşe ilk kez kayıt olurken kodu yanlış girer. Hesap açılmaz. E-postasındaki doğru kodu girip kaydı tamamlar ve uygulamadan giriş yapınca ana sayfayı görür.
2. Ayşe mobil katalogda “lavaş” arar. “En az katkı eşleşmesi” ile sıralayıp UNO Geleneksel ve Aly Tam Buğdaylı ürünlerini seçer. İkisinde de aynı iki koruyucu olduğunu, toplam katkı sayılarının ise farklı olduğunu görür.
3. Ayşe ketçap alırken koruyucu beyanı olan ürünleri elemek ister. Calve ile Heinz’ı karşılaştırır ve “Koruyucu” filtresini açar. Calve sonuçlardan çıkar.
4. Ayşe “lor” yazar ve “Protein ≥ 10 g” seçeneğini açar. Teksüt Lor Peyniri’nin 100 gramında 15,3 g protein olduğunu görür ve ürünü favorilerine ekler.
5. Sabah 50 g lor yiyen Ayşe ürün detayından “Öğüne ekle”ye dokunur. Kahvaltıya 50 g kaydeder. Gün toplamına 40,5 kcal ve 7,65 g protein eklenir.
6. Ayşe öğle yemeğini kaydederken miktara yanlışlıkla 0 girer. Uygulama geçerli miktar ister. Gün toplamı değişmez.
7. Ayşe beslenme asistanına “yulaf” yazar. Çıkan ürüne dokununca o ürünün fotoğrafı, içindekiler listesi ve besin değerleri açılır.
8. Ayşe aynı hesapla web sitesine girer. Favorilerindeki lor peynirini ve seçtiği tarihteki kahvaltı kaydını görür. Ürünü favorilerden çıkarsa bile öğün kaydı korunur.

## 5. Veri

| Bilgi | Alanları |
| --- | --- |
| Hesap | Kullanıcı kimliği, ad, e-posta ve e-posta doğrulama durumu |
| Ürün | Ürün kimliği, ad, marka, kategori, ürün grubu, fotoğraf ve referans miktarı |
| Besin tablosu | Kalori, protein, karbonhidrat, şeker, yağ, doymuş yağ, tuz, varsa lif ve trans yağ, kaynak ve ölçü notu |
| İçerik etiketi | İçindekiler, varsa alerjenler ve eser miktar uyarıları, kaynak ve kontrol tarihi |
| Karşılaştırma | Seçilen iki ila dört ürünün kimlikleri ve her ürünün kendi ölçü birimi |
| Favori | Kullanıcının ve işaretlediği ürünün kimliği |
| Öğün kaydı | Kullanıcı, tarih, öğün türü, ürün, miktar, birim ve ürünün kaydedildiği andaki besin değerleri |

**Veri nerede durur?** Katalog internetten gelir. Favoriler ve öğünler, telefonda ve webde aynı hesapla görülebilmeleri için sunucuda saklanır. Tarayıcıdaki misafir kayıtları hesap verilerinden ayrıdır. Hazır ürünlerin küçük fotoğrafları Android paketinde bulunur.

Katkı sayısı içindekiler listesinden, günlük toplamlar kaydedilen miktarlardan hesaplanır. Ürünün etiketi sonradan değişse bile önceki öğünlerin hesabında kayıt anındaki değerler kullanılır.

## 6. Kısıtlar ve kurallar

- Uygulama Flutter ile geliştirilir. Hedef cihazlar Android emülatörü ve gerçek Android telefondur. Arayüz Türkçe, değişken ve sınıf adları İngilizcedir.
- Sunucuyla iletişim için http, Türkçe tarih ve arayüz desteği için flutter_localizations kullanılır. Android’de web sayfası aynı oturumla açılır.
- Yeni parola kayıt, değiştirme ve sıfırlama sırasında 8–128 karakter olmalıdır. Yeni kullanıcı e-postasını doğrular. Adresin başındaki ve sonundaki boşluklar veya harflerin büyüklüğü değişse de aynı adresle ikinci hesap açılamaz.
- Türkçe etiket cihazda okunur. Tarama fotoğrafı ve metni sunucuya gönderilmez. Tarama kataloğa kaydedilmez. Kullanıcı metni doğrular. Önerilerde aynı gruptan kaynaklı ürünler arasından katkı ve koruyucu sayıları karşılaştırılır. En az biri düşmeli, diğeri artmamalıdır.
- Katalogda 18 kategori ve 69 grupta 500 hazır ürün vardır. Bir ürün kendisine alternatif olamaz. Aynı markanın farklı çeşitleri sayılabilir. Kişisel ürünler beş alternatif hesabına girmez.
- Her ürün bir kez seçilir. Etiketi doğrulanmış, grubu ve ölçüsü aynı ürünler arasında hem katkı hem koruyucu sayısında en düşük değeri sağlayan kazanır. Eşitlikte beraberlik gösterilir. Ölçütler çelişirse kazanan seçilmez.
- “Protein ≥ 10 g” filtresi her ürünün kendi 100 g veya 100 ml ölçüsüne uygulanır. Birden fazla filtre açıksa ürünün hepsine uyması gerekir.
- Bir katkının adı ve E kodu birlikte yazılmışsa tek madde sayılır. Eşitlikte daha az koruyucu eşleşen ürün önce gelir. Eksik veya doğrulanmamış etiketler sıralamada sona bırakılır.
- İçerik filtresi, seçilen uyarıyı taşıyan ürünlerle birlikte etiketi değerlendirilemeyenleri de gizler. Bir maddenin bulunamaması, üründe kesinlikle olmadığı anlamına gelmez.
- Hazır ürünlerde ve yeni kişisel ürünlerde yedi temel besin değeri zorunludur. Şeker karbonhidratı, doymuş yağ toplam yağı aşamaz. Lif ve trans yağ yalnızca kaynakta yazıyorsa gösterilir.
- Aynı ad ve markada ürün varsa kullanıcı uyarılır. Kişisel kayıtlar doğrulanmamış olarak gösterilir ve ortak kataloğa eklenmez. Tutarlılık kontrolleri etiketin doğruluğunu garanti etmez.
- Öğün türü kahvaltı, öğle, akşam veya ara öğündür. Mobilde girilen miktar sıfırdan büyük ve en fazla 100.000 g veya ml olmalıdır.
- Kullanıcının tükettiği miktar 100’e bölünür ve her etiket değeri bu oranla çarpılır. Aynı ürün aynı gün ve öğüne aynı birimle tekrar eklenirse miktarlar toplanır.
- Yeni bir özellik eklendiğinde ilgili ekran, senaryo ve kabul ölçütü güncellenir. Değişiklik ve gerekçesi 9. bölüme yazılır.

## 7. Kabul ölçütleri

Denemelerde aksi belirtilmedikçe mobil katalog kullanılır. Arama denemelerine filtreleri temizleyerek başla. Öğün hesapları için kayıt olmayan bir tarih seç. Ürün örnekleri 27.12.2026 tarihli kataloğa aittir.

| No | Özellik | Adım | Beklenen sonuç |
| --- | --- | --- | --- |
| K1 | Hesap ve sunucu | Webde bir ürünü favoriye, bir ürünü öğüne ekle. Telefonda aynı hesapla giriş yap ve “Mobil katalog”u aç. | İlk açılan ekran ana sayfadır. Favorilerde aynı ürün, öğünlerde seçilen güne ait kayıt görünür. |
| K2 | Hatalı giriş | Geçerli e-posta ile yanlış parola girip “Giriş yap”a dokun. | Hata mesajı çıkar. Giriş ekranı açık kalır. |
| K3 | Arama ve filtre | “lor” yaz, “Süt Ürünleri” kategorisini seç. | Teksüt Lor Peyniri görünür. Başka kategoriden ürün gelmez. |
| K4 | Ürün detayı | Teksüt Lor Peyniri kartına dokun. | Marka, ürün adı ve 100 g için 81 kcal, 15,3 g protein, 2,7 g karbonhidrat ve 1 g yağ görünür. |
| K5 | Karşılaştırma | Önce bir, sonra iki lavaşta “Kıyasla”yı seç. Dört ürüne ulaşıp beşinciyi seçmeyi dene. | Tek ürünle karşılaştırma açılmaz. İki ürünün değerleri kendi ölçüleriyle görünür. Beşinci ürün seçilemez. |
| K6 | Favoriler | Lor peynirinin kalbine dokun. Favorilerden detaya girip “Favorilerden çıkar”ı seç. | Ürün önce listede görünür, çıkarılınca kaybolur. Katalogda kalır. |
| K7 | Günlük toplam | Boş bir günde Teksüt Lor’u kahvaltıya 100 g olarak kaydet. | Gün toplamı 81 kcal, 15,3 g protein, 2,7 g karbonhidrat ve 1 g yağ olur. |
| K8 | Asistan | “Beslenme asistanı”nda “yulaf” yaz. Bir sonuca dokun. | Açılan detayda dokunulan ürünün adı ve markası görünür. |
| K9 | Yeni hesap | “Kaydol”a dokun. Yeni adresle önce hatalı, sonra geçerli doğrulama kodu gir. | Tarayıcıda kayıt açılır. Yanlış kodla hesap açılmaz. Doğrulamadan sonra telefondan giriş yapılır. |
| K10 | Tekil kayıt | Kayıtlı e-postayı büyük harflerle ve çevresinde boşluklarla tekrar kullan. | Kayıtlı adres uyarısı görünür. Yeni kod gönderilmez, ikinci hesap açılmaz. |
| K11 | Türkçe giriş | E-postada imleci iki sözcük arasına getirip @ tuşuna dokun. Parolaya ğ ve İ ekleyip görünürlüğü aç. | @ imlecin olduğu yere eklenir. İki Türkçe harf de doğru görünür. |
| K12 | Küçük ekran | Small Phone’da ana sayfayı kaydır. Webde iki ve dört ürün için besin değerlerini aç. | Görsel metni örtmez. İki ürün yan yana, dört ürün her besin başlığının altında okunur. |
| K13 | Koruyucular | UNO Geleneksel Lavaş’ın içindekiler listesini ve koruyucu uyarısını aç. | Kalsiyum propiyonat (E282) ve potasyum sorbat (E202) birer kez sayılır. |
| K14 | Katkı farkı | UNO Geleneksel ile Aly Tam Buğdaylı 390 g lavaşı karşılaştır. | UNO’da 11, Aly’de 8 farklı katkı eşleşir. İkisinde de iki koruyucu görünür. |
| K15 | Eksik etiket | İçindekiler bilgisi eksik kişisel bir ürünü hazır ürünle karşılaştır. | Kişisel ürünün doğrulanmadığı belirtilir. Eksik bilgiye dayanarak daha az katkılı ürün seçilmez. |
| K16 | Benzer ürünler | Calve Ketçap’ı aç ve “Benzerleri karşılaştır”a dokun. | Heinz’ın da bulunduğu en az beş farklı ketçap listelenir. İlk ürün seçeneklerde tekrarlanmaz. |
| K17 | Etiket uyarıları | Coca-Cola Zero Sugar 1 L ile Eti Petit Beurre etiketlerini ayrı ayrı aç. | Kolada kafein ve tatlandırıcı görünür. Bisküvideki un işlem maddesi koruyucu sayılmaz. |
| K18 | Filtre ve seçim | “Koruyucu” filtresiyle ketçap ara. Filtreyi kaldırıp Calve detayından üç alternatif seç. | Filtre açıkken Calve gizlenir, Heinz görünür. Üç alternatifle birlikte dört ürün karşılaştırılır. |
| K19 | Tam tablo | Teksüt Lor’un detayını aç. Şeker, doymuş yağ, tuz ve kaynağı da kontrol et. | K4’teki dört değere ek olarak 1,9 g şeker, 0,4 g doymuş yağ ve 1,5 g tuz görünür. |
| K20 | Sıfır ve eksik | Doritos Nacho ve Teksüt Lor’un besin tablolarına bak. | Cipste 3,7 g lif ve 0 g trans yağ görünür. Lora bu iki değer için sıfır yazılmaz. |
| K21 | Ürün ekleme | Webde kişisel ürün formunu doldur. Önce tuzu boş bırak, sonra etiketteki sıfır değerini gir. | İlk denemede kayıt engellenir. Diğer bilgiler geçerliyse 0 g tuz ile kaydedilir. |
| K22 | Fotoğraflar | Webde ve mobilde lavaş ara. UNO’yu açıp Aly ile karşılaştır. | İki farklı paket listede, detayda ve karşılaştırmada orantılı görünür. |
| K23 | Yarım porsiyon | Boş bir güne 50 g Teksüt Lor ekle. | Toplam 40,5 kcal, 7,65 g protein, 1,35 g karbonhidrat ve 0,5 g yağ olur. |
| K24 | Tekrar ekleme | K23’teki güne ve aynı öğüne 50 g daha ekle. | Lor tek satırda 100 g olur. Günün toplamı K7 ile aynıdır. |
| K25 | Geçersiz miktar | “Öğüne ekle”de miktara 0 yazıp “Kaydet”e dokun. | “Geçerli bir miktar girin.” uyarısı çıkar. Yeni kayıt oluşmaz. |
| K26 | Tarih seçimi | K24’ten sonra kayıtsız bir gün seç. Ardından önceki tarihe dön. | Boş günde “Bu gün için kayıt yok.” görünür. Geri dönünce 100 g lor kaydı görünür. |
| K27 | Protein filtresi | “lavaş” aramasında “Protein ≥ 10 g” filtresini aç, sonra kapat. | 7,6 g proteinli UNO ve 8,3 g proteinli Aly gizlenir. Filtre kapanınca ikisi de görünür. |
| K28 | Boş sonuç | Katalogda “zzzyok123” ara, sonra metni sil. | “Aramana uygun ürün bulunamadı.” görünür. Metin silinince ürünler yeniden listelenir. |
| K29 | Ölçü farkı | Mobil katalogda Teksüt Lor ve Pepsi Kola 1 L’yi seçip karşılaştır. | Lor için 100 g, kola için 100 ml gösterilir. Ölçülerin farklı olduğu belirtilir. |
| K30 | Çıkış | Ana sayfanın altındaki “Çıkış”a dokun ve aynı hesapla yeniden giriş yap. | Giriş ekranına dönülür. Yeniden girişte kayıtlı favoriler ve öğünler korunur. |
| K31 | Parola sınırı | Kayıt formunda aynı parolayı iki kutuya önce 7, sonra 8 karakter olarak gir. | 7 karakterde kod istenemez. 8 karakterde diğer bilgiler geçerliyse kod adımına geçilir. |
| K32 | Kişisel ürün | Mobil katalogda olmayan bir ürünü ara. “Ürün ekle”ye dokun. | Uygulama içinde aynı hesapla ürün formu açılır. Menüde de aynı seçenek bulunur. |
| K33 | Etiket kontrolü | Karbonhidratı 5 g, şekeri 9 g gir. Uyarıdan sonra şekeri 3 g yap ve özeti aç. | Hatalı değer kaydedilmez. Özette 3 g görünür. “Bilgileri düzelt” alanları korur. |
| K34 | Aynı ürün | Marka ve ad olarak Teksüt ve Lor Peyniri girip özeti aç. | Eşleşme uyarısı görünür. Kullanıcı kaydetmeden geri dönebilir. |
| K35 | Etiket okuma | İki dilli etiketi seç, şüpheli sayıya dokun ve metni düzelt. | Türkçe liste ve iz uyarısı korunur. Değişiklik onayı sıfırlar. Onay olmadan inceleme başlamaz. |
| K36 | Alternatif | Domates, tuz ve E211 içeren bir metinle Ketçap grubunu seç ve onayla. | Sodyum benzoat koruyucu olarak görünür. Uygun en fazla üç ketçap, sayı farklarıyla gösterilir. |
| K37 | Belirsiz kod | Metne E999 ekle ve tekrar onayla. | Eski sonuç silinir. Kod için uyarı verilir ve öneri gösterilmez. |
| K38 | Hızlı sonuç | UNO Geleneksel ile Aly Tam Buğdaylı lavaşı karşılaştır. | En üstte Aly ve “3 daha az katkı” görünür. Ayrıntılar kapalıdır. |
| K39 | Eşitlik | Aly 390 g, Aly Grilled 520 g ve UNO Tam Buğday 325 g lavaşları seç. Sonra farklı gruptan bir ürün ekle. | İki Aly 8 katkı ve 2 koruyucuyla eş lider olur. Grup değişince kazanan gösterilmez. |

K19 ve K22’de örnek ürünler elle kontrol edilir. Tüm katalog denetiminde 500 ürünün her birinde yedi temel değer, kaynak, fotoğraf, küçük önizleme ve en az beş alternatif bulunmalıdır.

## 8. Açık sorular ve varsayımlar

- Demo sırasında internet bağlantısı olacağını ve yeni kullanıcının e-postasına erişebileceğini varsaydım. Ücretsiz sunucunun ilk açılışı gecikebilir.
- Market ve üretici sayfalarındaki ambalajlar değişebilir. Farklı ülke veya paket boyu kullanıldığında kullanıcı ürün detayındaki kaynak notunu kontrol eder.
- Etikette bir katkının belirtilmesi miktarını göstermez. Alerjenler için güncel ambalaj esas alınır.
- Gerçek Android telefonda yazı büyütüldüğünde ve klavye açıkken tüm alanlara ulaşılabiliyor mu? Bu kontrol fiziksel cihazda henüz tamamlanmadı.

## 9. Değişiklik günlüğü

Sürüm numarası bu belgeyi ve kapsadığı özellikleri izler. Web ve mobil bağlantıları ilgili değişiklikleri açar.

| Sürüm | Tarih | Ne değişti? | Neden? |
| --- | --- | --- | --- |
| 1.0 | 10.12.2026 | İlk sürümde beş zorunlu özellik, yedi senaryo ve K1–K8 belirlendi. | Teslimde hangi işlemlerin çalışacağını baştan belirlemek. |
| 1.1 | 24.12.2026 | Web sitesi, kayıt ve ürün kataloğu tek adresten erişime açıldı. Demo ortamı belirlendi (5 ve 8). [Web · 6a8d572](https://github.com/huseyin-akkaya/FitizBaby/commit/6a8d572733da474c5d0db1cdf6b14383e7da63d0) | Demoyu başka bir bilgisayarda sunucu kurmadan açabilmek. |
| 1.2 | 24.12.2026 | Web hesabıyla giriş, mobil katalog, favoriler, öğünler ve asistan bağlandı (3–5, K1–K8). [Mobil · dc75d60](https://github.com/huseyin-akkaya/FitizBaby-Mobile/commit/dc75d60667888eb052bf6ad04049fec99d20a69b) | Telefonda ve webde aynı kayıtları görmek. |
| 1.3 | 25.12.2026 | Yeni kayıt için altı haneli kod eklendi. Türkçe arama ve yazı girişi düzenlendi (2, 3 ve 6). [Web · 41c6061](https://github.com/huseyin-akkaya/FitizBaby/commit/41c60613bb00566285d4be593ceae14ca4f1d19d) | E-posta erişimini doğrulamak ve Türkçe ürün adlarını bulabilmek. |
| 1.4 | 25.12.2026 | Demo adresi doğrulama hizmetine tanıtıldı (6 ve 8). [Web · 06ee5bd](https://github.com/huseyin-akkaya/FitizBaby/commit/06ee5bdcb990ab6ebf678ef95665650c2744fdef) | Doğrulama hizmeti demo sitesinden gelen kod isteklerini reddediyordu. |
| 1.5 | 25.12.2026 | Giriş görseli ve Türkçe tuşlar düzenlendi. Aynı oturumdan web ve mobil kataloğa geçiş ve fotoğraf seçimi eklendi (3). [Mobil · 0f95ca9](https://github.com/huseyin-akkaya/FitizBaby-Mobile/commit/0f95ca93a553df461e4376d96f9d8eff06ea7cfb) | Görselin kesilmesini ve ikinci kez parola girilmesini önlemek. |
| 1.6 | 25.12.2026 | Kayıtlı adres kontrolü hem kod isteme hem kayıt adımına eklendi (3 ve 6). [Web · 8e49ed4](https://github.com/huseyin-akkaya/FitizBaby/commit/8e49ed4ff8ffa2202442e73da0222677bd673450) | Aynı e-postayla ikinci hesap açılmasını önlemek. |
| 1.7 | 25.12.2026 | Girişten sonra üye ana sayfası açılmaya başladı (3, 4 ve K1). [Mobil · 5b4e7e6](https://github.com/huseyin-akkaya/FitizBaby-Mobile/commit/5b4e7e6a45c8ab470aa5cd785600883ab8af9ee3) | İlk ekranı kullanıcının istediği bölüme geçebileceği şekilde düzenlemek. |
| 1.8 | 25.12.2026 | Ana sayfadaki sabit görseller ve dar ekranda karşılaştırma düzeni değişti (3, K12). [Web · b7fb942](https://github.com/huseyin-akkaya/FitizBaby/commit/b7fb942bdbed7d9db96aeffa9c63db2d9587a6a8) | Kaydırırken metnin kapanmasını ve besin sütunlarının sıkışmasını önlemek. |
| 1.9 | 26.12.2026 | Katkı sıralaması ve koruyucu uyarıları eklendi (1–6, K13–K15). [Web · 25f5a6d](https://github.com/huseyin-akkaya/FitizBaby/commit/25f5a6df5ef2f089d0561cf3bc06407abd8c1e09) [Mobil · 16b348b](https://github.com/huseyin-akkaya/FitizBaby-Mobile/commit/16b348b2ae7f366a81c25998ef738d3262f53cfb) | İki lavaşın içerik farklarını ve ortak koruyucularını göstermek. |
| 1.10 | 26.12.2026 | Katalog 500 ürüne ve 69 gruba çıktı. Benzer ürün seçimi ve etiket filtreleri eklendi (2–6, K16–K18). [Web · fd64e60](https://github.com/huseyin-akkaya/FitizBaby/commit/fd64e6010b399a19664e76ecc2acfc0ba105f250) [Mobil · 4b5de0e](https://github.com/huseyin-akkaya/FitizBaby-Mobile/commit/4b5de0ee620362c3871b57533d2b0c2f9c9f7903) | Her üründe en az beş alternatif sunmak. |
| 1.11 | 27.12.2026 | 83 besin tablosu tamamlandı. 27 ürün tam etiketli başka ürünlerle değiştirildi (2, 5, 6 ve K19–K21). [Web · bb784b8](https://github.com/huseyin-akkaya/FitizBaby/commit/bb784b85f32358bf920cc830d1aa3dd0133bfb7f) [Mobil · 093f1f0](https://github.com/huseyin-akkaya/FitizBaby-Mobile/commit/093f1f0f8c783859c2736e8d469fa99b2ea8ce25) | Yedi değeri karşılaştırmak ve beyan edilmeyen lif veya trans yağı sıfır saymamak. |
| 1.12 | 27.12.2026 | 477 çizim yerine ürün fotoğrafları ve 500 mobil önizleme eklendi (2, 3, 5 ve K22). [Web · df2c497](https://github.com/huseyin-akkaya/FitizBaby/commit/df2c4975ef76ed644eb064f37e1f0b1504a3fa2d) [Mobil · 6434fe4](https://github.com/huseyin-akkaya/FitizBaby-Mobile/commit/6434fe4a5bb4a0249abf8d0e9f5ab1f77add83f7) | Benzer ambalajları ayırt etmek ve listeyi daha hızlı göstermek. |
| 1.13 | 27.12.2026 | Belgenin dokuz bölümü yeniden düzenlendi. Ekran geçişleri ve örnekler ayrıntılandırıldı. K23–K30 mevcut davranışları kapsıyor. | Demoda her işlemi somut bir sonuçla sınayabilmek. Uygulama davranışı değişmedi. |
| 1.14 | 27.12.2026 | Parola alt sınırı 8 oldu. Mobil katalogdan kişisel ürün ekleme, etiket özeti ve aynı ürün uyarısı eklendi (K31–K34). [Web · 7e1eae8](https://github.com/huseyin-akkaya/FitizBaby/commit/7e1eae87842fccbd26f22aea8711f86c0d712129) [Mobil · 3047c0a](https://github.com/huseyin-akkaya/FitizBaby-Mobile/commit/3047c0afe280b42cf61208919c20e9d1ef20aa36) | Kayıt işlemini kolaylaştırmak ve kişisel ürünlerde veri giriş hatalarını azaltmak. |
| 1.15 | 27.12.2026 | İçindekiler fotoğrafını okuma ve alternatif önerme kapsama alındı (2, 3, 6 ve K35–K37). [Web · 6924270](https://github.com/huseyin-akkaya/FitizBaby/commit/6924270ee6d8f90a792045fc8eb310a8694f53f0) [Mobil · 435c1a0](https://github.com/huseyin-akkaya/FitizBaby-Mobile/commit/435c1a0cd3926f050024c8135c592b651bf50944) | Katalogda olmayan ürünlerin etiketlerini de markette incelemek. |
| 1.16 | 27.12.2026 | Sonuç ve gerekçe en üste taşındı. Ayrıntılar isteğe bağlı açılır (3, 6 ve K38–K39). [Web · 24054f4](https://github.com/huseyin-akkaya/FitizBaby/commit/24054f429355705736940fe432f87c8f55ba3d6f) [Mobil · fb70fe8](https://github.com/huseyin-akkaya/FitizBaby-Mobile/commit/fb70fe813024b1b5de4027e09309c3638132f367) | Markette karar verirken uzun tabloları kaydırmadan farkı görmek. |
| 1.17 | 29.12.2026 | Giriş yönü, arama, dört ürün seçimi, miktar ve ölçü uyarıları düzeltildi (K1, K5, K18, K23–K29). [Web · 7c247e2](https://github.com/huseyin-akkaya/FitizBaby/commit/7c247e291603da072ef900df1c043110fed0bf4b) [Mobil · a1cd227](https://github.com/huseyin-akkaya/FitizBaby-Mobile/commit/a1cd2276414d4ace2f4ab1a8cbb0720b85b9c8a5) | Kullanıcı denemelerinde bulunan hataları gidermek ve tekrarını önlemek. |
| 1.18 | 29.12.2026 | Android hesap istekleri ve geri tuşu düzeltildi. Filiz ayarları menüye eklendi. E500 ile birlikte yazılan sodyum bikarbonat bir kez sayılıyor (K1, K6, K12, K38–K39). [Web · 402e5b6](https://github.com/huseyin-akkaya/FitizBaby/commit/402e5b6e8f3db203d6333449e318d4fa16dbec7a) [Mobil · 72fc0e7](https://github.com/huseyin-akkaya/FitizBaby-Mobile/commit/72fc0e7daa7b85575ab6c97b4250b405270f3cbd) | Telefonda kayıtları ve ayarları erişilebilir tutmak, lavaş karşılaştırmasında hatalı belirsizliği gidermek. |
| 1.19 | 29.12.2026 | Etiket taramada eğri satırlar düzleştiriliyor. Türkçe liste ayrılıyor. Şüpheli sayılar seçilebiliyor. Varsa benzer etiket ayrıca gösteriliyor (K35–K37). [Web · 8334017](https://github.com/huseyin-akkaya/FitizBaby/commit/83340178cc2852135d2d53b8ebc7a8cf1462d1a6) | İkinci dil ve üretici açıklamalarının yanlış uyarı oluşturmasını önlemek, hatalı okumayı düzeltmeyi kolaylaştırmak. |
