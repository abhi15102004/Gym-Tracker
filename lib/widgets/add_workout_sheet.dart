import '../models/workout_set.dart';
import 'dart:math';
import 'package:flutter/material.dart';
import '../models/workout.dart';

class AddWorkoutSheet extends StatefulWidget {
  final Workout? workout; // ✅ Step 1: accept an optional workout

  const AddWorkoutSheet({
    super.key,
    this.workout,
  });

  @override
  State<AddWorkoutSheet> createState() => _AddWorkoutSheetState();
}

class _AddWorkoutSheetState extends State<AddWorkoutSheet> {
  final List<String> exercises = [
    'Bench Press',
    'Incline Bench Press',
    'Shoulder Press',
    'Lateral Raise',
    'Squat',
    'Leg Press',
    'Deadlift',
    'Lat Pulldown',
    'Barbell Row',
    'Bicep Curl',
    'Tricep Pushdown',
  ];

  String? selectedExercise;
  DateTime selectedDate = DateTime.now();

  final setsController = TextEditingController();
  final repsController = TextEditingController();
  final weightController = TextEditingController();

  @override
  void initState() {
    super.initState();

    // ✅ Step 2: pre-fill if editing
    if (widget.workout != null) {
      selectedExercise = widget.workout!.exercise;
      selectedDate = widget.workout!.date;

      // ✅ Edit 2 applied
      setsController.text = widget.workout!.sets.length.toString();

      if (widget.workout!.sets.isNotEmpty) {
        repsController.text = widget.workout!.sets.first.reps.toString();
        weightController.text = widget.workout!.sets.first.weight.toString();
      }
    }
  }

  @override
  void dispose() {
    setsController.dispose();
    repsController.dispose();
    weightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.85,
      minChildSize: 0.6,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(30),
            ),
          ),
          child: ListView(
            controller: scrollController,
            padding: const EdgeInsets.all(20),
            children: [
              Center(
                child: Container(
                  width: 50,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Text(
                widget.workout == null ? "Add Workout 💪" : "Edit Workout ✏️",
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 25),

              DropdownButtonFormField<String>(
                value: selectedExercise, // ✅ Step 3: bind value
                decoration: const InputDecoration(
                  labelText: "Exercise",
                  prefixIcon: Icon(Icons.fitness_center),
                ),
                items: exercises
                    .map((exercise) => DropdownMenuItem(
                          value: exercise,
                          child: Text(exercise),
                        ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    selectedExercise = value;
                  });
                },
              ),

              const SizedBox(height: 16),

              TextField(
                controller: setsController,
                decoration: const InputDecoration(
                  labelText: "Sets",
                  prefixIcon: Icon(Icons.repeat),
                ),
                keyboardType: TextInputType.number,
              ),

              const SizedBox(height: 16),

              TextField(
                controller: repsController,
                decoration: const InputDecoration(
                  labelText: "Reps",
                  prefixIcon: Icon(Icons.numbers),
                ),
                keyboardType: TextInputType.number,
              ),

              const SizedBox(height: 16),

              TextField(
                controller: weightController,
                decoration: const InputDecoration(
                  labelText: "Weight (kg)",
                  prefixIcon: Icon(Icons.monitor_weight),
                ),
                keyboardType: TextInputType.number,
              ),

              const SizedBox(height: 30),

              SizedBox(
                height: 55,
                child: FilledButton.icon(
                  onPressed: () {
                    if (selectedExercise == null ||
                        setsController.text.isEmpty ||
                        repsController.text.isEmpty ||
                        weightController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Please fill all fields"),
                        ),
                      );
                      return;
                    }

                    // ✅ Edit 3 applied
                    final workoutSets = List.generate(
                      int.parse(setsController.text),
                      (_) => WorkoutSet(
                        weight: double.parse(weightController.text),
                        reps: int.parse(repsController.text),
                      ),
                    );

                    final workout = Workout(
                      id: widget.workout?.id ??
                          Random().nextInt(999999999).toString(),
                      exercise: selectedExercise!,
                      muscleGroup: "Other", // you can hook in muscle group logic
                      date: selectedDate,
                      sets: workoutSets,
                    );

                    debugPrint(widget.workout == null
                        ? "Workout Created!"
                        : "Workout Updated!");

                    Navigator.pop(context, workout);
                  },
                  icon: const Icon(Icons.save),
                  label: Text(widget.workout == null
                      ? "Save Workout"
                      : "Update Workout"),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
