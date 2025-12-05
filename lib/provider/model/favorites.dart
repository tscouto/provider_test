import 'package:bloc_dart/provider/model/favorite_item.dart';
import 'package:flutter/widgets.dart';

class ModelFavoriteList with ChangeNotifier{
  final List<ModelFavoriteItem> items = [];

  void add(ModelFavoriteItem item) {
    items.add(item);
    notifyListeners();
  }

  void removeById(int id) {
    items.removeWhere((i) => i.id == id);
    notifyListeners();
  }

  void removebyIndex(int index) {
    items.removeAt(index);
    notifyListeners();
  }
ModelFavoriteItem? getById(int id) {
  for (var item in items) {
    if (item.id == id) return item;
  }
  return null;
}
  int get count => items.length;
}