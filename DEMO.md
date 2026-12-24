# Demo ve yerel geliştirme

## Yayındaki sürüm

Android uygulaması web ve API için aynı HTTPS adresini kullanır. Normal çalıştırmada ek parametre gerekmez. **Kaydol** düğmesi web sitesinin kayıt sayfasını açar. Tarayıcıda zaten oturum varsa site günlük takip ekranına yönlendirebilir. Yeni bir hesap için önce web oturumundan çıkın.

Web hesabının sunucuya kaydedilmiş favorilerini ve öğünlerini kontrol edin. Misafir modunda tarayıcıda kalan kayıtlar ayrı tutulur. Webde öğünü kaydettikten sonra uygulamada aynı tarihi açın. Oturumu kapatıp açtığınızda katalog ve favoriler yeniden yüklenir.

## Yerel sunucuyla geliştirme

Bu bölüm yalnızca kendi web sunucunuzu kullanmak içindir. Web projesinde PostgreSQL kurulumunu tamamladıktan sonra ayrı terminallerde `npm run dev:server` ve `npm run dev` çalıştırın. API için `/api/v1/products/catalog` rotasını içeren sürüm gerekir.

Android emülatöründe aşağıdaki komutlarla tarayıcıyı yerel web sitesine bağlayıp canlı adresi bu çalıştırma için devre dışı bırakın.

```powershell
adb reverse tcp:8080 tcp:8080
flutter run --dart-define=FITIZBABY_URL=
```

USB ile bağlı bir Android telefonda yerel deneme için

```powershell
adb reverse tcp:8080 tcp:8080
adb reverse tcp:3001 tcp:3001
flutter run --dart-define=FITIZBABY_URL= --dart-define=API_URL=http://127.0.0.1:3001
```

Yerel HTTP yalnızca debug derlemesi ve deneme hesapları içindir. Başka bir yayın adresi kullanmak için `FITIZBABY_URL` değerine sonuna eğik çizgi eklemeden HTTPS kök adresini verin. Veritabanı bağlantısı yalnızca sunucuda tutulur.
