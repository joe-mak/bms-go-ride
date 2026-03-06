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

  List<String> _username = [
    'ภัทรพล มรรคหิรัญ',
    'อ้วนชัย ไพลบูลย์',
    'มิคไทร ใจดี',
    'โอมมี่ ขยี้ใจ'
  ];
  List<String> get username => _username;
  set username(List<String> value) {
    _username = value;
  }

  void addToUsername(String value) {
    username.add(value);
  }

  void removeFromUsername(String value) {
    username.remove(value);
  }

  void removeAtIndexFromUsername(int index) {
    username.removeAt(index);
  }

  void updateUsernameAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    username[index] = updateFn(_username[index]);
  }

  void insertAtIndexInUsername(int index, String value) {
    username.insert(index, value);
  }

  bool _showSummaryBar = false;
  bool get showSummaryBar => _showSummaryBar;
  set showSummaryBar(bool value) {
    _showSummaryBar = value;
  }

  bool _hasBooking = false;
  bool get hasBooking => _hasBooking;
  set hasBooking(bool value) {
    _hasBooking = value;
  }
}
