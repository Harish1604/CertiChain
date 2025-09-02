import 'package:flutter/material.dart';
import '../services/storage_service.dart';

class AppStateProvider extends ChangeNotifier {
  final StorageService _storageService = StorageService.instance;

  bool _isLoading = false;
  bool _isFirstLaunch = true;
  String? _errorMessage;
  bool _isAuthenticated = false;

  // Getters
  bool get isLoading => _isLoading;
  bool get isFirstLaunch => _isFirstLaunch;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _isAuthenticated;

  // Initialize app state
  Future<void> initialize() async {
    setLoading(true);

    try {
      _isFirstLaunch = _storageService.isFirstLaunch;
      _isAuthenticated = true; // Simplified for demo
      clearError();
    } catch (e) {
      setError('Failed to initialize app: $e');
    } finally {
      setLoading(false);
    }
  }

  // Complete first launch
  Future<void> completeFirstLaunch() async {
    await _storageService.setFirstLaunchComplete();
    _isFirstLaunch = false;
    notifyListeners();
  }

  // Sign out
  Future<void> signOut() async {
    _isAuthenticated = false;
    notifyListeners();
  }

  // Utility methods
  void setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void setError(String error) {
    _errorMessage = error;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}