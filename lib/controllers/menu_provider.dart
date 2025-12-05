import 'package:flutter/material.dart';
import 'package:interview_task/models/itemss.dart';
import 'package:interview_task/services/Api_service.dart';

class MenuProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  MenuResponse? _menuResponse;
  bool _isLoading = true;
  String? _error;

  MenuResponse? get menuResponse => _menuResponse;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadMenu() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.fetchMenu();
      if (response != null) {
        _menuResponse = response;
        _error = null;
      } else {
        _error = "Failed to load menu";
      }
    } catch (e) {
      _error = "Error loading menu: $e";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void reset() {
    _menuResponse = null;
    _isLoading = true;
    _error = null;
    notifyListeners();
  }
}

