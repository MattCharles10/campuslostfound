import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/platform_utils.dart';

class StorageService {
  // Web storage fallback (rarely needed since shared_preferences_web works well)
  static final Map<String, String> _webFallbackStorage = {};
  
  static Future<void> saveString(String key, String value) async {
    if (PlatformUtils.isWeb) {
      // For web - shared_preferences_web 2.4.3 handles this perfectly
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(key, value);
      } catch (e) {
        // Fallback - rarely needed with the updated package
        print('Web storage error: $e - using fallback');
        _webFallbackStorage[key] = value;
      }
    } else {
      // For mobile platforms
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(key, value);
    }
  }
  
  static Future<String?> getString(String key) async {
    if (PlatformUtils.isWeb) {
      // For web - shared_preferences_web 2.4.3 provides full support
      try {
        final prefs = await SharedPreferences.getInstance();
        return prefs.getString(key);
      } catch (e) {
        // Fallback
        print('Web storage read error: $e - using fallback');
        return _webFallbackStorage[key];
      }
    } else {
      // For mobile platforms
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString(key);
    }
  }
  
  static Future<void> delete(String key) async {
    if (PlatformUtils.isWeb) {
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.remove(key);
      } catch (e) {
        _webFallbackStorage.remove(key);
      }
    } else {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(key);
    }
  }
  
  static Future<void> clear() async {
    if (PlatformUtils.isWeb) {
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.clear();
      } catch (e) {
        _webFallbackStorage.clear();
      }
    } else {
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();
    }
  }
  
  static Future<void> saveObject(String key, Map<String, dynamic> object) async {
    await saveString(key, jsonEncode(object));
  }
  
  static Future<Map<String, dynamic>?> getObject(String key) async {
    final jsonString = await getString(key);
    if (jsonString != null) {
      return jsonDecode(jsonString);
    }
    return null;
  }
}