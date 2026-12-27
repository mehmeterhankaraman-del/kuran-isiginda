# Kur'an Işığında — Flutter Başlangıç Projesi

Reklamsız, çevrimdışı çalışan, 7 Türkçe mealli, **Kur'an Öğreniyorum (Elif-Bâ & Tecvid)** modüllü ve **şeffaf ana/kilit ekranı ayet widget'lı** mobil uygulama başlangıç paketi.

## Paket İçeriği
- `pubspec.yaml`: Tüm bağımlılıklar ve `flutter_launcher_icons` yapılandırması.
- `assets/icon/app_icon.png`: 1024×1024 zümrüt-altın rahle logosu.
- `assets/db/kuran_isiginda.db` ve `schema.sql`: 6 doğrulanmış sure × 7 Türkçe meal (Diyanet İşleri, Diyanet Vakfı, Mehmet Okuyan, Elmalılı Hamdi Yazır, Ömer Nasuhi Bilmen, Hayrat Neşriyat, Ömer Çelik) yüklü hazır SQLite veritabanı.
- `assets/data/elifba_tecvid.json`: 28 Kur'an harfi, harekeler ve temel tecvid kuralları.
- `lib/`: 6 modül ekranı (`home`, `surahs`, `reader`, `audio`, `learn`, `widget_settings`), Açık/Sepya/Gece temaları, SQLite deposu, ses kesinti yönetimi ve widget/bildirim servisleri.
- `ios/KuranIsigindaWidget/KuranIsigindaWidget.swift`: Şeffaf cam ana ekran (`2x2`, `4x2`, `4x4`) + kilit ekranı (`accessoryInline`) SwiftUI WidgetKit kodu.
- `android/.../AyahGlanceWidget.kt`: Android şeffaf Jetpack Glance widget kodu.

## 1. Hızlı Kurulum
```bash
flutter create --org com.kuranisiginda kuran_isiginda
# Bu zip içindeki pubspec.yaml, assets/, lib/, ios/ ve android/ dosyalarını proje klasörüne kopyalayın.
cd kuran_isiginda
flutter pub get
dart run flutter_launcher_icons
```

## 2. Önce Apple (iOS) Test Adımları
1. `open ios/Runner.xcworkspace` ile projeyi Xcode'da açın.
2. **Runner** hedefinde **Signing & Capabilities** sekmesinden:
   - **App Groups** ekleyin: `group.com.kuranisiginda.shared`
   - **Background Modes** ekleyin ve **Audio, AirPlay, and Picture in Picture** seçeneğini açın.
3. **File → New → Target → Widget Extension** ile `KuranIsigindaWidget` ekleyin, aynı App Group kimliğini tanımlayın ve `KuranIsigindaWidget.swift` kodunu yapıştırın.
4. Kendi iPhone'unuzu bağlayıp ücretsiz Apple ID ile `flutter run --release` çalıştırın.
5. Geniş test (TestFlight) ve App Store yayını için Apple Developer Program (\$99/yıl) ile `flutter build ipa` alıp Transporter ile yükleyin.

## 3. Sonra Google Play Store Adımları
1. `android/app/src/main/AndroidManifest.xml` içine `POST_NOTIFICATIONS` ve `FOREGROUND_SERVICE_MEDIA_PLAYBACK` izinlerini ekleyin.
2. `flutter build appbundle --release` ile `.aab` paketini üretin.
3. Google Play Console (\$25 tek seferlik) üzerinden önce **Kapalı Test** (bireysel hesaplarda 12 test kullanıcısı / 14 gün) sürecini tamamlayıp yayına alın.

> **Telif Notu:** Mağaza yayını öncesi Diyanet dışındaki özel yazar/yayınevi mealleri (ör. Mehmet Okuyan) için ilgili hak sahiplerinden yazılı yayın izni alınmalıdır.
