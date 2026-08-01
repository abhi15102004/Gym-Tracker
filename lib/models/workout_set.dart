class WorkoutSet {
  final double weight;
  final int reps;

  WorkoutSet({
    required this.weight,
    required this.reps,
  });

  Map<String, dynamic> toJson() {
    return {
      'weight': weight,
      'reps': reps,
    };
  }

  factory WorkoutSet.fromJson(Map<String, dynamic> json) {
    return WorkoutSet(
      weight: (json['weight'] as num).toDouble(),
      reps: json['reps'],
    );
  }

  double get volume => weight * reps;
}