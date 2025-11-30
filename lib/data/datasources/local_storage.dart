import 'package:isar/isar.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/location_model.dart';
import '../../domain/entities/location.dart';

class LocalStorage {
  static late SharedPreferences _prefs;
  static late Isar _isar;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    
    if (Isar.instanceNames.isEmpty) {
      _isar = await Isar.open(
        [
          LocationModelSchema,
        ],
        inspector: true,
      );
    } else {
      _isar = Isar.getInstance()!;
    }
  }

  static Isar get isar => _isar;
  static SharedPreferences get prefs => _prefs;

  // Location Storage
  static Future<void> saveLocation(LocationModel location) async {
    await _isar.writeTxn(() async {
      await _isar.locationModels.put(location);
    });
  }

  static Future<LocationModel?> getCurrentLocation() async {
    return await _isar.locationModels
        .where()
        .isCurrentLocationEqualTo(true)
        .findFirst();
  }

  static Future<List<LocationModel>> getSavedLocations() async {
    return await _isar.locationModels.where().findAll();
  }

  static Future<void> deleteLocation(int id) async {
    await _isar.writeTxn(() async {
      await _isar.locationModels.delete(id);
    });
  }

  // Settings Storage
  static Future<void> setBool(String key, bool value) async {
    await _prefs.setBool(key, value);
  }

  static bool getBool(String key, {bool defaultValue = false}) {
    return _prefs.getBool(key) ?? defaultValue;
  }

  static Future<void> setString(String key, String value) async {
    await _prefs.setString(key, value);
  }

  static String getString(String key, {String defaultValue = ''}) {
    return _prefs.getString(key) ?? defaultValue;
  }

  static Future<void> setInt(String key, int value) async {
    await _prefs.setInt(key, value);
  }

  static int getInt(String key, {int defaultValue = 0}) {
    return _prefs.getInt(key) ?? defaultValue;
  }

  // App Settings
  static bool get isDarkMode => getBool('is_dark_mode');
  static Future<void> setDarkMode(bool value) => setBool('is_dark_mode', value);

  static bool get notificationsEnabled => getBool('notifications_enabled', defaultValue: true);
  static Future<void> setNotificationsEnabled(bool value) => setBool('notifications_enabled', value);

  static bool get ttsEnabled => getBool('tts_enabled', defaultValue: true);
  static Future<void> setTTSEnabled(bool value) => setBool('tts_enabled', value);

  static String get selectedLanguage => getString('selected_language', defaultValue: 'bn');
  static Future<void> setSelectedLanguage(String value) => setString('selected_language', value);

  static String get selectedRegion => getString('selected_region', defaultValue: 'kolkata');
  static Future<void> setSelectedRegion(String value) => setString('selected_region', value);

  static bool get isPremium => getBool('is_premium');
  static Future<void> setPremium(bool value) => setBool('is_premium', value);

  // First launch tracking
  static bool get isFirstLaunch => getBool('is_first_launch', defaultValue: true);
  static Future<void> setFirstLaunchComplete() => setBool('is_first_launch', false);
}