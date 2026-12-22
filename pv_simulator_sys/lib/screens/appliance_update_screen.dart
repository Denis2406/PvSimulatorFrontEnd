import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pv_simulator_sys/models/appliance.dart';
import 'package:pv_simulator_sys/providers/appliance_provider.dart';

class EditAppliance extends StatelessWidget {
  const EditAppliance({super.key});

  static const String routeName = "/applianceUpdate";

  @override
  Widget build(BuildContext context) {
    final dynamic appliance = ModalRoute.of(context)!.settings.arguments;

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Update Appliance Details'),
        ),
        body: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          reverse: true,
          child: Center(
            child: Column(
              children: [
                const Text("Test"),
                ApplianceForm(
                  appliance: appliance,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ApplianceForm extends ConsumerStatefulWidget {
  final Appliance appliance;

  // final id;
  const ApplianceForm({required this.appliance, super.key});
  @override
  _ApplianceFormState createState() => _ApplianceFormState();
}

class _ApplianceFormState extends ConsumerState<ApplianceForm> {
  final _formKey = GlobalKey<FormState>();
  final _applianceNameController = TextEditingController();
  final TextEditingController _powerController = TextEditingController();
  final TextEditingController _hoursOnPerDayController =
      TextEditingController();
  final TextEditingController _quantityController = TextEditingController();

  @override
  void initState() {
    _applianceNameController.text = widget.appliance.applianceName;
    _powerController.text = widget.appliance.power.toString();
    _quantityController.text = widget.appliance.quantity.toString();
    _hoursOnPerDayController.text = widget.appliance.hoursOnPerDay.toString();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var applianceId = widget.appliance.applianceId;
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                maxLines: null,
                controller: _applianceNameController,
                onChanged: null,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter Appliance Name!";
                  } else {
                    return null;
                  }
                },
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Appliance Name",
                  labelText: "Appliance Name Please!!",
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: _powerController,
                onChanged: null,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Power Please!";
                  } else {
                    return null;
                  }
                },
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Appliance Power Required",
                  labelText: "Appliance Power",
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: _quantityController,
                onChanged: null,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter Quantity!";
                  } else {
                    return null;
                  }
                },
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Appliance Quantity Required",
                  labelText: "Quantity",
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: _hoursOnPerDayController,
                onChanged: null,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Appliance Hours On Per Day!";
                  } else {
                    return null;
                  }
                },
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Appliance Hours On Per Day!",
                  labelText: "Hours On Per Day!",
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    var appliance = Appliance(
                      applianceId: 0,
                      quantity: int.tryParse(_quantityController.text) ?? 0,
                      power: double.tryParse(_powerController.text) ?? 0,
                      hoursOnPerDay:
                          double.tryParse(_hoursOnPerDayController.text) ?? 0,
                      applianceName: _applianceNameController.text,
                      wattHoursPerDay: 0,
                    );
                    var s = appliance.toString();
                    print('**************************************** + $s ');
                    var response = await ref
                        .read(updateApplianceProvider)
                        .onUpdateAppliance(applianceId, appliance);
                    print(response);
                    if (response.isSucced == true) {
                      _applianceNameController.clear();
                      _quantityController.clear();
                      _powerController.clear();
                      _hoursOnPerDayController.clear();
                      _formKey.currentState!.reset();
                    }
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content: Text(response.message.toString()),
                          duration: const Duration(seconds: 4),
                          backgroundColor: (response.isSucced == true)
                              ? Colors.red
                              : Colors.blueAccent),
                    );
                  }
                },
                child: const Text("Update"),
              ),
            ),
            ElevatedButton(
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.all<Color>(Colors.red),
              ),
              onPressed: () async {
                print("appliance id is as follows");
                print(applianceId);
                var response = await ref
                    .watch(deleteApplianceProvider)
                    .onDeleteAppliance(applianceId);
                if (response.isSucced == true) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                        content: Text(response.message.toString()),
                        duration: const Duration(seconds: 4),
                        backgroundColor: (response.isSucced == true)
                            ? Colors.red
                            : Colors.purple),
                  );
                }
                //User deleted successfully
              },
              child: const Text('Delete'),
            ),
          ],
        ),
      ),
    );
  }
}
