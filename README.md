# FitizBaby Mobil

FitizBaby Mobil; ürünlerin kalori, protein, karbonhidrat, şeker ve yağ değerlerini incelemeyi kolaylaştıran eğitim amaçlı bir mini katalog uygulamasıdır. Temelde geliştirmelerini web üzerinden yatığı projeyi andorid için yönergeye uygun şekilde düzenledim. Halihazırda geliştirmeye devam ettiğim bu projeyi teslim süresi nedeniyle öncelikliolarak yönerge şartlarına uygun yapmaya çabaladım.

## Kullanılan Teknolojiler

- Flutter 3.44.8
- Dart 3.12.2
- Material Design (`material.dart`)
- Ekstra paket kullanılmamıştır.

## Özellikler

- Ana sayfa, ürün listesi ve ürün detay ekranı
- `Navigator` ve named route ile sayfalar arası geçiş
- Route argument ile seçilen ürünü detay sayfasına taşıma
- `Product` model sınıfı ve yerel JSON simülasyonu
- `GridView` ile ürün kartları
- Ürün ve marka adına göre arama
- Kategoriye göre filtreleme
- Favori ve sepete ekleme state simülasyonu
- Yerel asset görseli

## Çalıştırma Adımları

1. Bilgisayarınızda Flutter SDK'nın kurulu olduğundan emin olun.
   Android derlemesi için JDK 17 kullanılması önerilir.
2. Proje klasörünü Visual Studio Code veya Android Studio ile açın.
3. Terminalde proje klasörüne geçin.
4. `flutter pub get` komutunu çalıştırın.
5. Bir Android emülatörü açın veya fiziksel cihaz bağlayın.
6. `flutter run` komutunu çalıştırın.

## Klasör Yapısı

```text
lib/
├── data/       Yerel ürün verileri
├── models/     Product model sınıfı
├── screens/    Uygulama ekranları
├── widgets/    Tekrar kullanılan ürün kartı
└── main.dart   Tema ve route tanımları
assets/
└── images/     Uygulama görselleri
```

## Teslim İçin Ekran Görüntüleri

1. **Ana sayfa:** Logo, banner ve “Ürünleri Keşfet” butonu görünmeli.
2. **Ürün listesi:** Arama alanı, kategori filtreleri ve GridView görünmeli.
3. **Arama veya filtre sonucu:** Örneğin “Süt Ürünleri” seçiliyken ürünler görünmeli.
4. **Favori state örneği:** Bir ürün favoride ve üstteki sayaç değişmiş olmalı.
5. **Ürün detayı:** Ürün adı, açıklaması ve besin değerleri görünmeli.
6. **Sepet state örneği:** Ürün eklendikten sonra buton metni ve sayaç değişmiş olmalı.

Ekran görüntülerini `Screenshots/` klasöründe blunmakta
