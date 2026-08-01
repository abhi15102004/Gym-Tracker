import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final TextEditingController weightController = TextEditingController();

  String currentWeight = "Not Set";

  @override
  void initState() {
    super.initState();
    loadWeight();
  }

  @override
  void dispose() {
    weightController.dispose();
    super.dispose();
  }

  Future<void> loadWeight() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      currentWeight = prefs.getString('currentWeight') ?? "Not Set";
    });
  }

  Future<void> saveWeight() async {
    if (weightController.text.isEmpty) return;

    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
      'currentWeight',
      weightController.text,
    );

    setState(() {
      currentWeight = weightController.text;
    });

    weightController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "My Profile 👤",
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 25),

          TextField(
            controller: weightController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: "Current Weight (kg)",
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: saveWeight,
              child: const Text("Save Weight"),
            ),
          ),

          const SizedBox(height: 30),

          Card(
            child: ListTile(
              leading: const Icon(Icons.monitor_weight),
              title: const Text("Current Weight"),
              subtitle: Text(
                "$currentWeight kg",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}