import '../models/workout.dart';

class AnalyticsService {
  static Map<String, dynamic> calculate(List<Workout> workouts) {
    final totalWorkouts = workouts.length;

    double totalVolume = 0;
    double maxWeight = 0;

    final Map<String, int> muscleGroups = {};

    for (final workout in workouts) {
      totalVolume += workout.volume;

      // ✅ Updated logic: check each set for max weight
      for (final set in workout.sets) {
        if (set.weight > maxWeight) {
          maxWeight = set.weight;
        }
      }

      muscleGroups.update(
        workout.muscleGroup,
        (value) => value + 1,
        ifAbsent: () => 1,
      );
    }

    return {
      'totalWorkouts': totalWorkouts,
      'totalVolume': totalVolume,
      'maxWeight': maxWeight,
      'muscleGroups': muscleGroups,
    };
  }
}
