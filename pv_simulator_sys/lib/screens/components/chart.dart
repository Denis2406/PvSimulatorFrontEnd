import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class Chart extends StatelessWidget {
  const Chart({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: Stack(
        children: [
          PieChart(
            PieChartData(
                sectionsSpace: 0,
                centerSpaceRadius: 70,
                startDegreeOffset: -90,
                sections: pieChartSectionData),
          ),
          Positioned.fill(
            child: Column(
              children: [
                const SizedBox(
                  height: 5.0,
                ),
                Text(
                  "32.5",
                  style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        height: 0.5,
                      ),
                ),
                const Text("of 128GB"),
              ],
            ),
          )
        ],
      ),
    );
  }
}

List<PieChartSectionData> pieChartSectionData = [
  PieChartSectionData(
    value: 25,
    color: Colors.blue,
    showTitle: false,
    radius: 25,
  ),
  PieChartSectionData(
    value: 25,
    color: Colors.green,
    showTitle: false,
    radius: 25,
  ),
  PieChartSectionData(
    value: 25,
    color: Colors.yellow,
    showTitle: false,
    radius: 25,
  ),
  PieChartSectionData(
    value: 25,
    color: Colors.red,
    showTitle: false,
    radius: 25,
  ),
  PieChartSectionData(
    value: 25,
    color: Colors.blue.withValues(alpha: 0.05),
    showTitle: false,
    radius: 25,
  ),
];
