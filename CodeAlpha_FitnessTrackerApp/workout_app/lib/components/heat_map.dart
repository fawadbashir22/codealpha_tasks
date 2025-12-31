import 'package:flutter/material.dart';
import 'package:flutter_heatmap_calendar/flutter_heatmap_calendar.dart';
import 'package:workout_app/datetime/date_time.dart';

class MyHeatMap extends StatelessWidget {
  final Map<DateTime, int> datasets;
  final String startdateYYYYMMDD;

  const MyHeatMap({
    super.key,
    required this.datasets,
    required this.startdateYYYYMMDD,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.green.shade200, // card-like background
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade400.withOpacity(0.5),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(bottom: 12),
            child: Text(
              "Activity Tracker",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
          ),
          HeatMap(
            startDate: convertToDateTime(startdateYYYYMMDD),
            endDate: DateTime.now(),
            datasets: datasets,
            colorMode: ColorMode.color,
            defaultColor: Colors.white,
            textColor: Colors.black,
            showColorTip: true,
            showText: true, // hides day numbers for cleaner look
            scrollable: true,
            size: 32,
            colorsets: {
              1: Colors.green.shade200,
              2: Colors.green.shade400,
              3: Colors.green.shade600,
              4: Colors.green.shade800,
            },
            borderRadius: 6, // rounded corners for each tile
          ),
        ],
      ),
    );
  }
}
