import 'package:flutter/material.dart';

import '../models/user_model.dart';
import '../services/storage_service.dart';

class AuthProvider extends ChangeNotifier {
  UserModel? _user;
  bool _isLoggedIn = false;

  UserModel? get user => _user;
  bool get isLoggedIn => _isLoggedIn;

  void initFromStorage(StorageService storage) {
    _isLoggedIn = storage.loadIsLoggedIn();
    _user = storage.loadUser();
    if (!_isLoggedIn) _user = null;
  }

  void login({required String email}) {
    _user = UserModel(
      id: 'u1',
      name: 'Siraj User',
      email: email,
      phoneNumber: '+218 91 234 5678',
      accountNumber: '4587 2201 9910',
    );

    _isLoggedIn = true;
    StorageService.instance.saveSession(isLoggedIn: true, user: _user);
    notifyListeners();
  }

  void logout() {
    _user = null;
    _isLoggedIn = false;
    StorageService.instance.clearSession();
    notifyListeners();
  }
}
