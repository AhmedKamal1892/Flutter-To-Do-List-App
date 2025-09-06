import 'package:flutter/material.dart';

class FavouriteModel extends ChangeNotifier {
  List<String> favouriteList = [];
  void addFavourite(String favouriteItem) {
    favouriteList.add(favouriteItem);
    notifyListeners();
  }

  void removeFavourite(String favouriteItem) {
    favouriteList.remove(favouriteItem);
    notifyListeners();
  }
}
