# Google Play Console — Hazır Mağaza ve Kapalı Test Rehberi

## 1. Mağaza Girişi (Store Listing)
- **Uygulama Adı (30 karakter maks.):** `Kur'an Işığında`
- **Kısa Açıklama (80 karakter maks.):** `Reklamsız, çevrimdışı Kur'an-ı Kerim, çoklu meal, sesli tilavet ve Elif-Bâ.`
- **Kategori:** `Kitaplar ve Referans` (Books & Reference)
- **Etiketler:** `Kur'an`, `Referans`, `Eğitim`, `Sesli Kitap`
- **Uygulama İçi Reklam Beyanı:** **Hayır, uygulamamda reklam yok.**
- **Fiyat:** Ücretsiz

## 2. Tam Açıklama (Full Description)
Kur'an Işığında; tamamen ücretsiz, reklamsız ve çevrimdışı çalışabilen sade bir Kur'an-ı Kerim okuma, dinleme ve öğrenme uygulamasıdır.

- **Çoklu Türkçe Meal ve Karşılaştırma:** Açılır listeden mealler arasında hızlı geçiş yapın veya tek ayeti farklı meallerle karşılaştırın.
- **Arka Plan Sesli Tilavet:** Çevrimdışı indirme, hız kontrolü (0.75x–1.5x), A-B tekrar, uyku zamanlayıcısı ve gelen aramalarda otomatik duraklama.
- **Kur'an Öğreniyorum:** 28 harflik Elif-Bâ tablosu (başta/ortada/sonda), harekeler, temel tecvid kuralları ve mini quiz.
- **Şeffaf Ayet Widget'ı:** Ana ekran ve kilit ekranında yalnızca doğrulanmış Kur'an ayetlerini gösteren şeffaf tasarım.
- **Göz Dostu Okuma:** Açık, Sepya ve Gece modları.

## 3. Veri Güvenliği (Data Safety Formu)
- Uygulamanız kullanıcı verisi topluyor veya paylaşıyor mu? → **Hayır**.
- Hesap oluşturma gerekiyor mu? → **Hayır**.
- Gizlilik Politikası URL'si: `store_metadata/privacy_policy.html` dosyasını GitHub Pages veya kendi alan adınızda yayınlayıp HTTPS linkini girin.

## 4. İzin Beyanları (App Content / Foreground Service)
- `FOREGROUND_SERVICE_MEDIA_PLAYBACK`: Yalnızca kullanıcının başlattığı Kur'an tilaveti ses oynatımını ekran kapalıyken sürdürmek için kullanılır (Play Console'da kısa ekran kaydı videosu istenirse medya bildirimi görünürken 10 saniyelik video yüklenir).
- `POST_NOTIFICATIONS`: Kullanıcının kendi belirlediği günlük okuma hatırlatıcısı için isteğe bağlıdır.

## 5. Kapalı Test (Closed Testing — Bireysel Hesaplar İçin Zorunlu)
1. `codemagic.yaml` veya GitHub Actions ile üretilen `app-release.aab` dosyasını **Test → Kapalı Test (Closed Testing)** kanalına yükleyin.
2. En az **12 test kullanıcısının** e-posta adresini test listesine ekleyin ve katılım bağlantısını paylaşın.
3. 12 kişinin uygulamayı **kesintisiz 14 gün** boyunca yüklü tutmasının ardından **Üretim (Production)** erişimi başvurusunu gönderin.
