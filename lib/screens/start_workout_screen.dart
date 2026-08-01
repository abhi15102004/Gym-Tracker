import 'package:flutter/material.dart';

import '../widgets/workout_builder/exercise_card.dart';

class StartWorkoutScreen extends StatefulWidget {
  const StartWorkoutScreen({super.key});

  @override
  State<StartWorkoutScreen> createState() =>
      _StartWorkoutScreenState();
}

class _StartWorkoutScreenState
    extends State<StartWorkoutScreen> {
  final List<String> selectedExercises = [
    "Bench Press",
  ];

  final List<String> exerciseList = [
    "Bench Press",
    "Incline Bench Press",
    "Machine Chest Press",
    "Shoulder Press",
    "Lateral Raise",
    "Lat Pulldown",
    "Barbell Row",
    "Deadlift",
    "Squat",
    "Leg Press",
    "Bicep Curl",
    "Tricep Pushdown",
  ];

  void addExercise() async {
    final String? exercise =
        await showModalBottomSheet<String>(
      context: context,
      builder: (_) {
        return ListView.builder(
          itemCount: exerciseList.length,
          itemBuilder: (context, index) {
            return ListTile(
              title: Text(exerciseList[index]),
              onTap: () {
                Navigator.pop(
                    context, exerciseList[index]);
              },
            );
          },
        );
      },
    );

    if (exercise != null) {
      setState(() {
        selectedExercises.add(exercise);
      });
    }
  }

  void removeExercise(int index) {
    setState(() {
      selectedExercises.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("New Workout"),
        actions: [
          TextButton(
            onPressed: () {
              // Save later
            },
            child: const Text("Finish"),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ...List.generate(
            selectedExercises.length,
            (index) => ExerciseCard(
              exerciseName: selectedExercises[index],
              onDelete: () =>
                  removeExercise(index),
            ),
          ),

          const SizedBox(height: 8),

          OutlinedButton.icon(
            onPressed: addExercise,
            icon: const Icon(Icons.add),
            label: const Text("Add Exercise"),
          ),

          const SizedBox(height: 30),

          FilledButton(
            onPressed: () {
              // Save WorkoutSession later
            },
            child: const Text("Finish Workout"),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}