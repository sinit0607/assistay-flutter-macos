import 'package:shared_preferences/shared_preferences.dart';

class QLocalStorage {
  static QLocalStorage? _instance;
  SharedPreferences? _prefs;

  // Private constructor for singleton
  QLocalStorage._internal();

  // Factory constructor
  factory QLocalStorage() {
    _instance ??= QLocalStorage._internal();
    return _instance!;
  }

  /// Common getter for SharedPreferences instance
  Future<SharedPreferences> get _getInstance async {
    _prefs ??= await SharedPreferences.getInstance();
    return _prefs!;
  }

  /// Write data to local storage using SharedPreferences
  Future<void> writeData({required String key, required String value}) async {
    try {
      final prefs = await _getInstance;
      await prefs.setString(key, value);
    } catch (e) {
      print('Error writing to local storage: $e');
      rethrow;
    }
  }

  /// Read data from local storage using SharedPreferences
  Future<String?> readData({required String key}) async {
    try {
      final prefs = await _getInstance;
      return prefs.getString(key);
    } catch (e) {
      print('Error reading from local storage: $e');
      rethrow;
    }
  }

  /// Delete data from local storage using SharedPreferences
  Future<void> deleteData({required String key}) async {
    try {
      final prefs = await _getInstance;
      await prefs.remove(key);
    } catch (e) {
      print('Error deleting from local storage: $e');
      rethrow;
    }
  }

  /// Clear all data from local storage using SharedPreferences
  Future<void> clearAllData() async {
    try {
      final prefs = await _getInstance;
      await prefs.clear();
    } catch (e) {
      print('Error clearing local storage: $e');
      rethrow;
    }
  }
}
