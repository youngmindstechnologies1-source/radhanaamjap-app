import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/chant_session.dart';

class StorageService {
  static const _sessionKey = 'chant_sessions';
  static const _intervalKey = 'reminder_interval';

  Future<List<ChantSession>> loadSessions() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_sessionKey) ?? [];
    return raw.map((e) => ChantSession.fromJson(jsonDecode(e))).toList();
  }

  Future<void> saveSessions(List<ChantSession> sessions) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = sessions.map((e) => jsonEncode(e.toJson())).toList();
    await prefs.setStringList(_sessionKey, raw);
  }

  Future<int> loadInterval() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_intervalKey) ?? 5;
  }

  Future<void> saveInterval(int minutes) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_intervalKey, minutes);
  }
}