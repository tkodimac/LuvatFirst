import 'package:flutter/material.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  /// Page State (or Local/Page — either is fine for now)
  int _userAge = 0;
  int get userAge => _userAge;
  set userAge(int value) {
    _userAge = value;
  }

  DateTime? _birthDate = DateTime.fromMillisecondsSinceEpoch(1767304740000);
  DateTime? get birthDate => _birthDate;
  set birthDate(DateTime? value) {
    _birthDate = value;
  }
}
