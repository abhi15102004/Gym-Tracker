import 'package:shared_preferences/shared_preferences.dart';

import '../models/workout_session.dart';
import '../services/storage_service.dart';

class DashboardService {
  // Total workouts
  static Future<int> getTotalWorkouts() async {
    final List<WorkoutSession> workouts =
        await StorageService.loadSessions();

    return workouts.length;
  }

  // Current body weight
  static Future<String> getCurrentWeight() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('currentWeight') ?? "--";
  }

  // Total lifted volume
  static Future<double> getTotalVolume() async {
    final List<WorkoutSession> workouts =
        await StorageService.loadSessions();

    double total = 0;

    for (final workout in workouts) {
      total += workout.totalVolume;
    }

    return total;
  }

  // Current workout streak
  static Future<int> getWorkoutStreak() async {
    final List<WorkoutSession> workouts =
        await StorageService.loadSessions();

    if (workouts.isEmpty) return 0;

    workouts.sort(
      (a, b) => b.date.compareTo(a.date),
    );

    int streak = 1;

    for (int i = 0; i < workouts.length - 1; i++) {
      final current = workouts[i].date;
      final next = workouts[i + 1].date;

      final difference =
          current.difference(next).inDays;

      if (difference == 1) {
        streak++;
      } else if (difference > 1) {
        break;
      }
    }

    return streak;
  }
}