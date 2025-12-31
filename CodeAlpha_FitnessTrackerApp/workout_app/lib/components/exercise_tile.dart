import 'package:flutter/material.dart';
import 'package:workout_app/data/workout_data.dart';
import 'package:workout_app/models/workouts.dart';

class ExerciseTile extends StatelessWidget {
  final String name;
  final String weight;
  final String reps;
  final String sets;
  final bool iscompleted;
  void Function(bool?)? oncheckboxchanged;
  ExerciseTile({
    required this.name,
    required this.weight,
    required this.reps,
    required this.sets,
    required this.iscompleted,
    required this.oncheckboxchanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey[200],

      child: ListTile(
        title: Text(name),
        subtitle: Row(
          children: [
            Chip(label: Text("${weight}kg")),
            Chip(label: Text("${sets}sets")),
            Chip(label: Text("${reps}reps")),
          ],
        ),
        trailing: Checkbox(
          value: iscompleted,
          onChanged: (value) => oncheckboxchanged!(value),
        ),
      ),
    );
  }
}
