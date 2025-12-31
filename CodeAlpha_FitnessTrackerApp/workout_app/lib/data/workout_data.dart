import 'package:flutter/material.dart';
import 'package:workout_app/data/hive_database.dart';
import 'package:workout_app/datetime/date_time.dart';
import 'package:workout_app/models/exercise.dart';
import 'package:workout_app/models/workouts.dart';

class WorkoutData extends ChangeNotifier {
  final db = HiveDatabase();

  List<Workouts> workoutlist = [
    Workouts(
      name: "upper body",
      exercise: [Exercise(name: "bicep", weight: "10", sets: "3", reps: "12")],
    ),
  ];

  List<Workouts> getWorkoutList() => workoutlist;

  void initalizeWorkoutList() {
    if (db.previousDataExits()) {
      workoutlist = db.readFromDatabase();
    } else {
      db.saveToDatabse(workoutlist);
    }

    LoadHeatMap();
  }

  void addWorkout(String name) {
    workoutlist.add(Workouts(name: name, exercise: []));
    db.saveToDatabse(workoutlist);
    notifyListeners();
  }

  void addExercise(
    String workoutname,
    String exercisename,
    String weight,
    String reps,
    String sets,
  ) {
    Workouts relevantWorkout = getRelevantWorkout(workoutname);

    relevantWorkout.exercise.add(
      Exercise(name: exercisename, weight: weight, sets: sets, reps: reps),
    );

    notifyListeners();
    db.saveToDatabse(workoutlist);
  }

  int numberOfExercisesInWorkout(String workoutName) {
    return getRelevantWorkout(workoutName).exercise.length;
  }

  void checkoffExercise(String workoutName, String exerciseName) {
    Exercise relevantExercise = getRelevantExercise(workoutName, exerciseName);

    relevantExercise.iscompleted = !relevantExercise.iscompleted;

    notifyListeners();
    db.saveToDatabse(workoutlist);
    LoadHeatMap();
  }

  Workouts getRelevantWorkout(String workoutName) {
    return workoutlist.firstWhere(
      (workout) => workout.name == workoutName,
      orElse: () => Workouts(name: workoutName, exercise: []),
    );
  }

  Exercise getRelevantExercise(String workoutName, String exerciseName) {
    return getRelevantWorkout(
      workoutName,
    ).exercise.firstWhere((exercise) => exercise.name == exerciseName);
  }

  String StartDate() {
    return db.getStartDate();
  }

  Map<DateTime, int> heatMapDataSet = {};

  void LoadHeatMap() {
    DateTime startdate = convertToDateTime(StartDate());

    int daysInBetween = DateTime.now().difference(startdate).inDays;

    for (int i = 0; i < daysInBetween + 1; i++) {
      String yyyymmdd = formatToYYYYMMDD(startdate.add(Duration(days: i)));

      int completionStatus = db.getCompletionStatus(yyyymmdd);

      int year = startdate.add(Duration(days: i)).year;
      int month = startdate.add(Duration(days: i)).month;
      int day = startdate.add(Duration(days: i)).day;

      final percentForEachDay = <DateTime, int>{
        DateTime(year, month, day): completionStatus,
      };

      heatMapDataSet.addEntries(percentForEachDay.entries);
    }
  }
}
