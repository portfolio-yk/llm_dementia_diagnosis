import 'package:flutter/material.dart';

class TestProvider extends ChangeNotifier {
  int _count = 0;
  int get count => _count;
  add() {
    _count++;
    notifyListeners();
  }

  subtract() {
    _count--;
    notifyListeners();
  }
}