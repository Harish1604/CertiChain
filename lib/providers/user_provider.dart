import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier {
  bool _isLoading = false;
  String? _errorMessage;

  final String _name = 'Demo User';
  final String _email = 'demo@certichain.app';
  final String _walletAddress = '0x1234...ABCD';

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isLoggedIn => true;
  String get displayName => _name;
  String get email => _email;
  String get walletAddress => _walletAddress;
  String get userInitials {
    final parts = _name.split(' ');
    return parts.length >= 2
        ? parts[0][0] + parts[1][0]
        : parts[0][0];
  }

  Future<void> initialize() async {
    await Future.delayed(const Duration(milliseconds: 300));
  }

  Future<void> refresh() async {
    await Future.delayed(const Duration(milliseconds: 200));
  }

  void setLoading(bool val) {
    _isLoading = val;
    notifyListeners();
  }

  void setError(String err) {
    _errorMessage = err;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
