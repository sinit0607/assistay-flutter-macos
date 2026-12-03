import 'package:flutter/material.dart';
import '../utils/q_local_storage.dart';
import 'q_locale_model.dart';

/// Central localization manager for Kuick Studio Flutter applications.
/// Provides reactive locale switching, local storage persistence, and
/// translation lookups with automatic fallback to the default language.
class QLocalization extends ChangeNotifier {
  static final QLocalization instance = QLocalization._internal();

  QLocalization._internal();

  static const String storageKey = 'app_language_code';

  Locale? _currentLocale;
  Locale _defaultLocale = const Locale('en');
  List<Locale> _supportedLocales = const [Locale('en')];
  List<QLocaleModel> _supportedLanguages = const [];
  Map<String, Map<String, String>> _translations = const {};
  bool _isInitialized = false;

  /// Current active [Locale].
  Locale get currentLocale => _currentLocale ?? _defaultLocale;

  /// ISO language code of the current active locale (e.g. "en", "bn").
  String get currentLanguageCode => currentLocale.languageCode;

  /// The project's configured default [Locale].
  Locale get defaultLocale => _defaultLocale;

  /// List of all supported [Locale]s in the project.
  List<Locale> get supportedLocales => List.unmodifiable(_supportedLocales);

  /// List of all supported [QLocaleModel] metadata objects.
  List<QLocaleModel> get supportedLanguages => List.unmodifiable(_supportedLanguages);

  /// All registered translation maps grouped by language code.
  Map<String, Map<String, String>> get translations => _translations;

  /// Whether [init] has been completed.
  bool get isInitialized => _isInitialized;

  /// Whether the currently active language is Right-to-Left (RTL).
  bool get isRtl {
    final lang = _supportedLanguages.firstWhere(
      (m) => m.languageCode == currentLanguageCode,
      orElse: () => QLocaleModel(
        languageCode: currentLanguageCode,
        name: '',
        nativeName: '',
        isRtl: false,
      ),
    );
    return lang.isRtl;
  }

  /// Current text direction based on whether the active language is RTL.
  TextDirection get textDirection => isRtl ? TextDirection.rtl : TextDirection.ltr;

  /// Initializes the localization manager with project settings and translation dictionaries.
  /// Automatically restores the user's previously chosen language from [QLocalStorage].
  Future<void> init({
    required Locale defaultLocale,
    required List<Locale> supportedLocales,
    List<QLocaleModel>? supportedLanguages,
    Map<String, Map<String, String>>? translations,
  }) async {
    _defaultLocale = defaultLocale;
    _supportedLocales = supportedLocales.isNotEmpty ? supportedLocales : [defaultLocale];
    _supportedLanguages = supportedLanguages ?? const [];
    _translations = translations ?? const {};

    try {
      final savedCode = await QLocalStorage().readData(key: storageKey);
      if (savedCode != null && savedCode.isNotEmpty) {
        final matched = _findMatchingLocale(savedCode);
        if (matched != null) {
          _currentLocale = matched;
          _isInitialized = true;
          notifyListeners();
          return;
        }
      }
    } catch (e) {
      // Local storage read error or not available; fallback to default
    }

    _currentLocale = defaultLocale;
    _isInitialized = true;
    notifyListeners();
  }

  /// Changes the application's active language to [newLocale] and persists the preference.
  /// Rebuilds any widget tree listening to this instance (e.g. [QLocalizationBuilder]).
  Future<bool> setLocale(Locale newLocale) async {
    final matched = _findMatchingLocale(newLocale.languageCode);
    if (matched == null) {
      debugPrint('[QLocalization] Attempted to set unsupported locale: ${newLocale.languageCode}');
      return false;
    }

    if (_currentLocale?.languageCode == matched.languageCode) {
      return true;
    }

    _currentLocale = matched;

    try {
      await QLocalStorage().writeData(
        key: storageKey,
        value: matched.languageCode,
      );
    } catch (e) {
      debugPrint('[QLocalization] Error persisting locale to local storage: $e');
    }

    notifyListeners();
    return true;
  }

  /// Changes the active language by its ISO code (e.g. "en", "bn", "es").
  Future<bool> setLanguageCode(String code) async {
    final matched = _findMatchingLocale(code);
    if (matched != null) {
      return setLocale(matched);
    }
    return false;
  }

  /// Translates [key] using the active language's dictionary.
  /// If the translation is missing in the active language, falls back to the default language.
  /// If missing in both, returns [key].
  /// Optionally replaces placeholders like `{name}` or `{count}` if [args] are provided.
  String translate(String key, {BuildContext? context, Map<String, dynamic>? args}) {
    if (key.isEmpty) return key;

    final langCode = currentLanguageCode;
    String? value = _translations[langCode]?[key];

    // Fallback to default locale if missing in active locale
    if ((value == null || value.isEmpty) && langCode != _defaultLocale.languageCode) {
      value = _translations[_defaultLocale.languageCode]?[key];
    }

    // Fallback to key itself if no translation found
    String result = value ?? key;

    if (args != null && args.isNotEmpty) {
      args.forEach((k, v) {
        result = result.replaceAll('{$k}', v.toString());
      });
    }

    return result;
  }

  /// Convenience method for widgets whose text might either be a localization key
  /// or a plain text literal. If [text] exists in the translation dictionary, returns
  /// its translation; otherwise passes [text] through unchanged.
  String localize(String text, {BuildContext? context}) {
    if (text.isEmpty) return text;
    if (isKeyExists(text)) {
      return translate(text, context: context);
    }
    return text;
  }

  /// Checks whether [key] exists in the active or default language dictionary.
  bool isKeyExists(String key) {
    if (key.isEmpty) return false;
    final inCurrent = _translations[currentLanguageCode]?.containsKey(key) ?? false;
    if (inCurrent) return true;
    return _translations[_defaultLocale.languageCode]?.containsKey(key) ?? false;
  }

  Locale? _findMatchingLocale(String languageCode) {
    for (final loc in _supportedLocales) {
      if (loc.languageCode.toLowerCase() == languageCode.toLowerCase()) {
        return loc;
      }
    }
    return null;
  }
}

