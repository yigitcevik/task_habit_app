import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // --- ANA RENKLER ---
  static const Color primary = Color(0xFF00695C);
  static const Color secondary = Color(0xFFE65100);

  // --- ARKA PLANLAR ---
  static const Color scaffoldLight = Color(0xFFF4F7F6);
  static const Color scaffoldDark = Color(0xFF121212);
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color cardDark = Color(0xFF1E1E1E);

  // --- KENARLIK VE GİRİŞLER ---
  static const Color borderLight = Color(0xFFE0E0E0);
  static const Color borderDark = Color(0xFF424242);
  static const Color inputLight = Color(0xFFFFFFFF);
  static const Color inputDark = Color(0xFF2C2C2C);

  // --- METİN VE İKON RENKLERİ ---
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color iconGrey = Color(0xFF9E9E9E);

  // --- DURUM RENKLERİ ---
  static const Color success = Color(0xFF2E7D32);
  static const Color error = Color(0xFFD32F2F);
  static const Color warning = Color(0xFFF57C00);

  // --- ÖNCELİK (Priority) RENKLERİ ---
  static const Color priorityHigh = Color(0xFFEF5350);
  static const Color priorityMedium = Color(0xFFFFA726);
  static const Color priorityLow = Color(0xFF66BB6A);

  // --- GENEL UI ---
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color transparent = Colors.transparent;

  // Gölge
  static Color shadow = Colors.black.withOpacity(0.1);
  static Color shadowLow = Colors.black.withOpacity(0.05);
}
