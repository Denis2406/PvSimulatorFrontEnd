import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pv_simulator_sys/models/appliance.dart';
import 'package:pv_simulator_sys/providers/appliance_provider.dart';
import 'package:pv_simulator_sys/screens/appliance_form_screen.dart';
import 'package:pv_simulator_sys/screens/appliance_update_screen.dart';
import 'package:pv_simulator_sys/screens/appliance_view_screen.dart';

class ApplianceListScreen extends StatelessWidget {
  const ApplianceListScreen({super.key});

  static const String routeName = "/applianceList";

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text("List of Appliance."),
          backgroundColor: const Color.fromARGB(255, 94, 74, 180),
        ),
        body: const Center(
          child: Column(
            children: [
              Text("View Appliance Details By Taping."),
              ApplianceListView(),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            Navigator.pushNamed(context, ApplianceFormScreen.routeName);
          },
          label: const Text("Add New Appliance"),
          icon: const Icon(Icons.account_circle),
        ),
      ),
    );
  }
}

class ApplianceListView extends ConsumerWidget {
  const ApplianceListView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lstAppliances = ref.watch(applianceList);

    return lstAppliances.when(
      data: (appliance) {
        return Expanded(
          child: RefreshIndicator(
            onRefresh: () async {
              ref.refresh(applianceList);
            },
            child: ListView.builder(
                physics: const AlwaysScrollableScrollPhysics(),
                itemCount: appliance.data.length,
                itemBuilder: (BuildContext context, int index) {
                  final appliances = Appliance(
                    applianceId: appliance.data[index].applianceId,
                    applianceName: appliance.data[index].applianceName,
                    power: appliance.data[index].power,
                    quantity: appliance.data[index].quantity,
                    hoursOnPerDay: appliance.data[index].hoursOnPerDay,
                    wattHoursPerDay: appliance.data[index].wattHoursPerDay,
                  );
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Card(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.of(context).pushNamed(
                              ApplianceViewScreen.routeName,
                              arguments:
                                  appliance.data[index].applianceId.toString());
                        },
                        child: ListTile(
                          title: Text(appliance.data[index].applianceName),
                          subtitle: Text(
                              "@${appliance.data[index].wattHoursPerDay}Watts Daily!"),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                  color: Colors.purple,
                                  onPressed: () {
                                    print(appliance);
                                    Navigator.of(context).pushNamed(
                                        EditAppliance.routeName,
                                        arguments: appliances);
                                  },
                                  icon: const Icon(Icons.edit)),
                              IconButton(
                                  color: Colors.red,
                                  onPressed: () {
                                    Navigator.of(context).pushNamed(
                                        EditAppliance.routeName,
                                        arguments: appliances);
                                  },
                                  icon: const Icon(Icons.delete)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),
          ),
        );
      },
      error: (err, stack) => Text('Error::, $err'),
      loading: () => const Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
