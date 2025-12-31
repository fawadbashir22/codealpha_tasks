import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:workout_app/components/heat_map.dart';
import 'package:workout_app/components/dashboard_card.dart';
import 'package:workout_app/data/workout_data.dart';
import 'package:workout_app/pages/workout_page.dart';
import 'package:workout_app/models/workouts.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController newWorkoutController = TextEditingController();

  @override
  void initState() {
    super.initState();
    Provider.of<WorkoutData>(context, listen: false).initalizeWorkoutList();
  }

  // ---------------- CREATE WORKOUT ----------------
  void createNewWorkout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          "Create New Workout",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: TextField(
          controller: newWorkoutController,
          decoration: const InputDecoration(
            hintText: "Workout name",
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(onPressed: save, child: const Text("Save")),
          TextButton(onPressed: cancel, child: const Text("Cancel")),
        ],
      ),
    );
  }

  void save() {
    final String workoutName = newWorkoutController.text.trim();
    if (workoutName.isNotEmpty) {
      Provider.of<WorkoutData>(context, listen: false).addWorkout(workoutName);
    }
    Navigator.pop(context);
    newWorkoutController.clear();
  }

  void cancel() {
    Navigator.pop(context);
    newWorkoutController.clear();
  }

  // ---------------- NAVIGATION ----------------
  void gotoWorkoutPage(String workoutName) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => WorkoutPage(workoutName: workoutName),
      ),
    );
  }

  // ---------------- WORKOUT COMPLETION ----------------
  bool isWorkoutCompleted(Workouts workout) {
    return workout.exercise.every((e) => e.iscompleted);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<WorkoutData>(
      builder: (context, value, child) {
        int totalExercises = value
            .getWorkoutList()
            .expand((workout) => workout.exercise)
            .length;

        int completedExercises = value
            .getWorkoutList()
            .expand((workout) => workout.exercise)
            .where((exercise) => exercise.iscompleted)
            .length;

        return Scaffold(
          backgroundColor: Colors.grey.shade100,
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(80),
            child: AppBar(
              flexibleSpace: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF56ab2f), Color(0xFFA8E063)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(20), // subtle curve
                  ),
                ),
              ),
              centerTitle: true,
              elevation: 4,
              title: const Text(
                "Track Your Fits",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),

          floatingActionButton: FloatingActionButton(
            onPressed: createNewWorkout,
            backgroundColor: const Color(0xFF56ab2f),
            child: const Icon(Icons.add, size: 32),
            elevation: 6,
          ),
          body: ListView(
            padding: const EdgeInsets.symmetric(vertical: 16),
            children: [
              // ---------------- HEAT MAP ----------------
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: MyHeatMap(
                  datasets: value.heatMapDataSet,
                  startdateYYYYMMDD: value.StartDate(),
                ),
              ),

              const SizedBox(height: 16),

              // ---------------- DASHBOARD ----------------
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: DashboardCard(
                  totalWorkouts: totalExercises,
                  completedWorkouts: completedExercises,
                ),
              ),

              const SizedBox(height: 24),

              // ---------------- WORKOUT LIST ----------------
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: value.getWorkoutList().length,
                  itemBuilder: (context, index) {
                    final workout = value.getWorkoutList()[index];

                    return Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      elevation: 4,
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                        leading: Icon(
                          isWorkoutCompleted(workout)
                              ? Icons.check_circle
                              : Icons.fitness_center,
                          color: isWorkoutCompleted(workout)
                              ? Colors.green
                              : Colors.grey.shade600,
                          size: 32,
                        ),
                        title: Text(
                          workout.name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.arrow_forward_ios),
                          onPressed: () => gotoWorkoutPage(workout.name),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
