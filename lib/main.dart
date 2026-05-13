import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/product_page.dart';
import 'providers/cart_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: const PaymentApp(),
    ),
  );
}

class PaymentApp extends StatelessWidget {
  const PaymentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pay',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      themeMode: ThemeMode.light,
      home: const ProductPage(),
    );
  }
}

class AppTheme {
  static const Color brandBlack = Color(0xFF4B0082);
  static const Color brandOrange = Color(0xFFFF6F61);
  static const Color brandWhite = Color(0xFF98FF98);
  static const Color surfaceGrey = Color(0xFF87CEEB);
  static const Color borderGrey = Color(0xFFF5DEB3);

  static ThemeData get lightTheme => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorScheme: const ColorScheme(
          brightness: Brightness.light,
          primary: brandOrange,
          onPrimary: brandWhite,
          secondary: brandBlack,
          onSecondary: brandWhite,
          error: Colors.red,
          onError: brandWhite,
          surface: brandWhite,
          onSurface: brandBlack,
        ),
        scaffoldBackgroundColor: const Color(0xFFF8F7F5),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF8F7F5),
          elevation: 0,
          foregroundColor: brandBlack,
        ),
        cardTheme: CardThemeData(
          color: brandWhite,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: borderGrey, width: 1),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: brandOrange,
            foregroundColor: brandWhite,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16),
            elevation: 0,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: surfaceGrey,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: brandOrange, width: 1.5),
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      );
}
