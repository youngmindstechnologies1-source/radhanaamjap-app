import 'dart:async';
import 'package:flutter/foundation.dart';
import '../models/chant_session.dart';
import '../services/storage_service.dart';
import '../services/notification_service.dart';

class ChantProvider extends ChangeNotifier {
  final _storage = StorageService();
  final _notifications = NotificationService();

  List<ChantSession> _sessions = [];
  int _intervalMinutes = 5;
  Timer? _reminderTimer;
  DateTime? _lastChantTime;
  int _secondsToNext = 0;
  Timer? _countdownTimer;

  int get intervalMinutes => _intervalMinutes;
  int get secondsToNext => _secondsToNext;
  int get missedToday => _todaySession.missedReminders;
  int get chantCountToday => _todaySession.chantCount;
  List<ChantSession> get sessions => _sessions;

  ChantSession get _todaySession {
    final today = DateTime.now();
    final existing = _sessions.where((s) =>
      s.date.year == today.year &&
      s.date.month == today.month &&
      s.date.day == today.day
    );
    if (existing.isNotEmpty) return existing.first;
    final session = ChantSession(date: today);
    _sessions.add(session);
    return session;
  }

  Future<void> loadData() async {
    _sessions = await _storage.loadSessions();
    _intervalMinutes = await _storage.loadInterval();
    _startTimers();
    notifyListeners();
  }

  void recordChant() {
    _todaySession.chantCount++;
    _lastChantTime = DateTime.now();
    _storage.saveSessions(_sessions);
    notifyListeners();
  }

  Future<void> setInterval(int minutes) async {
    _intervalMinutes = minutes;
    await _storage.saveInterval(minutes);
    await _notifications.scheduleRepeating(minutes);
    _restartReminderTimer();
    notifyListeners();
  }

  void _startTimers() {
    _secondsToNext = _intervalMinutes * 60;
    _reminderTimer = Timer.periodic(Duration(minutes: _intervalMinutes), (_) {
      _checkMissed();
    });
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_secondsToNext > 0) {
        _secondsToNext--;
      } else {
        _secondsToNext = _intervalMinutes * 60;
      }
      notifyListeners();
    });
  }

  void _restartReminderTimer() {
    _reminderTimer?.cancel();
    _countdownTimer?.cancel();
    _startTimers();
  }

  void _checkMissed() {
    final now = DateTime.now();
    final lastChant = _lastChantTime;
    if (lastChant == null ||
        now.difference(lastChant).inMinutes >= _intervalMinutes) {
      _todaySession.missedReminders++;
      _storage.saveSessions(_sessions);
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _reminderTimer?.cancel();
    _countdownTimer?.cancel();
    super.dispose();
  }
}