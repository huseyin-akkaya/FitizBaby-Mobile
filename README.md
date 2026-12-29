# FitizBaby Mobil

**SPEC 1.19** · [Değişiklik günlüğü](SPEC.md#9-değişiklik-günlüğü) · [Kabul ölçütleri](SPEC.md#7-kabul-ölçütleri) · [PDF](output/pdf/FitizBaby-SPEC-1.19.pdf)

FitizBaby, paketli gıdaların besin değerlerini incelemek, ürün karşılaştırmak ve günlük öğünleri takip etmek için geliştirilen bir Flutter uygulamasıdır. Android uygulaması ve web sitesi aynı demo hesabını kullanır.

Geliştirmeye devam ettiğim FitizBaby web projesini Android’e uyarladım. Teslim süresini göz önünde bulundurarak ders yönergesindeki zorunlu özelliklere öncelik verdim.

## Android Studio ile çalıştırma

1. Flutter SDK ve Android SDK kurulu bir bilgisayarda deponun kök klasörünü açın. Bu klasörde `pubspec.yaml` bulunur.
2. Terminalde `flutter pub get` çalıştırın.
3. İnternete bağlı, tarayıcısı olan bir Android emülatörü veya telefon seçin.
4. `lib/main.dart` dosyasını **Run** ile başlatın.

Uygulama varsayılan olarak yayındaki demo sunucusuna bağlanır. Bilgisayarda Node.js veya PostgreSQL kurulumu gerekmez.

## İlk kullanım

**Kaydol** düğmesi web kayıt formunu tarayıcıda açar. Erişebildiğiniz bir e-posta adresi ve başka yerde kullanmadığınız en az 8 karakterlik bir parola seçin. **Doğrulama kodu gönder** düğmesine basın. Neon Auth üzerinden gelen altı haneli kodu girip kaydı tamamlayın. Uygulamaya dönüp aynı bilgilerle **Giriş yap** düğmesini kullanın. Mevcut hesaplarla doğrudan giriş yapabilirsiniz.

Ücretsiz sunucu bir süre kullanılmadığında uykuya geçebilir. İlk bağlantı yaklaşık bir dakika sürebilir. Demoda parola kurtarma kapalıdır. Gerçek sağlık verileri girmeyin.

## Deneme akışı

Girişte FitizBaby ana sayfası açılır. Web menüsünden **Ürünler** sayfasına geçebilirsiniz. Ders kapsamındaki Flutter ekranlarını denemek için alttaki **Mobil katalog** düğmesine dokunun. Geri tuşuyla web ekranına dönebilirsiniz.

- Ürün adıyla arayın. Kategori, marka ve protein filtrelerini deneyin.
- **Kıyasla** ile 2–4 ürün seçip her birinin 100 g veya 100 ml başına değerlerini inceleyin.
- Ürün detayında favori ekleyin veya bir öğüne miktar kaydedin.
- Sağ üst menüden **Favoriler**, **Öğünler** ve **Beslenme asistanı** sayfalarını açın.
- Webde aynı hesapla kayıtlı bir öğünü görmek için mobilde aynı tarihi seçin. Webde sonradan değişen favorileri yeniden giriş yaparak güncelleyebilirsiniz.

## Kişisel ürün ekleme

**Mobil katalog** menüsünden veya sonuç vermeyen aramadan **Ürün ekle** seçeneğini açın. Uygulama içindeki web formunda etiketteki değerleri girin. **Bilgileri kontrol et** ile özeti açın, gerekirse düzeltin ve **Ürünü kaydet** düğmesine dokunun. **Ürünü aç** bağlantısına dokunun veya mobil kataloğa yeniden geçin. Kayıt yalnızca kendi hesabınıza eklenir. Ortak katalogda yayımlanmaz.

## Etiket analizi

**Lavaş** arayın. **En az katkı eşleşmesi** ile sıralayın. UNO’nun detayında **İki etiketi karşılaştır** ile Aly Tam Buğdaylı lavaşın listesini açın. Flutter’da sıralama arama alanının sağındaki menüdedir.

500 ürün, 18 kategori ve 69 ürün grubu bulunur. Her hazır ürünün kendi grubunda en az beş farklı alternatifi vardır. Aynı markanın farklı çeşitleri de sayılır. Alkol ve tütün kapsam dışıdır. 500 ürünün her birinde ürün fotoğrafı bulunur. Android paketindeki önizlemeler yaklaşık 4,7 MB tutar. Mobil katalog için oturum ve internet gerekir. [477 yeni fotoğrafın kaynakları](https://github.com/huseyin-akkaya/FitizBaby/blob/df2c4975ef76ed644eb064f37e1f0b1504a3fa2d/public/images/products/photos/SOURCES.md) · [Önceki görsel kaynakları](https://github.com/huseyin-akkaya/FitizBaby/blob/df2c4975ef76ed644eb064f37e1f0b1504a3fa2d/public/images/products/SOURCES.md)

Her hazır üründe kalori, protein, karbonhidrat, şeker, yağ, doymuş yağ ve tuz bulunur. Lif ve trans yağ yalnızca kaynakta varsa gösterilir. Farklı ambalaj ve ülke etiketleri için detay ekranındaki notu okuyun. [Besin denetimi ve kaynaklar](BESIN-DENETIMI.md)

**Ketçap** arayın. Ürün detayında **Benzerleri karşılaştır** ile en fazla üç alternatif seçin. Etiket filtresinde koruyucu, tatlandırıcı veya palm yağı gibi seçenekleri işaretleyin. Filtre seçildiğinde eksik ve doğrulanmamış etiketler de gizlenir.

**Etiketi tara** seçeneğini Android alt çubuğundaki tarayıcı simgesinden veya [webde](https://fitizbaby-demo.onrender.com/etiket) açın. İçindekiler bölümünü çekin veya galeriden seçin. Metni kontrol edip ürün grubunu seçin. Türkçe okuyucu ilk kullanımda internetten yüklenir. Fotoğraf ve metin cihazda işlenir. Şüpheli sayılara dokunup ambalajla karşılaştırın. Benzer etiket bulunursa ayrı açılır ve okunan listenin yerini almaz. Önerilerde eşleşen katkı ve koruyucu sayılarından en az biri azalır, diğeri artmaz.

**Karşılaştır** ekranı önce sonucu ve gerekçesini gösterir. Aynı ürün grubunda ve aynı ölçüde hem katkı hem koruyucu sayısında en düşük değeri sağlayan ürün öne çıkar. İçerik ve besin değerleri ayrı ayrı açılır.

Android 1.2.7+10 ve web aynı katkı sözlüğünü kullanır. Eşleşen ad ve E kodu bir kez sayılır. Tanınmayan içerikler olabilir. Sayı, katkı miktarını, doğallığı veya sağlık riskini ölçmez. Alerjenler için güncel ambalajı kontrol edin.

## Geliştirme

API iletişimi için `http` paketi kullanılır. Kayıt sayfası Android tarayıcısında açılır. Oturum uygulama belleğinde tutulur.

```sh
flutter analyze
flutter test
```

Testler örnek HTTP yanıtlarıyla çalışır. Küçük ekran kontrolleri 360 dp ile 320 dp genişliklerini ve büyütülmüş metni kapsar.

[Kabul testleri](TEST-RAPORU.md) · [Proje kapsamı](SPEC.md) · [Uygulama planı](PLAN.md) · [Demo ve yerel ayarlar](DEMO.md)

[Screenshots](Screenshots/) klasöründe projenin ilk sürümüne ait ekran görüntüleri bulunur.
