import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ShopifyProvider extends ChangeNotifier {
  List<Map<String, dynamic>> items = [];

  ShopifyProvider() {
    _loadItems(); // load saved items on startup
  }

  void addOrRemove(Map<String, dynamic> item) async {
    int index = items.indexWhere((i) => i['title'] == item['title']);
    if (index != -1) {
      items.removeAt(index);
    } else {
      items.add(item);
    }
    await _saveItems(); // save after change
    notifyListeners();
  }

  int get count => items.length;

  Future<void> _saveItems() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = jsonEncode(items);
    await prefs.setString('cart_items', jsonList);
  }

  Future<void> _loadItems() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString('cart_items');
    if (jsonString != null) {
      final decoded = jsonDecode(jsonString) as List;
      items = decoded.map((e) => Map<String, dynamic>.from(e)).toList();
      notifyListeners();
    }
  }
}
