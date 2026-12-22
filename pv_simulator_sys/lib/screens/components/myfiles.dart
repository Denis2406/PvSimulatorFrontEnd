import 'package:flutter/material.dart';
import 'package:pv_simulator_sys/models/listFileInfor.dart';
import 'package:pv_simulator_sys/screens/appliance_form_screen.dart';
import 'package:pv_simulator_sys/screens/responsive.dart';
import 'file_info_screen.dart';

class MyFiles extends StatelessWidget {
  const MyFiles({super.key});

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    return Column(
      children: [
        Container(
          color: const Color.fromARGB(255, 25, 11, 146),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(25.0),
                  child: Image.asset(
                    'assets/images/pv_logo.jpg',
                    width: 50.0,
                    height: 50.0,
                  ),
                ),
                Text(
                  "Photovoltaic Dashboard",
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                ElevatedButton.icon(
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 2,
                    ),
                  ),
                  onPressed: () {
                    Navigator.pushNamed(context, ApplianceFormScreen.routeName);
                  },
                  icon: const Icon(Icons.add),
                  label: const Text("Add Appliance"),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(
          height: 2,
        ),
        Responsive(
          desktop: FileCardInfoGridView(
            childAspectRatio: size.width < 1400 ? 1.1 : 1.4,
          ),
          mobile: FileCardInfoGridView(
            childAspectRatio: size.width < 650 ? 1.3 : 1,
            crossAxisCount: size.width < 650 ? 2 : 4,
          ),
          tablet: const FileCardInfoGridView(),
        ),
      ],
    );
  }
}

class FileCardInfoGridView extends StatelessWidget {
  const FileCardInfoGridView({
    super.key,
    this.crossAxisCount = 4,
    this.childAspectRatio = 1,
  });

  final int crossAxisCount;
  final double childAspectRatio;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: demoMyFiles.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          childAspectRatio: childAspectRatio),
      itemBuilder: (context, index) => FileInfoCard(
        info: demoMyFiles[index],
      ),
    );
  }
}
