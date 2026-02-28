import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:device_preview/device_preview.dart';
import 'core/constants/app_colors.dart';
import 'features/splash/splash_page.dart';

void main() {
  // 1. Jalankan ProviderScope di paling atas untuk Riverpod
  runApp(
    ProviderScope(
      // 2. Bungkus dengan DevicePreview
      child: DevicePreview(
        // Aktifkan hanya di mode debug
        enabled: false,
        // Builder akan menjalankan MyApp
        builder: (context) => const TTSSApp(),
      ),
    ),
  );
}

class TTSSApp extends ConsumerWidget {
  const TTSSApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: 'TTSS Maritime App',
      debugShowCheckedModeBanner: false,

      // --- Konfigurasi Device Preview ---
      // Ini wajib ada supaya ukuran layar di preview sinkron
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,

      // ----------------------------------
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: AppColors.primaryNavy,
        // Menggunakan font default sistem yang bersih (Inter/Roboto)
        fontFamily: 'SF Pro Display', // Jika Abang ada font custom
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primaryNavy,
          primary: AppColors.primaryNavy,
          surface: const Color(
            0xFFF1F5F9,
          ), // Slate background yang lebih modern
        ),
        // Kustomisasi global untuk AppBar agar seragam
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.primaryNavy,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: false,
        ),
      ),

      // Halaman pertama: SplashPage
      home: const SplashPage(),
    );
  }
}
