import 'workout_set.dart';

class Workout {
  final String id;
  final String exercise;
  final String muscleGroup;
  final DateTime date;
  final List<WorkoutSet> sets;

  Workout({
    required this.id,
    required this.exercise,
    required this.muscleGroup,
    required this.date,
    required this.sets,
  });

  double get volume =>
      sets.fold(0, (sum, set) => sum + set.volume);

  int get totalSets => sets.length;

  int get totalReps =>
      sets.fold(0, (sum, set) => sum + set.reps);

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'exercise': exercise,
      'muscleGroup': muscleGroup,
      'date': date.toIso8601String(),
      'sets': sets.map((e) => e.toJson()).toList(),
    };
  }

  factory Workout.fromJson(Map<String, dynamic> json) {
    return Workout(
      id: json['id'],
      exercise: json['exercise'],
      muscleGroup: json['muscleGroup'],
      date: DateTime.parse(json['date']),
      sets: (json['sets'] as List)
          .map((e) => WorkoutSet.fromJson(e))
          .toList(),
    );
  }
}