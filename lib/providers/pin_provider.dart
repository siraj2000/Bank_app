import 'package:flutter/material.dart';

import '../services/storage_service.dart';

class PinProvider extends ChangeNotifier {
  String? _storedPin;
  int _failedAttempts = 0;

  bool get hasPin => (_storedPin ?? '').isNotEmpty;
  int get failedAttempts => _failedAttempts;

  void initFromStorage(StorageService storage) {
    _storedPin = storage.loadAppPin();
  }

  Future<void> savePin(String pin) async {
    _storedPin = pin;
    _failedAttempts = 0;
    await StorageService.instance.saveAppPin(pin);
    notifyListeners();
  }

  bool verifyPin(String pin) {
    final ok = pin == _storedPin;
    if (!ok) {
      _failedAttempts += 1;
      notifyListeners();
    } else {
      _failedAttempts = 0;
      notifyListeners();
    }
    return ok;
  }

  void resetAttempts() {
    _failedAttempts = 0;
    notifyListeners();
  }

  Future<void> clearPin() async {
    _storedPin = null;
    _failedAttempts = 0;
    await StorageService.instance.clearAppPin();
    notifyListeners();
  }
}
