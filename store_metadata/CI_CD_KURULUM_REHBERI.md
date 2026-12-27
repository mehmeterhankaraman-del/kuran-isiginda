# Mac Olmadan Bulut Derleme (Codemagic & GitHub Actions) Kurulum Rehberi

## Seçenek A — Codemagic (Önerilen, En Hızlı TestFlight & Play Kurulumu)
1. Bu klasörü özel (Private) bir **GitHub** reposuna yükleyin (`git init && git add . && git commit -m "Initial release" && git push`).
2. [codemagic.io](https://codemagic.io) hesabınızda GitHub reponuzu bağlayın (Codemagic `codemagic.yaml` dosyasını otomatik algılar).
3. **App Store Connect API Anahtarı (iOS için):**
   - App Store Connect → **Kullanıcılar ve Erişim → Entegrasyonlar → App Store Connect API** → **App Manager** yetkili yeni anahtar oluşturun (`.p8` dosyasını, `Issuer ID` ve `Key ID`'yi kaydedin).
   - Codemagic → **Team settings → Integrations → App Store Connect** bölümüne `kuran_isiginda_asc` adıyla ekleyin.
4. **App Store Connect'te Bundle ID ve App Group Kaydı:**
   - Apple Developer Portal → **Identifiers** bölümünde:
     1. App Group oluşturun: `group.com.kuranisiginda.shared`
     2. App ID oluşturun: `com.kuranisiginda.app` (App Groups yetkisini açıp yukarıdaki grubu bağlayın)
     3. App ID oluşturun: `com.kuranisiginda.app.KuranIsigindaWidget` (aynı App Group'u bağlayın)
   - App Store Connect → **Yeni Uygulama** oluşturup `com.kuranisiginda.app` ile eşleştirin; oluşan sayısal **Apple Kimliği**'ni `codemagic.yaml` içindeki `APP_STORE_APPLE_ID` alanına yazın.
5. **Google Play Console (Android için):**
   - `keytool -genkey -v -keystore kuran_isiginda.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload` ile imzalama anahtarınızı oluşturup Codemagic → **Code signing identities → Android keystores** altına `kuran_isiginda_keystore` adıyla yükleyin.
   - Google Cloud Service Account JSON anahtarınızı Codemagic ortam değişkenlerine `GCLOUD_SERVICE_ACCOUNT_CREDENTIALS` adıyla ekleyin.
6. Codemagic'te **`ios-testflight`** ve **`android-play-internal`** iş akışlarını başlatın; imzalı `.ipa` doğrudan **TestFlight**'a, `.aab` ise **Google Play Internal** kanalına düşer.

## Seçenek B — GitHub Actions
`.github/workflows/release_ios_android.yml` dosyasını kullanmak isterseniz, GitHub repo ayarlarında (**Settings → Secrets and variables → Actions**) şu gizli anahtarları tanımlayıp **Actions → Run workflow** ile tetikleyebilirsiniz:
- iOS: `IOS_DIST_CERT_P12_BASE64`, `IOS_DIST_CERT_PASSWORD`, `IOS_APP_PROVISION_BASE64`, `IOS_WIDGET_PROVISION_BASE64`, `KEYCHAIN_PASSWORD`, `ASC_KEY_ID`, `ASC_ISSUER_ID`, `ASC_PRIVATE_KEY_P8`
- Android: `ANDROID_KEYSTORE_BASE64`, `ANDROID_KEYSTORE_PASSWORD`, `ANDROID_KEY_ALIAS`, `ANDROID_KEY_PASSWORD`
