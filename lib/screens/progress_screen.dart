import 'package:flutter/material.dart';

class ProgressScreen extends StatelessWidget {
  final int totalWorkouts;

  const ProgressScreen({
    super.key,
    this.totalWorkouts = 0,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Progress 📈",
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 25),

          Card(
            child: ListTile(
              leading: const Icon(Icons.fitness_center),
              title: const Text("Total Workouts"),
              trailing: Text(
                "$totalWorkouts",
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          const Card(
            child: ListTile(
              leading: Icon(Icons.local_fire_department),
              title: Text("Workout Streak"),
              trailing: Text(
                "Coming Soon",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),

          const SizedBox(height: 12),

          const Card(
            child: ListTile(
              leading: Icon(Icons.monitor_weight),
              title: Text("Current Weight"),
              trailing: Text(
                "Coming Soon",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),

          const SizedBox(height: 12),

          const Card(
            child: ListTile(
              leading: Icon(Icons.emoji_events),
              title: Text("Personal Records"),
              trailing: Text(
                "Coming Soon",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}