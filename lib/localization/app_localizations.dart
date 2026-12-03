import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:qlib/qlib.dart';

import 'languages/language_en.dart';
export 'app_locale_keys.dart';

/// Standard Flutter localizations delegate and translation registry.
class AppLocalizations {
  final Locale locale;

  const AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// All localization delegates required by MaterialApp.
  static List<LocalizationsDelegate<dynamic>> get localizationsDelegates => [
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ];

  /// Configured default [Locale] for this project.
  static const Locale defaultLocale = Locale('en');

  /// All supported [Locale]s.
  static const List<Locale> supportedLocales = [
    Locale('en'),
  ];

  /// Detailed metadata for all supported languages.
  static const List<QLocaleModel> supportedLanguages = [
    QLocaleModel(
      languageCode: 'en',
      name: "English",
      nativeName: "English",
      isRtl: false,
      isDefault: true,
      dateFormat: "MMM d, y",
      numberLocale: null,
    ),
  ];

  /// In-memory translations registry mapping language codes to key-value pairs.
  static final Map<String, Map<String, String>> translations = {
    'en': enLanguage,
  };

  /// Translates [key] with optional parameter interpolation.
  String translate(String key, [Map<String, dynamic>? args]) {
    return QLocalization.instance.translate(key, args: args);
  }
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return AppLocalizations.supportedLocales
        .any((l) => l.languageCode == locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(AppLocalizations(locale));
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
