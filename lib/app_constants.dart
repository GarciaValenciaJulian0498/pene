import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Paleta principal
  static const Color backgroundDark   = Color(0xFF1A1A1E);  // fondo principal
  static const Color surfaceDark      = Color(0xFF242428);  // tarjetas / modales
  static const Color surfaceElevated  = Color(0xFF2E2E34);  // cards elevadas
  static const Color borderSubtle     = Color(0xFF3A3A42);  // bordes sutiles

  // Texto
  static const Color textPrimary      = Color(0xFFF5F5F7);
  static const Color textSecondary    = Color(0xFF8E8E99);
  static const Color textDisabled     = Color(0xFF555560);

  // Acento naranja vibrante
  static const Color accent           = Color(0xFFFF6B2B);
  static const Color accentLight      = Color(0xFFFF8F5E);
  static const Color accentDark       = Color(0xFFCC4E15);
  static const Color accentSurface    = Color(0xFF2A1A10);  // bg sutil naranja

  // Estado
  static const Color success          = Color(0xFF34C759);
  static const Color warning          = Color(0xFFFFCC00);
  static const Color error            = Color(0xFFFF3B30);
  static const Color info             = Color(0xFF0A84FF);

  // SM-2 niveles de dominio
  static const Color domainNew        = Color(0xFF555560);
  static const Color domainLearning   = Color(0xFF0A84FF);
  static const Color domainReview     = Color(0xFFFFCC00);
  static const Color domainMastered   = Color(0xFF34C759);
}

class AppSpacing {
  AppSpacing._();

  static const double xs   = 4.0;
  static const double sm   = 8.0;
  static const double md   = 16.0;
  static const double lg   = 24.0;
  static const double xl   = 32.0;
  static const double xxl  = 48.0;
  static const double xxxl = 64.0;
}

class AppRadius {
  AppRadius._();

  static const double sm   = 8.0;
  static const double md   = 12.0;
  static const double lg   = 16.0;
  static const double xl   = 24.0;
  static const double full = 999.0;
}

class AppDurations {
  AppDurations._();

  static const Duration fast    = Duration(milliseconds: 150);
  static const Duration normal  = Duration(milliseconds: 300);
  static const Duration slow    = Duration(milliseconds: 500);
  static const Duration xslow   = Duration(milliseconds: 800);
}