import 'package:flutter/material.dart';

class CloudStorageInfo extends StatelessWidget {
  final String imgSrc, title;

  const CloudStorageInfo({
    super.key,
    required this.imgSrc,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        //color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Image.asset(
            imgSrc,
            width: 50,
            height: 50,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 10),
          Text(title),
        ],
      ),
    );
  }
}

//   void navigateToLocation(BuildContext context, int index) {
//     if (index == 0) {
//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (context) => const CalculatorScreen(),
//         ),
//       );
//     } else if (index == 1) {
//       // Navigator.push(
//       //   context,
//       //   MaterialPageRoute(
//       //     builder: (context) => SecondLocationScreen(),
//       //   ),
//       // );
//     } else if (index == 2) {
//       // Navigator.push(
//       //   context,
//       //   MaterialPageRoute(
//       //     builder: (context) => ThirdLocationScreen(),
//       //   ),
//       // );
//     } else {
//       // Navigator.push(
//       //   context,
//       //   MaterialPageRoute(
//       //     builder: (context) => DefaultLocationScreen(),
//       //   ),
//       // );
//     }
//   }
// }

// List demoMyFiles = [
//   CloudStorageInfo(
//     title: "Quick Calculation",
//     imgSrc: "assets/icons/quick_calc.jpg",
//   ),
//   CloudStorageInfo(
//     title: "Solar Panel Connection",
//     imgSrc: "assets/icons/panels_connection.jpg",
//   ),
//   CloudStorageInfo(
//     title: "Battery Connection",
//     imgSrc: "assets/icons/batteries_connections.png",
//   ),
//   CloudStorageInfo(
//     title: "Step By Step Calculation",
//     imgSrc: "assets/icons/step_by_step_calc.jpg",
//   ),
// ];
