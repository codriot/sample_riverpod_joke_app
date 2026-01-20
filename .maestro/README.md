# 🎭 Maestro Test Dokümantasyonu

Bu klasör, Espri Uygulaması için Maestro UI testlerini içerir.

## 📋 Test Dosyaları

### 1. `app_flow_test.yaml` - Ana Akış Testi
Uygulamanın temel kullanıcı akışını test eder:
- ✅ Splash screen kontrolü
- ✅ Ana ekran yüklenmesi
- ✅ Espri kartlarının görüntülenmesi
- ✅ Punchline açma/kapama
- ✅ Kategori filtreleme
- ✅ Scroll işlemleri
- ✅ Pull-to-refresh

### 2. `category_filter_test.yaml` - Kategori Filtreleme Testi
Kategori filtreleme özelliğini detaylı test eder:
- ✅ Tüm kategoriler arasında geçiş
- ✅ Her kategori için liste yüklenmesi
- ✅ Filtreleme sonrası UI güncellemesi

### 3. `joke_card_interaction_test.yaml` - Espri Kartı Etkileşim Testi
Espri kartlarıyla etkileşimi test eder:
- ✅ Karta tıklama
- ✅ Punchline açma
- ✅ Punchline kapama
- ✅ Birden fazla kart etkileşimi

### 4. `pull_to_refresh_test.yaml` - Yenileme Testi
Pull-to-refresh özelliğini test eder:
- ✅ Aşağı kaydırma ile yenileme
- ✅ Birden fazla yenileme
- ✅ Animasyon kontrolü

## 🚀 Kurulum

### Maestro Kurulumu (macOS)

```bash
# Homebrew ile kurulum
curl -Ls "https://get.maestro.mobile.dev" | bash

# Veya Homebrew kullanarak
brew tap mobile-dev-inc/tap
brew install maestro
```

### PATH Ayarı

Kurulumdan sonra, shell config dosyanıza ekleyin:

```bash
export PATH="$PATH":"$HOME/.maestro/bin"
```

Sonra terminali yeniden başlatın veya:

```bash
source ~/.zshrc  # veya ~/.bashrc
```

## 🧪 Testleri Çalıştırma

### Tüm Testleri Çalıştır

```bash
maestro test .maestro/
```

### Tek Bir Test Çalıştır

```bash
# Ana akış testi
maestro test .maestro/app_flow_test.yaml

# Kategori filtreleme testi
maestro test .maestro/category_filter_test.yaml

# Espri kartı etkileşim testi
maestro test .maestro/joke_card_interaction_test.yaml

# Pull-to-refresh testi
maestro test .maestro/pull_to_refresh_test.yaml
```

### Continuous Mode (Geliştirme için)

Test dosyasını her değiştirdiğinizde otomatik çalıştırır:

```bash
maestro test --continuous .maestro/app_flow_test.yaml
```

### Debug Mode

Daha detaylı log çıktısı için:

```bash
maestro test --debug .maestro/app_flow_test.yaml
```

## 📱 Cihaz Seçimi

### iOS Simulator

```bash
# Simulator listesini görüntüle
xcrun simctl list devices

# Belirli bir simulator'da çalıştır
maestro test --device "iPhone 15 Pro" .maestro/app_flow_test.yaml
```

### Android Emulator

```bash
# Emulator listesini görüntüle
adb devices

# Belirli bir cihazda çalıştır
maestro test --device emulator-5554 .maestro/app_flow_test.yaml
```

### Fiziksel Cihaz

```bash
# USB ile bağlı cihazda çalıştır
maestro test --device <device-id> .maestro/app_flow_test.yaml
```

## 🎥 Kayıt ve Raporlama

### Video Kaydı

```bash
maestro test --record .maestro/app_flow_test.yaml
```

Video `~/.maestro/tests/` klasörüne kaydedilir.

### HTML Raporu

```bash
maestro test --format html .maestro/
```

## 🔧 Önemli Notlar

### App ID Ayarı

Test dosyalarındaki `appId` değerini projenizin gerçek bundle ID'si ile değiştirin:

```yaml
appId: com.example.sample  # Bunu değiştirin!
```

Bundle ID'yi şuradan bulabilirsiniz:
- iOS: `ios/Runner.xcodeproj/project.pbxproj`
- Android: `android/app/build.gradle`

### Widget ID'leri

Daha güvenilir testler için widget'larınıza `key` ekleyin:

```dart
// Örnek
JokeCard(
  key: Key('joke_card_$index'),
  joke: joke,
)
```

Sonra testte kullanın:

```yaml
- tapOn:
    id: "joke_card_0"
```

## 📚 Maestro Komutları Referansı

### Temel Komutlar

- `launchApp` - Uygulamayı başlat
- `tapOn` - Bir elemente tıkla
- `assertVisible` - Elementin görünür olduğunu doğrula
- `assertNotVisible` - Elementin görünür olmadığını doğrula
- `scroll` - Scroll yap
- `swipe` - Swipe hareketi yap
- `inputText` - Metin gir
- `waitForAnimationToEnd` - Animasyonun bitmesini bekle

### Gelişmiş Komutlar

- `runFlow` - Koşullu akış çalıştır
- `repeat` - Komutları tekrarla
- `evalScript` - JavaScript kodu çalıştır
- `takeScreenshot` - Ekran görüntüsü al

## 🐛 Sorun Giderme

### "App not found" hatası

```bash
# Uygulamanın yüklü olduğundan emin olun
flutter run
```

### Maestro bulunamıyor

```bash
# PATH kontrolü
echo $PATH | grep maestro

# Tekrar yükle
export PATH="$PATH":"$HOME/.maestro/bin"
```

### Test çok yavaş

```bash
# Timeout değerlerini artırın
- assertVisible:
    text: "..."
    timeout: 20000  # 20 saniye
```

## 📖 Daha Fazla Bilgi

- [Maestro Dokümantasyonu](https://maestro.mobile.dev/)
- [Maestro GitHub](https://github.com/mobile-dev-inc/maestro)
- [Maestro Slack Community](https://join.slack.com/t/mobile-dev-inc/shared_invite/zt-1w6j6x4z0-...)

---

**Not:** Bu testler, uygulamanızın mevcut durumuna göre yazılmıştır. Widget ID'leri ve text değerleri değişirse testleri güncelleyin.
