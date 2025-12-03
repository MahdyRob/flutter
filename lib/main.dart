
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'pages/home_page.dart';
import 'pages/services_page.dart';
import 'pages/portfolio_page.dart';
import 'pages/testimonials_page.dart';
import 'pages/about_page.dart';
import 'pages/contact_page.dart';

// Main App
void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const PrivéApp(),
    ),
  );
}

class ThemeProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  ThemeMode get themeMode => _themeMode;

  void toggleTheme() {
    _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }
}

class PrivéApp extends StatelessWidget {
  const PrivéApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (context, state) => const HomePage()),
        GoRoute(path: '/services', builder: (context, state) => const ServicesPage()),
        GoRoute(path: '/portfolio', builder: (context, state) => const PortfolioPage()),
        GoRoute(path: '/testimonials', builder: (context, state) => const TestimonialsPage()),
        GoRoute(path: '/about', builder: (context, state) => const AboutPage()),
        GoRoute(path: '/contact', builder: (context, state) => const ContactPage()),
      ],
    );

    const primarySeedColor = Color(0xFFB76E79); // Rose Gold
    final textTheme = TextTheme(
      displayLarge: GoogleFonts.playfairDisplay(fontSize: 57, fontWeight: FontWeight.bold, color: const Color(0xFF36454F)),
      titleLarge: GoogleFonts.playfairDisplay(fontSize: 22, fontWeight: FontWeight.w500, color: const Color(0xFF36454F)),
      bodyMedium: GoogleFonts.lato(fontSize: 14, color: const Color(0xFF483C32)),
    );

    final lightTheme = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primarySeedColor,
        brightness: Brightness.light,
        primary: primarySeedColor,
        secondary: const Color(0xFFEAC7C7), // Blush
        background: const Color(0xFFF7E7CE), // Champagne
        surface: const Color(0xFFFFFFF0), // Ivory
        onPrimary: Colors.white,
        onSecondary: const Color(0xFF36454F),
        onBackground: const Color(0xFF36454F),
        onSurface: const Color(0xFF36454F),
        onError: Colors.red,
      ),
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: const Color(0xFFF7E7CE), // Champagne
        foregroundColor: const Color(0xFF36454F), // Charcoal
        elevation: 0,
        titleTextStyle: GoogleFonts.playfairDisplay(fontSize: 24, fontWeight: FontWeight.bold),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.white,
          backgroundColor: primarySeedColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          textStyle: GoogleFonts.lato(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ),
    );

    return MaterialApp.router(
      title: 'Privé By Nahila Hedayet',
      theme: lightTheme,
      darkTheme: lightTheme, // Same theme for now
      themeMode: Provider.of<ThemeProvider>(context).themeMode,
      routerConfig: router,
    );
  }
}
