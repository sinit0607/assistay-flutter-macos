import 'dart:ui';

/// Model representing a language supported by the application.
class QLocaleModel {
  /// The ISO 639-1 language code (e.g. "en", "bn", "es", "ko").
  final String languageCode;

  /// Optional ISO 3166-1 country / region code (e.g. "US", "IN").
  final String? countryCode;

  /// English display name (e.g. "Bengali", "English").
  final String name;

  /// Native display name (e.g. "বাংলা", "English", "Español").
  final String nativeName;

  /// Whether this language is written Right-to-Left.
  final bool isRtl;

  /// Whether this is marked as the default language in the project CMS settings.
  final bool isDefault;

  /// CMS date format string (e.g. "MMM d, y").
  final String? dateFormat;

  /// CMS number locale if configured.
  final String? numberLocale;

  const QLocaleModel({
    required this.languageCode,
    this.countryCode,
    required this.name,
    required this.nativeName,
    this.isRtl = false,
    this.isDefault = false,
    this.dateFormat,
    this.numberLocale,
  });

  /// Converts to Flutter standard [Locale].
  Locale get locale => countryCode != null && countryCode!.isNotEmpty
      ? Locale(languageCode, countryCode)
      : Locale(languageCode);

  /// Text direction for this language.
  TextDirection get textDirection => isRtl ? TextDirection.rtl : TextDirection.ltr;

  @override
  String toString() => 'QLocaleModel($languageCode, name: $name, isDefault: $isDefault)';
}

