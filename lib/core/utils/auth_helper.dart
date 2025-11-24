import 'package:shared_preferences/shared_preferences.dart';
import '../../models/user_model.dart';
import '../constants/app_constants.dart';

class AuthHelper {
  static Future<void> saveUser(User user) async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = {
      'id': user.id,
      'mobileNumber': user.mobileNumber,
      'name': user.name,
      'isGuest': user.isGuest,
    };
    await prefs.setString(AppConstants.authKey, _encodeUserJson(userJson));
  }

  static String _encodeUserJson(Map<String, dynamic> userJson) {
    return '${userJson['id']}|${userJson['mobileNumber']}|${userJson['name']}|${userJson['isGuest']}';
  }

  static Map<String, dynamic> _decodeUserJson(String encoded) {
    final parts = encoded.split('|');
    return {
      'id': parts[0],
      'mobileNumber': parts[1],
      'name': parts[2],
      'isGuest': parts[3] == 'true',
    };
  }

  static Future<User?> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userData = prefs.getString(AppConstants.authKey);
    if (userData != null) {
      try {
        final userJson = _decodeUserJson(userData);
        return User(
          id: userJson['id'] ?? 'user_123',
          mobileNumber: userJson['mobileNumber'] ?? '+1234567890',
          name: userJson['name'] ?? 'Authenticated User',
          isGuest: userJson['isGuest'] ?? false,
        );
      } catch (e) {
        print('Error parsing user data: $e');
        return null;
      }
    }
    return null;
  }

  static Future<void> setGuestUser() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(AppConstants.guestKey, true);
  }

  static Future<bool> isGuestUser() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(AppConstants.guestKey) ?? false;
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(AppConstants.authKey);
    await prefs.remove(AppConstants.guestKey);
  }
}