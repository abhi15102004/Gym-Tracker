import 'workout.dart';

class WorkoutSession {
  final String id;
  final String name;
  final DateTime date;
  final List<Workout> exercises;

  WorkoutSession({
    required this.id,
    required this.name,
    required this.date,
    required this.exercises,
  });

  int get totalExercises => exercises.length;

  int get totalSets =>
      exercises.fold(0, (sum, e) => sum + e.totalSets);

  double get totalVolume =>
      exercises.fold(0, (sum, e) => sum + e.volume);

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'date': date.toIso8601String(),
      'exercises': exercises.map((e) => e.toJson()).toList(),
    };
  }

  factory WorkoutSession.fromJson(Map<String, dynamic> json) {
    return WorkoutSession(
      id: json['id'],
      name: json['name'],
      date: DateTime.parse(json['date']),
      exercises: (json['exercises'] as List)
          .map((e) => Workout.fromJson(e))
          .toList(),
    );
  }
}