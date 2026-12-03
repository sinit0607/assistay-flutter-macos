// lib/src/constants/default_themes.dart
import 'package:flutter/material.dart';
import '../models/chart_theme.dart';

/// Predefined themes for charts.
class DefaultThemes {
  DefaultThemes._();

  /// Default light theme with blue accent.
  static ChartTheme get light => ChartTheme.defaultLight();

  /// Default dark theme with blue accent.
  static ChartTheme get dark => ChartTheme.defaultDark();

  /// Material Design 3 light theme.
  static ChartTheme get material3Light {
    return ChartTheme(
      primaryColor: const Color(0xFF6750A4),
      backgroundColor: const Color(0xFFFFFBFE),
      textColor: const Color(0xFF1C1B1F),
      gridColor: const Color(0xFF79747E).withOpacity(0.2),
      borderColor: const Color(0xFF79747E).withOpacity(0.3),
      accentColor: const Color(0xFF6750A4).withOpacity(0.8),
      titleStyle: const TextStyle(
        color: Color(0xFF1C1B1F),
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      labelStyle: const TextStyle(
        color: Color(0xFF49454F),
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ),
      tooltipStyle: const TextStyle(
        color: Color(0xFFFFFBFE),
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ),
    );
  }

  /// Material Design 3 dark theme.
  static ChartTheme get material3Dark {
    return ChartTheme(
      primaryColor: const Color(0xFFD0BCFF),
      backgroundColor: const Color(0xFF141218),
      textColor: const Color(0xFFE6E1E5),
      gridColor: const Color(0xFF938F99).withOpacity(0.2),
      borderColor: const Color(0xFF938F99).withOpacity(0.3),
      accentColor: const Color(0xFFD0BCFF).withOpacity(0.8),
      titleStyle: const TextStyle(
        color: Color(0xFFE6E1E5),
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      labelStyle: const TextStyle(
        color: Color(0xFFCAC4D0),
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ),
      tooltipStyle: const TextStyle(
        color: Color(0xFF141218),
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ),
    );
  }

  /// Corporate blue theme.
  static ChartTheme get corporate {
    return ChartTheme(
      primaryColor: const Color(0xFF1B4B73),
      backgroundColor: const Color(0xFFFFFFFF),
      textColor: const Color(0xFF2C3E50),
      gridColor: const Color(0xFF2C3E50).withOpacity(0.1),
      borderColor: const Color(0xFF2C3E50).withOpacity(0.2),
      accentColor: const Color(0xFF3498DB),
      titleStyle: const TextStyle(
        color: Color(0xFF1B4B73),
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
      labelStyle: const TextStyle(
        color: Color(0xFF2C3E50),
        fontSize: 11,
        fontWeight: FontWeight.w500,
      ),
      tooltipStyle: const TextStyle(
        color: Colors.white,
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  /// Vibrant colorful theme.
  static ChartTheme get vibrant {
    return ChartTheme(
      primaryColor: const Color(0xFFE91E63),
      backgroundColor: const Color(0xFFFAFAFA),
      textColor: const Color(0xFF212121),
      gridColor: const Color(0xFF9E9E9E).withOpacity(0.3),
      borderColor: const Color(0xFF9E9E9E).withOpacity(0.4),
      accentColor: const Color(0xFFFF5722),
      titleStyle: const TextStyle(
        color: Color(0xFF212121),
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
      labelStyle: const TextStyle(
        color: Color(0xFF424242),
        fontSize: 12,
        fontWeight: FontWeight.normal,
      ),
      tooltipStyle: const TextStyle(
        color: Colors.white,
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  /// Minimal monochrome theme.
  static ChartTheme get minimal {
    return ChartTheme(
      primaryColor: const Color(0xFF000000),
      backgroundColor: const Color(0xFFFFFFFF),
      textColor: const Color(0xFF000000),
      gridColor: const Color(0xFF000000).withOpacity(0.1),
      borderColor: const Color(0xFF000000).withOpacity(0.2),
      accentColor: const Color(0xFF666666),
      titleStyle: const TextStyle(
        color: Color(0xFF000000),
        fontSize: 16,
        fontWeight: FontWeight.w300,
        letterSpacing: 0.5,
      ),
      labelStyle: const TextStyle(
        color: Color(0xFF666666),
        fontSize: 12,
        fontWeight: FontWeight.w300,
      ),
      tooltipStyle: const TextStyle(
        color: Colors.white,
        fontSize: 12,
        fontWeight: FontWeight.w400,
      ),
    );
  }

  /// Nature-inspired green theme.
  static ChartTheme get nature {
    return ChartTheme(
      primaryColor: const Color(0xFF2E7D32),
      backgroundColor: const Color(0xFFF1F8E9),
      textColor: const Color(0xFF1B5E20),
      gridColor: const Color(0xFF4CAF50).withOpacity(0.2),
      borderColor: const Color(0xFF4CAF50).withOpacity(0.3),
      accentColor: const Color(0xFF66BB6A),
      titleStyle: const TextStyle(
        color: Color(0xFF1B5E20),
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      labelStyle: const TextStyle(
        color: Color(0xFF2E7D32),
        fontSize: 12,
        fontWeight: FontWeight.normal,
      ),
      tooltipStyle: const TextStyle(
        color: Colors.white,
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  /// Ocean-inspired blue theme.
  static ChartTheme get ocean {
    return ChartTheme(
      primaryColor: const Color(0xFF0277BD),
      backgroundColor: const Color(0xFFE1F5FE),
      textColor: const Color(0xFF01579B),
      gridColor: const Color(0xFF03A9F4).withOpacity(0.2),
      borderColor: const Color(0xFF03A9F4).withOpacity(0.3),
      accentColor: const Color(0xFF29B6F6),
      titleStyle: const TextStyle(
        color: Color(0xFF01579B),
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      labelStyle: const TextStyle(
        color: Color(0xFF0277BD),
        fontSize: 12,
        fontWeight: FontWeight.normal,
      ),
      tooltipStyle: const TextStyle(
        color: Colors.white,
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  /// All available themes.
  static Map<String, ChartTheme> get all => {
    'light': light,
    'dark': dark,
    'material3Light': material3Light,
    'material3Dark': material3Dark,
    'corporate': corporate,
    'vibrant': vibrant,
    'minimal': minimal,
    'nature': nature,
    'ocean': ocean,
  };

  /// Get theme by name, defaults to light if not found.
  static ChartTheme getByName(String name) {
    return all[name] ?? light;
  }
}
