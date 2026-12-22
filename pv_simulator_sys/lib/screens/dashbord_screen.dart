import 'package:flutter/material.dart';
import 'package:pv_simulator_sys/screens/pdf_read_screen.dart';
import 'package:pv_simulator_sys/screens/responsive.dart';
import 'components/header_screen.dart';
import 'components/myfiles.dart';
import 'components/storage_details_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            const Header(),
            const SizedBox(height: 3),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 5,
                  child: Column(
                    children: [
                      const MyFiles(),
                      const SizedBox(height: 4),
                      ConstrainedBox(
                        constraints: BoxConstraints(
                          maxHeight: MediaQuery.of(context).size.height * 0.5,
                        ),
                        child: const PdfListScreen(),
                      ),
                      if (!Responsive.isMobile(context))
                        const SizedBox(height: 8.0),
                      if (!Responsive.isMobile(context))
                        ConstrainedBox(
                          constraints: BoxConstraints(
                            maxHeight: MediaQuery.of(context).size.height * 0.3,
                          ),
                          child: const StorageDetails(),
                        ),
                    ],
                  ),
                ),
                if (!Responsive.isMobile(context)) const SizedBox(width: 3),
                if (!Responsive.isMobile(context))
                  Expanded(
                    flex: 2,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxHeight: MediaQuery.of(context).size.height * 0.5,
                      ),
                      child: const StorageDetails(),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
