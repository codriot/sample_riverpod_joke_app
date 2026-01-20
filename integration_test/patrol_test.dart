import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:patrol/patrol.dart';
import 'package:sample/main.dart';
import 'package:sample/core/config/flavor_config.dart';
import 'package:sample/core/models/flavor.dart';
import 'package:sample/core/dependency_injection.dart';
import 'package:sample/presentation/widgets/joke_card.dart';

void main() {
  patrolTest('Uygulama akışı: Splash -> Ana Ekran -> Filtreleme -> Espri Detay', ($) async {
    // 1. Dependency Injection ve Config kurulumu
    // Test ortamında FlavorConfig ve GetIt kurulumunu yapıyoruz.
    // Eger zaten kurulmussa (multiple tests) hata almamak icin kontrol ekliyoruz.
    if (!FlavorConfig.isInitialized) {
      FlavorConfig.initialize(Flavor.development);
    }

    try {
      setupDependencyInjection();
    } catch (_) {
      // GetIt zaten initialize edilmiş olabilir, testi bozmaz.
    }

    // 2. Uygulamayı başlat
    // MyApp widget'ını Riverpod ProviderScope ile sarmalayarak yüklüyoruz
    await $.pumpWidgetAndSettle(const ProviderScope(child: MyApp()));

    // 3. Splash Screen Kontrolü
    // Uygulama ilk açıldığında Splash Screen görünmeli. Logo (🎭) kontrolü yapıyoruz.
    await $.waitUntilVisible($('🎭'));

    // 4. Ana Ekrana Geçişi Bekle
    // Splash screen 3 saniye sürüyor. '🎭 Espri Uygulaması' başlığı görünene kadar bekliyoruz.
    // waitUntilVisible: Patrol'un en güçlü yanlarından biri, asenkron geçişleri kolayca bekler.
    await $.waitUntilVisible($(Text('🎭 Espri Uygulaması')), timeout: const Duration(seconds: 10));

    // 5. Verilerin Yüklenmesini Bekle
    // Shimmer animasyonları bittikten sonra en az bir JokeCard görünmeli.
    await $.waitUntilVisible($(JokeCard), timeout: const Duration(seconds: 10));

    // 6. Bir Espri Kartına Tıklayıp Punchline'ı Gör
    // İlk karta dokunuyoruz.
    await $(JokeCard).at(0).tap();
    await $.pumpAndSettle();

    // Punchline açıldığında '👆 Cevabı görmek için tıkla' ipucu kaybolmalı.
    // Görünürlük ikonu 'visible' durumuna geçer.
    await $.waitUntilVisible($(Icons.visibility));

    // 7. Kategori Filtreleme Testi
    // Üstteki kategori çiplerinden 'Tümü' dışındakine (at(1)) tıklıyoruz.
    final secondChip = $(FilterChip).at(1);
    if (await secondChip.exists) {
      await secondChip.tap();
      await $.pumpAndSettle();

      // Filtreleme sonrası listenin yenilendiğini ve hala kart olduğunu doğrula
      await $.waitUntilVisible($(JokeCard), timeout: const Duration(seconds: 5));
    }

    // 8. Kapatma
    // Karta tekrar tıklayarak punchline'ı gizle
    await $(JokeCard).at(0).tap();
    await $.pumpAndSettle();

    // İpucunun tekrar göründüğünü doğrula
    await $.waitUntilVisible($('👆 Cevabı görmek için tıkla'));
  });
}
