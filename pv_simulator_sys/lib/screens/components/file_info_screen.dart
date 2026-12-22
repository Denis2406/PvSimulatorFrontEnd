import 'package:flutter/material.dart';
import 'package:pv_simulator_sys/models/myfiles_screen.dart';
import 'package:pv_simulator_sys/screens/battery_connection.dart';
import 'package:pv_simulator_sys/screens/calculator_Screen.dart';
import 'package:pv_simulator_sys/screens/pv_size_calc.dart';
import 'package:pv_simulator_sys/screens/solar_panel_connection.dart';
import 'package:pv_simulator_sys/screens/stp_by_stp_pv_cal_screen.dart';

class FileInfoCard extends StatelessWidget {
  const FileInfoCard({
    super.key,
    required this.info,
  });
  final CloudStorageInfo info;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        navigateToLocation(context, info);
      },
      child: Container(
        padding: const EdgeInsets.all(8.0),
        decoration: const BoxDecoration(
          color: Color.fromARGB(255, 35, 73, 92),
          borderRadius: BorderRadius.all(
            Radius.circular(10),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              //mainAxisAlignment: MainAxisAlignment.spaceBetween,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16.0),
                  child: Image.asset(
                    info.imgSrc,
                    width: 100,
                    height: 100,
                    fit: BoxFit.contain,
                  ),
                ),
                // const Icon(
                //   Icons.more_vert,
                //   color: Colors.white54,
                // )
              ],
            ),
            Text(
              info.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontStyle: FontStyle.italic,
              ),
            ),
            // ProgressLines(
            //   //color: info.color,
            //   //percentage: info.percentage,
            // ),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Text(
                //   "${info.numOfFiles} Files",
                //   style: Theme.of(context)
                //       .textTheme
                //       .bodySmall!
                //       .copyWith(color: Colors.white70),
                // ),
                // Text(
                //   "${info.totalStorage} Files",
                //   style: Theme.of(context)
                //       .textTheme
                //       .bodySmall!
                //       .copyWith(color: Colors.white70),
                // )
              ],
            )
          ],
        ),
      ),
    );
  }

  void navigateToLocation(BuildContext context, CloudStorageInfo info) {
    if (info.title == "Quick Calculation") {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const SolarPVCalculator(),
        ),
      );
    } else if (info.title == "Solar Panel Connection") {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const SolarGridConnection(),
        ),
      );
    } else if (info.title == "Step By Step Calculation") {
      try {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const StepByStepPVCalc(),
          ),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const BatteryGrid(),
        ),
      );
    }
  }
}

class ProgressLines extends StatelessWidget {
  const ProgressLines({
    super.key,
    this.color = Colors.blue,
    required this.percentage,
  });

  final Color color;
  final int percentage;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: 5,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: const BorderRadius.all(
              Radius.circular(10),
            ),
          ),
        ),
        LayoutBuilder(
          builder: (context, constraints) => Container(
            width: constraints.maxWidth * (percentage / 100),
            height: 5,
            decoration: BoxDecoration(
              color: color,
              borderRadius: const BorderRadius.all(
                Radius.circular(10),
              ),
            ),
          ),
        )
      ],
    );
  }
}
