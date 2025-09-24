import 'package:flutter/material.dart';

class DropdownProvider with ChangeNotifier {
  final Map<String, String> _selectedItems = {};

  String getSelectedItem(String key) => _selectedItems[key] ?? '';

  void setSelectedItem(String key, String value) {
    _selectedItems[key] = value;
    notifyListeners();
  }

    void clearAllDropdowns() {
    _selectedItems.clear();
    notifyListeners();
  }

  void clearSelectedItem(String key) {
    _selectedItems[key] = "";
    notifyListeners();
  }
}
