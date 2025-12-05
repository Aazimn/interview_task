import 'package:flutter/material.dart';

class CartProvider extends ChangeNotifier {
  // Cart quantities (items actually in cart)
  Map<int, int> _dishQuantities = {};
  
  // Pending quantities (items selected but not yet added to cart)
  Map<int, int> _pendingQuantities = {};

  Map<int, int> get dishQuantities => _dishQuantities;
  Map<int, int> get pendingQuantities => _pendingQuantities;

  // Get total items in cart
  int get totalCartItems {
    return _dishQuantities.values.fold<int>(0, (sum, qty) => sum + qty);
  }

  // Get total pending items
  int get totalPendingItems {
    return _pendingQuantities.values.fold<int>(0, (sum, qty) => sum + qty);
  }

  // Update cart quantity
  void updateQuantity(int dishId, int delta) {
    _dishQuantities[dishId] = (_dishQuantities[dishId] ?? 0) + delta;
    if (_dishQuantities[dishId]! < 0) {
      _dishQuantities[dishId] = 0;
    }
    notifyListeners();
  }

  // Update pending quantity
  void updatePendingQuantity(int dishId, int delta) {
    _pendingQuantities[dishId] = (_pendingQuantities[dishId] ?? 0) + delta;
    if (_pendingQuantities[dishId]! < 0) {
      _pendingQuantities[dishId] = 0;
    }
    notifyListeners();
  }

  // Add all pending items to cart
  void addPendingItemsToCart() {
    _pendingQuantities.forEach((dishId, quantity) {
      if (quantity > 0) {
        _dishQuantities[dishId] = (_dishQuantities[dishId] ?? 0) + quantity;
      }
    });
    _pendingQuantities.clear();
    notifyListeners();
  }

  // Clear cart
  void clearCart() {
    _dishQuantities.clear();
    notifyListeners();
  }

  // Clear pending items
  void clearPending() {
    _pendingQuantities.clear();
    notifyListeners();
  }

  // Get quantity for a dish (cart + pending)
  int getTotalQuantity(int dishId) {
    return (_dishQuantities[dishId] ?? 0) + (_pendingQuantities[dishId] ?? 0);
  }

  // Get cart quantity only
  int getCartQuantity(int dishId) {
    return _dishQuantities[dishId] ?? 0;
  }

  // Get pending quantity only
  int getPendingQuantity(int dishId) {
    return _pendingQuantities[dishId] ?? 0;
  }
}

