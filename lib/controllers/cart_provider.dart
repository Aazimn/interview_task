import 'package:flutter/material.dart';

class CartProvider extends ChangeNotifier {

  Map<int, int> _dishQuantities = {};
  

  Map<int, int> _pendingQuantities = {};

  Map<int, int> get dishQuantities => _dishQuantities;
  Map<int, int> get pendingQuantities => _pendingQuantities;

 
  int get totalCartItems {
    return _dishQuantities.values.fold<int>(0, (sum, qty) => sum + qty);
  }


  int get totalPendingItems {
    return _pendingQuantities.values.fold<int>(0, (sum, qty) => sum + qty);
  }

  
  void updateQuantity(int dishId, int delta) {
    _dishQuantities[dishId] = (_dishQuantities[dishId] ?? 0) + delta;
    if (_dishQuantities[dishId]! < 0) {
      _dishQuantities[dishId] = 0;
    }
    notifyListeners();
  }


  void updatePendingQuantity(int dishId, int delta) {
    _pendingQuantities[dishId] = (_pendingQuantities[dishId] ?? 0) + delta;
    if (_pendingQuantities[dishId]! < 0) {
      _pendingQuantities[dishId] = 0;
    }
    notifyListeners();
  }

 
  void addPendingItemsToCart() {
    _pendingQuantities.forEach((dishId, quantity) {
      if (quantity > 0) {
        _dishQuantities[dishId] = (_dishQuantities[dishId] ?? 0) + quantity;
      }
    });
    _pendingQuantities.clear();
    notifyListeners();
  }


  void clearCart() {
    _dishQuantities.clear();
    notifyListeners();
  }

 
  void clearPending() {
    _pendingQuantities.clear();
    notifyListeners();
  }


  int getTotalQuantity(int dishId) {
    return (_dishQuantities[dishId] ?? 0) + (_pendingQuantities[dishId] ?? 0);
  }


  int getCartQuantity(int dishId) {
    return _dishQuantities[dishId] ?? 0;
  }


  int getPendingQuantity(int dishId) {
    return _pendingQuantities[dishId] ?? 0;
  }
}

