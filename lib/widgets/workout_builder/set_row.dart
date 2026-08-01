import 'package:flutter/material.dart';

class SetRow extends StatelessWidget {
  final int setNumber;
  final TextEditingController weightController;
  final TextEditingController repsController;
  final VoidCallback onDelete;

  const SetRow({
    super.key,
    required this.setNumber,
    required this.weightController,
    required this.repsController,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          SizedBox(
            width: 35,
            child: Text(
              "$setNumber",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Expanded(
            child: TextFormField(
              controller: weightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Weight",
                suffixText: "kg",
              ),
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: TextFormField(
              controller: repsController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Reps",
              ),
            ),
          ),

          IconButton(
            onPressed: onDelete,
            icon: const Icon(Icons.close),
          ),
        ],
      ),
    );
  }
}