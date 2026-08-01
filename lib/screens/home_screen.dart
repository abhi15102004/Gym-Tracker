import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../widgets/stat_card.dart';
import '../services/dashboard_service.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onStartWorkout;
  const HomeScreen({
    super.key,
    required this.onStartWorkout,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String weight = "--";

  @override
  void initState() {
    super.initState();
    loadWeight();
  }

  Future<void> loadWeight() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      weight = prefs.getString("currentWeight") ?? "--";
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Welcome Back 👋",
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            "Stay consistent. Every workout counts.",
            style: TextStyle(
              color: Colors.grey,
              fontSize: 16,
            ),
          ),

          const SizedBox(height: 30),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF2563EB),
                  Color(0xFF4F8EF7),
                ],
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Today's Goal 🎯",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                ),

                SizedBox(height: 10),

                Text(
                  "Complete Your Workout",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 15),

                LinearProgressIndicator(
                  value: .65,
                  minHeight: 10,
                  borderRadius: BorderRadius.all(
                    Radius.circular(10),
                  ),
                ),

                SizedBox(height: 10),

                Text(
                  "65% Completed",
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),

          const Text(
            "Overview",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          FutureBuilder<int>(
            future: DashboardService.getTotalWorkouts(),
            builder: (context, snapshot) {
              final workouts = snapshot.data ?? 0;

              return Row(
                children: [
                  StatCard(
                    icon: Icons.fitness_center,
                    title: "Workouts",
                    value: workouts.toString(),
                    color: Colors.blue,
                  ),
                  const StatCard(
                    icon: Icons.local_fire_department,
                    title: "Streak",
                    value: "7",
                    color: Colors.orange,
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              StatCard(
                icon: Icons.monitor_weight,
                title: "Weight",
                value: "$weight kg",
                color: Colors.green,
              ),
              const StatCard(
                icon: Icons.show_chart,
                title: "Progress",
                value: "85%",
                color: Colors.purple,
              ),
            ],
          ),

          const SizedBox(height: 30),

          Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.blue.shade50,
                    child: const Icon(
                      Icons.lightbulb,
                      color: Colors.amber,
                      size: 32,
                    ),
                  ),

                  const SizedBox(width: 18),

                  const Expanded(
                    child: Text(
                      "Consistency beats perfection. Small improvements every day lead to big results. 💪",
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton.icon(
              onPressed: widget.onStartWorkout,
              icon: const Icon(Icons.play_arrow),
              label: const Text(
                "Start Today's Workout",
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
