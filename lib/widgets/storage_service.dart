import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/certificate_model.dart';
import '../utils/constants.dart';

class StorageService {
  static final StorageService _instance = StorageService._internal();
  static StorageService get instance => _instance;
  StorageService._internal();

  SharedPreferences? _prefs;
  Future<void> init() async => _prefs = await SharedPreferences.getInstance();

  // Generic getters/setters
  Future<void> setString(String key, String value) async => _prefs?.setString(key, value);
  String? getString(String key) => _prefs?.getString(key);
  Future<void> setBool(String key, bool value) async => _prefs?.setBool(key, value);
  bool getBool(String key, {bool defaultValue = false}) => _prefs?.getBool(key) ?? defaultValue;

  // Certificate storage
  Future<void> saveCertificates(List<Certificate> certificates) async {
    final jsonList = certificates.map((c) => c.toJson()).toList();
    await setString('certificates', jsonEncode(jsonList));
  }
  Future<List<Certificate>> getCertificates() async {
    final data = getString('certificates');
    if (data != null) {
      try {
        final List<dynamic> decoded = jsonDecode(data);
        return decoded.map((m) => Certificate.fromJson(m)).toList();
      } catch (_) {}
    }
    return [];
  }

  // App launch flag
  bool get isFirstLaunch => getBool(AppConstants.isFirstLaunchKey, defaultValue: true);
  Future<void> setFirstLaunchComplete() async => setBool(AppConstants.isFirstLaunchKey, false);

  // Dark mode flag
  bool get isDarkMode => getBool(AppConstants.darkModeKey, defaultValue: true);
  Future<void> setDarkMode(bool isDark) async => setBool(AppConstants.darkModeKey, isDark);
}
