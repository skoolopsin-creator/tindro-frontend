import 'package:flutter/material.dart';

class RouterNotifier extends ChangeNotifier {
  void refresh() {
    notifyListeners();
  }
}

final routerNotifier = RouterNotifier();
