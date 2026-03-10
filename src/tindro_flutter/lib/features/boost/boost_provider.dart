import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BoostProvider extends ChangeNotifier {
  bool isBoosting = false;
  int timeLeft = 0; // seconds
  Timer? _timer;

  BoostProvider() {
    _restoreBoost();
  }

  Future<void> _restoreBoost() async {
    final prefs = await SharedPreferences.getInstance();
    final endTime = prefs.getInt('boost_end_time');

    if (endTime == null) return;

    final now = DateTime.now().millisecondsSinceEpoch;
    final diff = ((endTime - now) / 1000).floor();

    if (diff > 0) {
      isBoosting = true;
      timeLeft = diff;
      _startTimer();
    } else {
      prefs.remove('boost_end_time');
    }
  }

  Future<void> startBoost(int minutes) async {
    final prefs = await SharedPreferences.getInstance();
    final endTime =
        DateTime.now().millisecondsSinceEpoch + minutes * 60 * 1000;

    await prefs.setInt('boost_end_time', endTime);

    isBoosting = true;
    timeLeft = minutes * 60;
    _startTimer();
    notifyListeners();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (timeLeft <= 1) {
        endBoost();
      } else {
        timeLeft--;
        notifyListeners();
      }
    });
  }

  Future<void> endBoost() async {
    _timer?.cancel();
    isBoosting = false;
    timeLeft = 0;

    final prefs = await SharedPreferences.getInstance();
    prefs.remove('boost_end_time');

    notifyListeners();
  }
}
