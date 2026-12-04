
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ThemePrefs {
  static const _storage = FlutterSecureStorage();
  static const _key = 'app_theme_mode';

  // Load saved theme preference.
  // Default to Dark Mode if no preference exists.
  static Future<bool> loadThemeMode() async {
    final value = await _storage.read(key: _key);

    if (value == null) {
      return true;
    }

    return value == 'dark';
  }

  // Save the selected theme preference securely.
  static Future<void> saveThemeMode(bool isDarkMode) async {
    await _storage.write(
      key: _key,
      value: isDarkMode ? 'dark' : 'light',
    );
  }
}
