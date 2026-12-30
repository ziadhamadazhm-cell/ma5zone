import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ClockController extends ChangeNotifier {
  Timer? _timer;

  String _currentTime = '';

  String get currentTime => _currentTime;

  ClockController() {
    _updateTime();

    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _updateTime());
  }

  void _updateTime() {
    _currentTime = DateFormat('hh:mm:ss a').format(DateTime.now());
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
