# FitizBaby — SPEC 1.0

BLP211 Mobil Programlama · 10.12.2026

## 1. Uygulamanın özeti

FitizBaby ile paketli gıdaların besin değerlerini inceleyebilir, aynı ölçü üzerinden ürünleri karşılaştırabilir ve öğünlerimi kaydedebilirim. Uygulama spor yapanlara ve günlük beslenmesini takip edenlere yöneliktir.

## 2. Kapsam

Zorunlu özellikler aşağıdaki ekranlarda ve kabul ölçütlerinde tanımlanmıştır. Vakit kalırsa asistana doğal dilde soru yanıtlama desteği eklenebilir. Sipariş, ödeme, teslimat, barkod veya etiket tarama, akıllı saat ve sağlık uygulaması entegrasyonları kapsam dışıdır.

## 3. Ekranlar ve akış

| Ekran | Kullanıcının yapabildikleri |
| --- | --- |
| Giriş | Web hesabının e-postası ve parolasıyla giriş yapar. Başarılıysa katalog açılır. Hata varsa mesajı görür. |
| Katalog | Adla arar, kategori, marka ve besin değerine göre filtreler. Detaya, karşılaştırmaya, favorilere, öğünlere ve asistana erişir. |
| Ürün detayı | Adı, markayı, referans miktarı ve besin değerlerini görür. Ürünü favorilere veya öğüne ekler. |
| Karşılaştırma | 2–4 ürünü referans birimleriyle yan yana görür ve kataloğa döner. |
| Favoriler | Kaydedilen ürünleri görür, detay açar veya ürünü çıkarır. |
| Öğünler | Tarihi, öğün türünü, ürünü, miktarı ve günlük toplamları görür. Ürün seçmek için kataloğa döner. |
| Beslenme asistanı | Anahtar kelimeyle katalogda arama yapar ve sonuçtan detaya geçer. |

Katalogdan detaya ürünün kimliği, karşılaştırmaya seçilen ürünlerin kimlikleri aktarılır.

## 4. Kullanıcı senaryoları

Web hesabımla giriş yapıp bir ürün ararım. Kategori seçerek sonuçları daraltırım. Etiketi inceler, iki ürünü karşılaştırırım. Birini favorilerime kaydeder veya listeden çıkarırım. Yediğim miktarı öğünüme ekleyip günün toplamını kontrol ederim. Asistandan da ürün adına göre arama yapabilirim.

## 5. Veri

- Ürün bilgileri kimlik, ad, marka, kategori, referans miktar ve birim, kalori, protein, karbonhidrat ve yağdır.
- Hesap kullanıcı kimliği ve e-postayla tanımlanır. Favori, kullanıcı ve ürün kimliklerini ilişkilendirir.
- Öğün kaydında kayıt, kullanıcı ve ürün kimlikleri, tarih, öğün türü, miktar ve birim bulunur.
- Katalog, favoriler ve öğünler FitizBaby API’sinden gelir. Favoriler ve öğünler web hesabına bağlı olarak sunucuda saklanır.

## 6. Kısıtlar ve kurallar

Uygulama Flutter ile geliştirilir ve Android emülatör ile gerçek Android telefonda çalışır. API iletişimi için ek paket olarak yalnızca http kullanılır. Uygulama giriş ekranıyla açılır. Diğer ekranlar web hesabıyla giriş gerektirir. Değişken ve sınıf adları İngilizcedir.

## 7. Kabul ölçütleri

| No | Deneme ve beklenen sonuç |
| --- | --- |
| K1 | Webde favorisi ve öğünü olan hesapla giriş yapılınca katalog açılır. Favori ve doğru tarihteki öğün görünür. |
| K2 | Yanlış parolada hata gösterilir ve katalog açılmaz. |
| K3 | Ürün adı ve kategori birlikte seçilince yalnızca ikisine de uyan ürünler görünür. |
| K4 | Seçilen ürünün adı ve 100 g veya 100 ml başına değerleri detayda görünür. |
| K5 | Tek ürünle karşılaştırma açılmaz. İki ürünle açılır ve her ürün kendi birimiyle görünür. |
| K6 | Eklenen favori listede görünür, çıkarılınca kaybolur. |
| K7 | 100 g referanslı üründen 100 g eklenince günlük kalori ve makrolar etiketteki değerler kadar artar. |
| K8 | Asistanda ürün adı aranınca eşleşen ürün bulunur ve doğru detay açılır. |

## 8. Açık sorular ve varsayımlar

Emülatör ve telefon için API adresleri demo ortamına göre belirlenir. Demo için mevcut web hesabı ve erişilebilir API gerekir.

## 9. Değişiklik günlüğü

1.0 · 10.12.2026 · İlk sürüm.
