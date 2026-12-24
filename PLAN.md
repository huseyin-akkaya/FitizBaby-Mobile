# FitizBaby uygulama planı

[SPEC 1.0](SPEC.md) işlevleri ve kabul ölçütlerini tanımlar. Bu plan, kodun nasıl çalıştığını ve demoda hangi davranışların sınanacağını açıklar.

## 1. Giriş ve hesap sınırı

- [main.dart](lib/main.dart) giriş ekranını açar. [login.dart](lib/screens/login.dart) e-posta ve parolayı alır. Giriş ve ilk katalog yüklemesi başarılı olunca katalog açılır.
- [Kaydol](lib/registration.dart) web sitesinin kayıt adresini Android tarayıcısına gönderir. Adrese e-posta, parola veya oturum bilgisi eklenmez. Kullanıcı kayıt sonrası uygulamaya dönerek giriş yapar.
- [account.dart](lib/account.dart) HTTP isteklerini yönetir. Giriş yanıtındaki oturum çerezi bellekte kalır. İsteklerdeki hesap kimliği, sunucunun oturumla ilişkili kullanıcıyı kontrol etmesini sağlar. Yetki süresi dolarsa giriş ekranına dönülür.
- Çıkışta sunucudan oturumun sonlandırılması istenir. Parola veya çerez dosyaya kaydedilmez.

## 2. Katalog ve ekran geçişleri

- Genel ve kişisel ürünler ayrı isteklerle alınır. [Product](lib/models/product.dart) sayısal ve kişisel ürün kimliklerini metin olarak temsil eder. Eksik besin değeri çizgiyle gösterilir.
- [Katalog](lib/screens/products_screen.dart) arama, kategori, marka ve protein koşullarını birlikte uygular. Protein filtresi referans miktar başına en az 10 g eşiğini kullanır. Asistan aynı katalogda anahtar kelime arar.
- [Detay ve karşılaştırma](lib/screens/product_detail_screen.dart) ürünleri kimliklerinden bulur. Seçim kümesi yinelenen kimlikleri önler. İki seçimden önce düğme etkinleşmez. Dört seçimden sonra yeni seçim engellenir. Karşılaştırma her sütunda ürünün kendi referans birimini gösterir.

## 3. Hesap verileri

- Favori değişikliğinde sunucudan dönen kimlik listesi kullanılır. Dinleyen ekranlar liste değişince yeniden çizilir.
- [Öğünler](lib/screens/meals.dart) seçilen günün kaydını getirir. Aynı öğündeki aynı ürünün miktarı, birimler uyuşuyorsa artırılır. Kayıtla birlikte günün sürümü gönderilir. Çakışma halinde kullanıcı güncel veriyi yeniden yükleyebilir.
- Her besin için etiket değeri tüketilen miktarla çarpılıp 100’e bölünür. Örneğin 100 gramda 13 g protein içeren bir ürünün 50 gramı toplama 6,5 g protein ekler. Önceki öğünler kaydedildikleri andaki etiketleri kullanır.

## 4. Doğrulama sırası

1. Flutter analizini ve tüm testleri çalıştır. [Ekran testleri](test/widget_test.dart) giriş, K2 ve küçük ekranları kapsar. [Kabul testleri](test/spec_test.dart) K1 ve K3–K8 için örnek HTTP yanıtları kullanır.
2. [Demo yönergesini](DEMO.md) izleyerek deneme hesabıyla aynı favori ve tarihi iki tarafta karşılaştır.
3. Emülatörde ve gerçek Android telefonda metni büyüt. Arama klavyesi açıkken ve karşılaştırma seçiliyken taşma olmadığını kontrol et. Kayıtları webden doğrula.

Son iki adım canlı ortam doğrulaması gerektirir.
