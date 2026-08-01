import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/workout_session.dart';

class StorageService {
  static const String sessionKey = 'workout_sessions';

  /// Save all workout sessions
  static Future<void> saveSessions(
    List<WorkoutSession> sessions,
  ) async {
    final prefs = await SharedPreferences.getInstance();

    final List<String> sessionList = sessions
        .map((session) => jsonEncode(session.toJson()))
        .toList();

    await prefs.setStringList(
      sessionKey,
      sessionList,
    );
  }

  /// Load all workout sessions
  static Future<List<WorkoutSession>> loadSessions() async {
    final prefs = await SharedPreferences.getInstance();

    final List<String>? sessionList =
        prefs.getStringList(sessionKey);

    if (sessionList == null) {
      return [];
    }

    return sessionList
        .map(
          (item) => WorkoutSession.fromJson(
            jsonDecode(item),
          ),
        )
        .toList();
  }

  /// Delete all stored sessions
  static Future<void> clearSessions() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(sessionKey);
  }
}