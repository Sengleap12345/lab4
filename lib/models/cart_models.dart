import 'package:flutter/foundation.dart';

class CartModel extends ChangeNotifier {
  final List<String> _items = [];

  List<String> get items => _items;

  int get totalItems => _items.length;

  void addItem(String item) {
    _items.add(item);
    notifyListeners(); // 🔔 updates UI automatically
  }
}
