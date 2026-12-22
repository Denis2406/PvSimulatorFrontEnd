import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pv_simulator_sys/providers/appliance_provider.dart';
import 'package:pv_simulator_sys/screens/appliance_list_screen.dart';

class ApplianceViewScreen extends ConsumerWidget {
  final Object? applianceObject;
  const ApplianceViewScreen({super.key, required this.applianceObject});

  static const String routeName = "/appliance-view";

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var applianceId = int.parse(
      applianceObject.toString(),
    );
    final singleAppliance = ref.watch(
      singleApplianceProvider(applianceId),
    );
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Appliance Details"),
          backgroundColor: const Color.fromARGB(255, 94, 74, 180),
        ),
        body: SingleChildScrollView(
          child: singleAppliance.when(
            data: (appliance) {
              return Container(
                margin: const EdgeInsets.only(left: 2, right: 100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Appliance Name:         ${appliance.data!.applianceName}",
                    ),
                    const Padding(
                      padding: EdgeInsets.only(
                        bottom: 50,
                      ),
                    ),
                    Text(
                      "Appliance Quantity:          ${appliance.data!.quantity}",
                    ),
                    const Padding(
                      padding: EdgeInsets.only(bottom: 50),
                    ),
                    Text(
                      "Hours On Per Day:          ${appliance.data!.hoursOnPerDay}",
                    ),
                    const Padding(
                      padding: EdgeInsets.only(bottom: 50),
                    ),
                    Text(
                      "Watt Hours Per Day Consumed:            ${appliance.data!.wattHoursPerDay}",
                    ),
                    const Padding(
                      padding: EdgeInsets.only(bottom: 50),
                    ),
                  ],
                ),
              );
            },
            error: (err, stack) => Text('Error::, $err'),
            loading: () => const Center(
              child: CircularProgressIndicator(),

              /*Text(
            "Member Details:  " + userId.toString(),
          ),*/
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            Navigator.pushNamed(context, ApplianceListScreen.routeName);
          },
          label: const Text("List Return"),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
    );
  }
}
