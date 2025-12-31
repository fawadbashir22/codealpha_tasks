import 'package:flutter/material.dart';

class DashboardCard extends StatelessWidget {
  final int totalWorkouts;
  final int completedWorkouts;

  const DashboardCard({
    super.key,
    required this.totalWorkouts,
    required this.completedWorkouts,
  });

  @override
  Widget build(BuildContext context) {
    final double progress = totalWorkouts == 0
        ? 0
        : completedWorkouts / totalWorkouts;

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Card(
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Progress",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _infoTile("Total Workouts", totalWorkouts.toString()),
                  _infoTile("Completed", completedWorkouts.toString()),
                ],
              ),

              const SizedBox(height: 16),

              LinearProgressIndicator(
                value: progress,
                minHeight: 10,
                borderRadius: BorderRadius.circular(8),
              ),

              const SizedBox(height: 8),
              Text("${(progress * 100).toInt()}% completed"),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoTile(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(color: Colors.grey)),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
