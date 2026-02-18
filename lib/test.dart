import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lite_storage/lite_storage.dart';
import 'package:google_fonts/google_fonts.dart';

import 'splash/splash_view.dart';
import 'splash/splash_controller.dart';
import 'home/home_controller.dart';
import 'home/home_view.dart';
import 'agenda/agenda_controller.dart';
import 'summary/summary_controller.dart';
import 'profile/profile_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LiteStorage.init();

  // Note: Gemini initialization is in SplashController

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Schedule App AI',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark, // Always dark for futuristic aesthetic
      theme: _buildFuturisticTheme(Brightness.light),
      darkTheme: _buildFuturisticTheme(Brightness.dark),
      initialRoute: '/splash',
      getPages: [
        GetPage(
          name: '/splash',
          page: () => const SplashView(),
          binding: BindingsBuilder(() {
            Get.put(SplashController());
          }),
        ),
        GetPage(
          name: '/home',
          page: () => const HomeView(),
          binding: BindingsBuilder(() {
            Get.lazyPut(() => HomeController());
            Get.lazyPut(() => AgendaController());
            Get.lazyPut(() => SummaryController());
            Get.lazyPut(() => ProfileController());
          }),
        ),
      ],
    );
  }

  ThemeData _buildFuturisticTheme(Brightness brightness) {
    final baseTheme = ThemeData(brightness: brightness);
    final isDark = brightness == Brightness.dark;

    // Cosmic Color Palette
    const primaryBlue = Color(0xFF3D8BFF);
    const secondaryPurple = Color(0xFF8A4BFF);
    const darkBg = Color(0xFF0F1219);
    const glassSurface = Color(0x1AFFFFFF);

    return baseTheme.copyWith(
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryBlue,
        brightness: brightness,
        primary: primaryBlue,
        secondary: secondaryPurple,
        surface: isDark ? darkBg : Colors.white,
      ),
      scaffoldBackgroundColor: isDark ? darkBg : Colors.grey[50],
      textTheme: GoogleFonts.outfitTextTheme(baseTheme.textTheme).copyWith(
        displayLarge: GoogleFonts.orbitron(
          textStyle: baseTheme.textTheme.displayLarge,
          fontWeight: FontWeight.bold,
          color: isDark ? Colors.white : Colors.black87,
        ),
        titleLarge: GoogleFonts.orbitron(
          textStyle: baseTheme.textTheme.titleLarge,
          fontWeight: FontWeight.w600,
          color: primaryBlue,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: glassSurface,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.orbitron(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: primaryBlue,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryBlue,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 8,
          shadowColor: primaryBlue.withAlpha(128),
        ),
      ),
    );
  }
}
