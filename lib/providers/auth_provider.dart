import 'package:flutter/foundation.dart';
import '../models/user_model.dart';
import '../core/utils/auth_helper.dart';
import '../core/constants/app_constants.dart';

class AuthProvider with ChangeNotifier {
  User? _user;
  bool _isGuest = false;
  bool _isLoading = true;

  User? get user => _user;
  bool get isAuthenticated => _user != null && !_isGuest;
  bool get isGuest => _isGuest;
  bool get isLoading => _isLoading;

  Future<void> checkAuthStatus() async {
    _isLoading = true;
    notifyListeners();

    final user = await AuthHelper.getUser();
    final isGuest = await AuthHelper.isGuestUser();

    if (user != null) {
      _user = user;
      _isGuest = false;
    } else if (isGuest) {
      _isGuest = true;
      _user = User(
        id: AppConstants.guestUserId,
        mobileNumber: '+0000000000',
        name: 'Guest User',
        isGuest: true,
      );
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> login(String mobileNumber, String password) async {
    _isLoading = true;
    notifyListeners();

    // Simulate API call
    await Future.delayed(Duration(seconds: 2));

    _user = User(
      id: 'user_${DateTime.now().millisecondsSinceEpoch}',
      mobileNumber: mobileNumber,
      name: 'Authenticated User',
    );

    await AuthHelper.saveUser(_user!);
    _isGuest = false;

    _isLoading = false;
    notifyListeners();
  }

  Future<void> register(
      String mobileNumber, String password, String name) async {
    _isLoading = true;
    notifyListeners();

    // Simulate API call
    await Future.delayed(Duration(seconds: 2));

    _user = User(
      id: 'user_${DateTime.now().millisecondsSinceEpoch}',
      mobileNumber: mobileNumber,
      name: name,
    );

    await AuthHelper.saveUser(_user!);
    _isGuest = false;

    _isLoading = false;
    notifyListeners();
  }

  Future<void> setGuestUser() async {
    await AuthHelper.setGuestUser();
    _isGuest = true;
    _user = User(
      id: AppConstants.guestUserId,
      mobileNumber: '+0000000000',
      name: 'Guest User',
      isGuest: true,
    );
    notifyListeners();
  }

  Future<void> logout() async {
    await AuthHelper.logout();
    _user = null;
    _isGuest = false;
    notifyListeners();
  }
}
