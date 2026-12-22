import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pv_simulator_sys/models/appliance.dart';
import 'package:pv_simulator_sys/providers/appliance_provider.dart';

class ApplianceFormScreen extends StatelessWidget {
  const ApplianceFormScreen({super.key});

  static const String routeName = "/applianceForm";

  @override
  Widget build(BuildContext context) {
    //final user = ModalRoute.of(context)!.settings.arguments as User;
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Appliance Registration.'),
          backgroundColor: const Color.fromARGB(255, 94, 74, 180),
        ),
        body: const SingleChildScrollView(
          scrollDirection: Axis.vertical,
          reverse: true,
          child: Center(
            child: Column(
              children: [
                Text("Solitery Test"),
                ApplianceForm(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ApplianceForm extends ConsumerStatefulWidget {
  //final User user;

  // final id;
  const ApplianceForm({super.key});
  @override
  _ApplianceFormState createState() => _ApplianceFormState();
}

class _ApplianceFormState extends ConsumerState<ApplianceForm> {
  final _formKey = GlobalKey<FormState>();
  final _applianceNameController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();
  final TextEditingController _powerController = TextEditingController();
  final TextEditingController _hoursOnPerDayController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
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
                    return "Enter Power in Warts!";
                  } else {
                    return null;
                  }
                },
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Enter Piower Value Like This 0.0!",
                  labelText: "Power",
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
                  hintText: "Enter Quantity!",
                  labelText: "Quantity",
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                maxLength: 14,
                controller: _hoursOnPerDayController,
                onChanged: null,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Hours Spend When Appliance On Daily!";
                  } else {
                    return null;
                  }
                },
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Hours Spend On as Like This 0.0",
                  labelText: "HoursOnPerDay",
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
                      wattHoursPerDay: 0,
                      applianceName: _applianceNameController.text,
                    );
                    var response = await ref
                        .read(applianceFormProvider)
                        .onSubmitAppliance(appliance);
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
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.fromLTRB(40, 15, 40, 15),
                  //iconColor: Color.fromARGB(40, 39, 8, 95),
                  backgroundColor: const Color.fromARGB(255, 25, 11, 146),
                ),
                child: const Text(
                  "Submit",
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
