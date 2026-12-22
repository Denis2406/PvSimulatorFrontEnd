import 'package:flutter/material.dart';
import 'package:pv_simulator_sys/models/myfiles_screen.dart';
import 'package:pv_simulator_sys/screens/components/file_info_screen.dart';

class Listfileinfor extends StatelessWidget {
  final List<CloudStorageInfo> demoMyFiles;

  const Listfileinfor({super.key, required this.demoMyFiles});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: demoMyFiles.length,
      itemBuilder: (context, index) {
        final info = demoMyFiles[index];
        return FileInfoCard(info: info);
      },
    );
  }
}

List demoMyFiles = [
  const CloudStorageInfo(
    title: "Quick Calculation",
    imgSrc: "assets/icons/quick_calc.jpg",
  ),
  const CloudStorageInfo(
    title: "Solar Panel Connection",
    imgSrc: "assets/icons/solar_panel_conn.PNG",
  ),
  const CloudStorageInfo(
    title: "Battery Connection",
    imgSrc: "assets/icons/batteries_connections.png",
  ),
  const CloudStorageInfo(
    title: "Step By Step Calculation",
    imgSrc: "assets/icons/step_by_step_calc.jpg",
  ),
];
