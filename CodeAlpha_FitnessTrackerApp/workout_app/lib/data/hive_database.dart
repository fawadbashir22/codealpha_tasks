import 'package:hive/hive.dart';
import 'package:workout_app/datetime/date_time.dart';
import 'package:workout_app/models/exercise.dart';
import 'package:workout_app/models/workouts.dart';

class HiveDatabase {
  late final Box _myBox = Hive.box("workout_database2");

  // ===============================
  // CHECK PREVIOUS DATA
  // ===============================
  bool previousDataExits() {
    if (_myBox.isEmpty) {
      print("previous data does not exist");
      _myBox.put("START_DATE", getTodayDate());
      return false;
    } else {
      print("previous data does exist");
      return true;
    }
  }

  String getStartDate() {
    return _myBox.get("START_DATE");
  }

  // ===============================
  // SAVE DATA
  // ===============================
  void saveToDatabse(List<Workouts> workouts) {
    final workoutNames = _convertObjectToWorkoutList(workouts);
    final exerciseDetails = _convertObjectToExerciseList(workouts);

    _myBox.put("WORKOUTS", workoutNames);
    _myBox.put("EXERCISES", exerciseDetails);

    _myBox.put(
      "COMPLETION_STATUS_${getTodayDate()}",
      _exerciseCompleted(workouts) ? 1 : 0,
    );
  }

  // ===============================
  // READ DATA
  // ===============================
  List<Workouts> readFromDatabase() {
    final rawWorkoutNames = _myBox.get("WORKOUTS", defaultValue: []);
    final rawExerciseDetails = _myBox.get("EXERCISES", defaultValue: []);

    // SAFE CASTING
    List<String> workoutNames = List<String>.from(rawWorkoutNames);

    List<List<List<String>>> exerciseDetails = List<List<List<String>>>.from(
      rawExerciseDetails.map(
        (workout) => List<List<String>>.from(
          workout.map((exercise) => List<String>.from(exercise)),
        ),
      ),
    );

    List<Workouts> savedWorkouts = [];

    for (int i = 0; i < workoutNames.length; i++) {
      List<Exercise> exercises = [];

      for (int j = 0; j < exerciseDetails[i].length; j++) {
        exercises.add(
          Exercise(
            name: exerciseDetails[i][j][0],
            weight: exerciseDetails[i][j][1],
            reps: exerciseDetails[i][j][2],
            sets: exerciseDetails[i][j][3],
            iscompleted: exerciseDetails[i][j][4] == "true",
          ),
        );
      }

      savedWorkouts.add(Workouts(name: workoutNames[i], exercise: exercises));
    }

    return savedWorkouts;
  }

  // ===============================
  // COMPLETION STATUS
  // ===============================
  int getCompletionStatus(String yyyymmdd) {
    return _myBox.get("COMPLETION_STATUS_$yyyymmdd", defaultValue: 0);
  }

  bool _exerciseCompleted(List<Workouts> workouts) {
    for (var workout in workouts) {
      for (var exercise in workout.exercise) {
        if (exercise.iscompleted) {
          return true;
        }
      }
    }
    return false;
  }

  // ===============================
  // HELPERS
  // ===============================
  List<String> _convertObjectToWorkoutList(List<Workouts> workouts) {
    return workouts.map((w) => w.name).toList();
  }

  List<List<List<String>>> _convertObjectToExerciseList(
    List<Workouts> workouts,
  ) {
    return workouts.map((workout) {
      return workout.exercise.map((exercise) {
        return [
          exercise.name,
          exercise.weight,
          exercise.reps,
          exercise.sets,
          exercise.iscompleted.toString(),
        ];
      }).toList();
    }).toList();
  }
}
