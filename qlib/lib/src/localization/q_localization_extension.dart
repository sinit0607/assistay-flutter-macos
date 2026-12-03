import 'package:flutter/widgets.dart';
import 'q_localization.dart';

/// Extension methods on [BuildContext] for easy localization access.
extension QLocalizationContextExtension on BuildContext {
  /// Translates [key] using [QLocalization.instance].
  String tr(String key, [Map<String, dynamic>? args]) =>
      QLocalization.instance.translate(key, context: this, args: args);

  /// Translates [text] if it is a known key; otherwise returns [text] as-is.
  String localize(String text) =>
      QLocalization.instance.localize(text, context: this);

  /// Current active [Locale].
  Locale get qCurrentLocale => QLocalization.instance.currentLocale;

  /// Current active language ISO code (e.g. "en", "bn").
  String get qCurrentLanguageCode => QLocalization.instance.currentLanguageCode;

  /// Whether current language is RTL.
  bool get qIsRtl => QLocalization.instance.isRtl;

  /// Current text direction (LTR or RTL).
  TextDirection get qTextDirection => QLocalization.instance.textDirection;

  /// Changes application locale.
  Future<bool> setLocale(Locale locale) =>
      QLocalization.instance.setLocale(locale);

  /// Changes application locale by language code string.
  Future<bool> setLanguageCode(String code) =>
      QLocalization.instance.setLanguageCode(code);
}

/// Extension methods on [String] for translation lookups.
extension QStringLocalizationExtension on String {
  /// Translates this string as a translation key.
  String get tr => QLocalization.instance.translate(this);

  /// Translates this string with parameter interpolation.
  String trArgs([Map<String, dynamic>? args]) =>
      QLocalization.instance.translate(this, args: args);

  /// Translates this string if it is a translation key; passes through if not.
  String get localize => QLocalization.instance.localize(this);
}

