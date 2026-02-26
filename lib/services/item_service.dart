import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../models/shooping_item.dart';

class ItemService extends ChangeNotifier {
  final _uuid = const Uuid();

  final List<ShoopingItem> _items = [];

  List<ShoopingItem> get pendingItems =>
      _items.where((item) => item.status == ItemStatus.pending).toList();

  List<ShoopingItem> get boughtItems =>
      _items.where((item) => item.status == ItemStatus.bought).toList();

  void addItem(String name, {bool urgent = false}) {
    _items.add(
      ShoopingItem(
        id: _uuid.v4(),
        name: name.trim(),
        urgent: urgent,
        status: ItemStatus.pending,
      ),
    );
    notifyListeners();
  }

  void deleteItem(String id) {
    _items.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  void toggleBought(String id) {
    final itemIndex = _items.indexWhere((item) => item.id == id);
    if (itemIndex != -1) {
      final item = _items[itemIndex];
      final isBought = item.status == ItemStatus.bought;
      _items[itemIndex] = item.copyWith(
        status: isBought ? ItemStatus.pending : ItemStatus.bought,
        boughtAt: isBought ? null : DateTime.now(),
      );
      notifyListeners();
    }
  }
}
