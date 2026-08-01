import 'package:flutter/material.dart';

import 'set_row.dart';

class ExerciseCard extends StatefulWidget {
  final String exerciseName;
  final VoidCallback onDelete;

  const ExerciseCard({
    super.key,
    required this.exerciseName,
    required this.onDelete,
  });

  @override
  State<ExerciseCard> createState() => _ExerciseCardState();
}

class _ExerciseCardState extends State<ExerciseCard> {
  final List<TextEditingController> weightControllers = [];
  final List<TextEditingController> repsControllers = [];

  @override
  void initState() {
    super.initState();

    addSet();
  }

  @override
  void dispose() {
    for (final controller in weightControllers) {
      controller.dispose();
    }

    for (final controller in repsControllers) {
      controller.dispose();
    }

    super.dispose();
  }

  void addSet() {
    setState(() {
      weightControllers.add(TextEditingController());
      repsControllers.add(TextEditingController());
    });
  }

  void removeSet(int index) {
    weightControllers[index].dispose();
    repsControllers[index].dispose();

    setState(() {
      weightControllers.removeAt(index);
      repsControllers.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 18),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    widget.exerciseName,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                IconButton(
                  onPressed: widget.onDelete,
                  icon: const Icon(Icons.delete_outline),
                ),
              ],
            ),

            const SizedBox(height: 12),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: weightControllers.length,
              itemBuilder: (context, index) {
                return SetRow(
                  setNumber: index + 1,
                  weightController: weightControllers[index],
                  repsController: repsControllers[index],
                  onDelete: () => removeSet(index),
                );
              },
            ),

            const SizedBox(height: 8),

            OutlinedButton.icon(
              onPressed: addSet,
              icon: const Icon(Icons.add),
              label: const Text("Add Set"),
            ),
          ],
        ),
      ),
    );
  }
}