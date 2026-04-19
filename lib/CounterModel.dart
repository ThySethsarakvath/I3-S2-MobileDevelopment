import 'package:flutter/foundation.dart';

class CounterModel extends ChangeNotifier {
  int _value = 0;
  final List<int> _history = [0];

  int get value => _value;
  List<int> get history => List.unmodifiable(_history);

  void increment() {
    _value++;
    _history.add(_value);
    notifyListeners();
  }

  void decrement() {
    _value--;
    _history.add(_value);
    notifyListeners();
  }

  void reset() {
    _value = 0;
    _history.add(_value);
    notifyListeners();
  }
}