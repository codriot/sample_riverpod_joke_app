import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/constants/app_routes.dart';
import 'dart:async';

/// Splash Screen - Uygulama açılış ekranı
/// flutter_animate ile animasyonlu logo gösterir sonra ana ekrana geçer
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // 3 saniye sonra ana ekrana geç
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        context.go(AppRoutes.jokes);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo (Emoji) - flutter_animate ile animasyonlar
            Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 20, offset: const Offset(0, 10)),
                    ],
                  ),
                  child: const Center(child: Text('🎭', style: TextStyle(fontSize: 64))),
                )
                .animate()
                .fadeIn(begin: 0.0, duration: 600.ms, curve: Curves.easeIn)
                .scale(
                  begin: const Offset(0.92, 0.92),
                  end: const Offset(1.0, 1.0),
                  duration: 600.ms,
                  curve: Curves.easeOut,
                )
                .then(delay: 100.ms)
                .shimmer(duration: 800.ms, color: Colors.white.withOpacity(0.3)),

            const SizedBox(height: 40),

            // Uygulama adı - Slide animasyonu
            ShaderMask(
                  shaderCallback: (bounds) => const LinearGradient(
                    colors: [
                      Color(0xFFE0E0E0), // Açık gümüş
                      Color(0xFFFFFFFF), // Beyaz
                      Color(0xFFC0C0C0), // Gümüş
                      Color(0xFFE8E8E8), // Açık gri
                    ],
                    stops: [0.0, 0.3, 0.6, 1.0],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ).createShader(bounds),
                  child: const Text(
                    'Espri Uygulaması',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1.5,
                      shadows: [Shadow(color: Colors.black26, offset: Offset(2, 2), blurRadius: 4)],
                    ),
                  ),
                )
                .animate()
                .fadeIn(begin: 0.0, delay: 300.ms, duration: 600.ms)
                .slideX(begin: -1.0, end: 0.0, duration: 800.ms, curve: Curves.easeOut),

            const SizedBox(height: 15),

            // Alt başlık - Gecikmeli slide animasyonu
            ShaderMask(
                  shaderCallback: (bounds) => const LinearGradient(
                    colors: [Color(0xFFD0D0D0), Color(0xFFFFFFFF), Color(0xFFB8B8B8)],
                    stops: [0.0, 0.5, 1.0],
                  ).createShader(bounds),
                  child: Text(
                    'Clean Architecture & Riverpod',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white,
                      letterSpacing: 0.8,
                      shadows: [
                        Shadow(color: Colors.black.withOpacity(0.3), offset: const Offset(1, 1), blurRadius: 2),
                      ],
                    ),
                  ),
                )
                .animate()
                .fadeIn(begin: 0.0, delay: 500.ms, duration: 600.ms)
                .slideX(begin: -1.0, end: 0.0, duration: 800.ms, curve: Curves.easeOut),
          ],
        ),
      ),
    );
  }
}
