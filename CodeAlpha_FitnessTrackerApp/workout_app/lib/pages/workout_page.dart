import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:workout_app/components/exercise_tile.dart';
import 'package:workout_app/data/workout_data.dart';

class WorkoutPage extends StatefulWidget {
  final String workoutName;
  const WorkoutPage({super.key, required this.workoutName});

  @override
  State<WorkoutPage> createState() => _WorkoutPageState();
}

class _WorkoutPageState extends State<WorkoutPage> {
  // ---------------- CHECKBOX ----------------
  void onCheckBoxChanged(String exercisename) {
    Provider.of<WorkoutData>(
      context,
      listen: false,
    ).checkoffExercise(widget.workoutName, exercisename);
  }

  // ---------------- CONTROLLERS ----------------
  final exercisenameController = TextEditingController();
  final weightController = TextEditingController();
  final repsController = TextEditingController();
  final setsController = TextEditingController();

  // ---------------- ADD EXERCISE ----------------
  void addExercise() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          "Add New Exercise",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: exercisenameController,
                decoration: const InputDecoration(
                  labelText: "Exercise Name",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: weightController,
                decoration: const InputDecoration(
                  labelText: "Weight",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: repsController,
                decoration: const InputDecoration(
                  labelText: "Reps",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: setsController,
                decoration: const InputDecoration(
                  labelText: "Sets",
                  border: OutlineInputBorder(),
                ),
              ),
            ],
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
    final String name = exercisenameController.text.trim();
    final String weight = weightController.text.trim();
    final String reps = repsController.text.trim();
    final String sets = setsController.text.trim();

    if (name.isNotEmpty) {
      Provider.of<WorkoutData>(
        context,
        listen: false,
      ).addExercise(widget.workoutName, name, weight, reps, sets);
    }
    Navigator.of(context).pop();
    clearControllers();
  }

  void cancel() {
    Navigator.of(context).pop();
    clearControllers();
  }

  void clearControllers() {
    exercisenameController.clear();
    weightController.clear();
    repsController.clear();
    setsController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<WorkoutData>(
      builder: (context, value, child) {
        final exercises = value.getRelevantWorkout(widget.workoutName).exercise;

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
              title: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    widget.workoutName,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Track your exercises",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
          ),

          floatingActionButton: FloatingActionButton(
            onPressed: addExercise,
            backgroundColor: const Color(0xFF56ab2f),
            child: const Icon(Icons.add, size: 32),
            elevation: 6,
          ),
          body: exercises.isEmpty
              ? const Center(
                  child: Text(
                    "No exercises added yet.",
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                  itemCount: exercises.length,
                  itemBuilder: (context, index) {
                    final exercise = exercises[index];
                    return Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 4,
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: 16,
                        ),
                        child: ExerciseTile(
                          name: exercise.name,
                          weight: exercise.weight,
                          reps: exercise.reps,
                          sets: exercise.sets,
                          iscompleted: exercise.iscompleted,
                          oncheckboxchanged: (val) =>
                              onCheckBoxChanged(exercise.name),
                        ),
                      ),
                    );
                  },
                ),
        );
      },
    );
  }
}
