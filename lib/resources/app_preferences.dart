import 'package:dosebuddy/resources/general_imports.dart';

class SP {
  static SharedPreferences? prefs;

  static Future<void> init() async {
    prefs = await SharedPreferences.getInstance();
  }

  // -------------------- THEME MODE --------------------
  static Future<void> setThemeMode(ThemeMode theme) async {
    String value = theme == ThemeMode.dark
        ? "dark"
        : theme == ThemeMode.light
        ? "light"
        : "system";
    await prefs?.setString("themeMode", value);
  }

  static ThemeMode getThemeMode() {
    String? value = prefs?.getString("themeMode");
    return value == "dark"
        ? ThemeMode.dark
        : value == "light"
        ? ThemeMode.light
        : ThemeMode.system;
  }

  // -------------------- LOGIN STATE --------------------
  static Future<void> setIsLoggedIn(bool isLoggedIn) async {
    await prefs?.setBool("is_logged_in", isLoggedIn);
  }

  static bool getIsLoggedIn() {
    return prefs?.getBool("is_logged_in") ?? false;
  }

  // -------------------- DEVICE ID --------------------
  static Future<void> setDeviceId(String deviceId) async {
    await prefs?.setString("device_id", deviceId);
  }

  static String? getDeviceId() {
    return prefs?.getString("device_id");
  }

  static Future<void> removeDeviceId() async {
    await prefs?.remove("device_id");
  }

  // -------------------- PASSCODE --------------------
  static Future<void> setPasscode(String passcode) async {
    await prefs?.setString("passcode", passcode);
  }

  static String? getPasscode() {
    return prefs?.getString("passcode");
  }

  static Future<void> removePasscode() async {
    await prefs?.remove("passcode");
  }

  // -------------------- CLEAR AUTH DATA --------------------
  static Future<void> clearAuthData() async {
    await removeDeviceId();
    await removePasscode();
    await setIsLoggedIn(false);
  }
}
