import 'package:flutter/material.dart';

class WorkoutSummaryCard extends StatelessWidget {
  final int workouts;
  final double volume;

  const WorkoutSummaryCard({
    super.key,
    required this.workouts,
    required this.volume,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _item(
              Icons.fitness_center,
              workouts.toString(),
              "Workouts",
              Colors.blue,
            ),
            _item(
              Icons.local_fire_department,
              "${volume.toStringAsFixed(0)} kg",
              "Volume",
              Colors.orange,
            ),
          ],
        ),
      ),
    );
  }

  Widget _item(
      IconData icon,
      String value,
      String label,
      Color color,
      ) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.15),
          child: Icon(icon, color: color),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        Text(label),
      ],
    );
  }
}