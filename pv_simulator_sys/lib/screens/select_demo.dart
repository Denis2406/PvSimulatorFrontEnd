// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // For input formatters

class Appliance {
  String name;
  int quantity;
  double hoursOnPerDay;
  int power;
  double? wattHoursPerDay;

  Appliance({
    required this.name,
    required this.quantity,
    required this.hoursOnPerDay,
    required this.power,
    this.wattHoursPerDay,
  });
}

class ApplianceSelection extends StatefulWidget {
  static const String routeName = "/select_appliance_demo_pvcalc";

  const ApplianceSelection({super.key});
  @override
  _ApplianceSelectionState createState() => _ApplianceSelectionState();
}

class _ApplianceSelectionState extends State<ApplianceSelection> {
  final _formKey = GlobalKey<FormState>();

  List<Appliance> appliances = [
    Appliance(
        name: 'Air Conditioner', quantity: 1, hoursOnPerDay: 8, power: 1500),
    Appliance(name: 'Refrigerator', quantity: 1, hoursOnPerDay: 24, power: 800),
    Appliance(
        name: 'Washing Machine', quantity: 1, hoursOnPerDay: 2, power: 500),
  ];

  // This list holds the appliances added to the table
  List<Appliance> tableAppliances = [];

  // Currently selected appliance
  Appliance? selectedAppliance;

  @override
  void initState() {
    super.initState();
    // Set default selected appliance
    selectedAppliance = appliances[0];
  }

  // Function to calculate Watt Hours/Day
  void calculateWattHours(Appliance appliance) {
    setState(() {
      appliance.wattHoursPerDay =
          appliance.quantity * appliance.hoursOnPerDay * appliance.power;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Appliance Power Calculator"),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Button to select appliance from the list
              ElevatedButton(
                onPressed: () {
                  _showApplianceSelectionDialog();
                },
                child: const Text('Select Appliance'),
              ),
              const SizedBox(height: 20),

              // Table to display appliance details and allow editing
              Form(
                key: _formKey,
                child: Table(
                  border: TableBorder.all(),
                  children: [
                    const TableRow(
                      children: [
                        TableCell(
                          child: Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text('Appliance Name',
                                style: TextStyle(fontWeight: FontWeight.bold)),
                          ),
                        ),
                        TableCell(
                          child: Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text('Quantity',
                                style: TextStyle(fontWeight: FontWeight.bold)),
                          ),
                        ),
                        TableCell(
                          child: Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text('Hours On/Day',
                                style: TextStyle(fontWeight: FontWeight.bold)),
                          ),
                        ),
                        TableCell(
                          child: Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text('Power',
                                style: TextStyle(fontWeight: FontWeight.bold)),
                          ),
                        ),
                        TableCell(
                          child: Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text('Watt Hours/Day',
                                style: TextStyle(fontWeight: FontWeight.bold)),
                          ),
                        ),
                        TableCell(
                          child: Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text('Action',
                                style: TextStyle(fontWeight: FontWeight.bold)),
                          ),
                        ),
                      ],
                    ),
                    // Loop through tableAppliances to create a row for each
                    for (var i = 0; i < tableAppliances.length; i++)
                      TableRow(
                        children: [
                          TableCell(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: TextFormField(
                                initialValue: tableAppliances[i].name,
                                decoration: const InputDecoration(
                                    hintText: 'Enter Appliance Name'),
                                onChanged: (value) {
                                  setState(() {
                                    tableAppliances[i].name = value;
                                  });
                                },
                              ),
                            ),
                          ),
                          TableCell(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: TextFormField(
                                initialValue:
                                    tableAppliances[i].quantity.toString(),
                                decoration: const InputDecoration(
                                    hintText: 'Enter Quantity'),
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly
                                ],
                                onChanged: (value) {
                                  setState(() {
                                    tableAppliances[i].quantity =
                                        int.tryParse(value) ?? 1;
                                    calculateWattHours(tableAppliances[i]);
                                  });
                                },
                              ),
                            ),
                          ),
                          TableCell(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: TextFormField(
                                initialValue:
                                    tableAppliances[i].hoursOnPerDay.toString(),
                                decoration: const InputDecoration(
                                    hintText: 'Enter Hours/Day'),
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                        decimal: true),
                                inputFormatters: [
                                  FilteringTextInputFormatter.allow(
                                      RegExp(r'^\d+\.?\d{0,2}')),
                                ],
                                onChanged: (value) {
                                  setState(() {
                                    tableAppliances[i].hoursOnPerDay =
                                        double.tryParse(value) ?? 0;
                                    calculateWattHours(tableAppliances[i]);
                                  });
                                },
                              ),
                            ),
                          ),
                          TableCell(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: TextFormField(
                                initialValue:
                                    tableAppliances[i].power.toString(),
                                decoration: const InputDecoration(
                                    hintText: 'Enter Power'),
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly
                                ],
                                onChanged: (value) {
                                  setState(() {
                                    tableAppliances[i].power =
                                        int.tryParse(value) ?? 0;
                                    calculateWattHours(tableAppliances[i]);
                                  });
                                },
                              ),
                            ),
                          ),
                          TableCell(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                tableAppliances[i]
                                        .wattHoursPerDay
                                        ?.toString() ??
                                    '0',
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                          TableCell(
                            child: IconButton(
                              icon: const Icon(Icons.delete,
                                  color: Colors.redAccent),
                              onPressed: () {
                                setState(() {
                                  tableAppliances.removeAt(i);
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Show appliance selection dialog
  void _showApplianceSelectionDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Select Appliance'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: appliances.map((appliance) {
              return ListTile(
                title: Text(appliance.name),
                onTap: () {
                  setState(() {
                    selectedAppliance = appliance;
                    tableAppliances.add(Appliance(
                      name: appliance.name,
                      quantity: appliance.quantity,
                      hoursOnPerDay: appliance.hoursOnPerDay,
                      power: appliance.power,
                    ));
                    calculateWattHours(tableAppliances.last);
                  });
                  Navigator.of(context).pop();
                },
              );
            }).toList(),
          ),
        );
      },
    );
  }
}

// class Appliance {
//   String name;
//   int quantity;
//   double hoursOnPerDay;
//   int power;
//   double? wattHoursPerDay;

//   Appliance({
//     required this.name,
//     required this.quantity,
//     required this.hoursOnPerDay,
//     required this.power,
//     this.wattHoursPerDay,
//   });
// }

// class ApplianceSelection extends StatefulWidget {
//   static const String routeName = "/select_appliance_demo_pvcalc";

//   @override
//   _ApplianceSelectionState createState() => _ApplianceSelectionState();
// }

// class _ApplianceSelectionState extends State<ApplianceSelection> {
//   final _formKey2 = GlobalKey<FormState>();
//   List<Appliance> appliances = [];
//   List<Appliance> allAppliances = [
//     Appliance(name: 'Refrigerator', quantity: 1, hoursOnPerDay: 6, power: 150),
//     Appliance(
//         name: 'Washing Machine', quantity: 1, hoursOnPerDay: 2, power: 500),
//     Appliance(name: 'Microwave', quantity: 1, hoursOnPerDay: 1, power: 800),
//     Appliance(
//         name: 'Air Conditioner', quantity: 1, hoursOnPerDay: 5, power: 2000),
//   ];

//   // Controllers for form fields
//   TextEditingController quantityController = TextEditingController();
//   TextEditingController hoursController = TextEditingController();
//   TextEditingController powerController = TextEditingController();

//   // The selected appliance from the dropdown
//   Appliance? selectedAppliance;

//   // Function to calculate watt-hours per day for each appliance
//   void calculateWattHours(Appliance appliance) {
//     setState(() {
//       appliance.wattHoursPerDay = appliance.quantity *
//           appliance.power *
//           appliance.hoursOnPerDay /
//           1000; // Convert to kWh
//     });
//   }

//   // Function to remove an appliance from the list
//   void removeAppliance(int index) {
//     setState(() {
//       appliances.removeAt(index);
//     });
//   }

//   // Function to add appliance to the table
//   void addAppliance() {
//     if (_formKey2.currentState!.validate()) {
//       // Use the selected appliance or create a new one with manually entered data
//       Appliance newAppliance = Appliance(
//         name: selectedAppliance?.name ?? 'Custom Appliance',
//         quantity: int.tryParse(quantityController.text) ?? 1,
//         hoursOnPerDay: double.tryParse(hoursController.text) ?? 0,
//         power: int.tryParse(powerController.text) ?? 0,
//       );

//       // Calculate the watt-hours for the appliance
//       calculateWattHours(newAppliance);

//       setState(() {
//         appliances.add(newAppliance);
//       });

//       // Reset form fields
//       quantityController.clear();
//       hoursController.clear();
//       powerController.clear();
//       setState(() {
//         selectedAppliance = null;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Appliance Power Consumption Tracker'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Form(
//           key: _formKey2,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Dropdown for selecting an appliance
//               DropdownButtonFormField<Appliance>(
//                 decoration: InputDecoration(
//                   labelText: 'Select Appliance',
//                   border: OutlineInputBorder(),
//                 ),
//                 value: selectedAppliance,
//                 items: allAppliances.map((Appliance appliance) {
//                   return DropdownMenuItem<Appliance>(
//                     value: appliance,
//                     child: Text(appliance.name),
//                   );
//                 }).toList(),
//                 onChanged: (Appliance? newAppliance) {
//                   setState(() {
//                     selectedAppliance = newAppliance;
//                     // Prepopulate fields with selected appliance data
//                     quantityController.text = '1'; // Default to 1
//                     hoursController.text =
//                         selectedAppliance?.hoursOnPerDay.toString() ?? '';
//                     powerController.text =
//                         selectedAppliance?.power.toString() ?? '';
//                   });
//                 },
//                 validator: (value) {
//                   if (value == null) {
//                     return 'Please select an appliance';
//                   }
//                   return null;
//                 },
//               ),
//               SizedBox(height: 20),

//               // Quantity Field
//               TextFormField(
//                 controller: quantityController,
//                 keyboardType: TextInputType.number,
//                 decoration: InputDecoration(
//                   labelText: 'Quantity',
//                   hintText: 'Enter quantity',
//                   border: OutlineInputBorder(),
//                 ),
//                 validator: (value) {
//                   if (value!.isEmpty) {
//                     return 'Enter Quantity';
//                   }
//                   return null;
//                 },
//               ),
//               SizedBox(height: 20),

//               // Hours On Per Day Field
//               TextFormField(
//                 controller: hoursController,
//                 keyboardType: TextInputType.numberWithOptions(decimal: true),
//                 inputFormatters: [
//                   FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
//                 ],
//                 decoration: InputDecoration(
//                   labelText: 'Hours On/Day',
//                   hintText: 'Enter hours per day',
//                   border: OutlineInputBorder(),
//                 ),
//                 validator: (value) {
//                   if (value!.isEmpty) {
//                     return 'Enter Hours / Day';
//                   }
//                   double parsedValue = double.tryParse(value) ?? 0;
//                   if (parsedValue < 0 || parsedValue > 24) {
//                     return 'Enter valid hours (0-24)';
//                   }
//                   return null;
//                 },
//               ),
//               SizedBox(height: 20),

//               // Power (W) Field
//               TextFormField(
//                 controller: powerController,
//                 keyboardType: TextInputType.number,
//                 decoration: InputDecoration(
//                   labelText: 'Power (W)',
//                   hintText: 'Enter power in watts',
//                   border: OutlineInputBorder(),
//                 ),
//                 validator: (value) {
//                   if (value!.isEmpty) {
//                     return 'Enter Power';
//                   }
//                   return null;
//                 },
//               ),
//               SizedBox(height: 20),

//               // Add Appliance Button
//               ElevatedButton(
//                 onPressed: addAppliance,
//                 child: Text('Add Appliance'),
//               ),
//               SizedBox(height: 20),

//               // Table to display appliances
//               Text('Appliance List', style: TextStyle(fontSize: 18)),
//               SingleChildScrollView(
//                 scrollDirection: Axis.horizontal,
//                 child: DataTable(
//                   columns: const [
//                     DataColumn(label: Text('Appliance')),
//                     DataColumn(label: Text('Quantity')),
//                     DataColumn(label: Text('Hours/Day')),
//                     DataColumn(label: Text('Power')),
//                     DataColumn(label: Text('Watt Hours/Day')),
//                     DataColumn(label: Text('Action')),
//                   ],
//                   rows: appliances.map((appliance) {
//                     return DataRow(cells: [
//                       DataCell(Text(appliance.name)),
//                       DataCell(Text(appliance.quantity.toString())),
//                       DataCell(Text(appliance.hoursOnPerDay.toString())),
//                       DataCell(Text(appliance.power.toString())),
//                       DataCell(Text('${appliance.wattHoursPerDay ?? 0} kWh')),
//                       DataCell(IconButton(
//                         icon: Icon(Icons.delete),
//                         onPressed: () {
//                           removeAppliance(appliances.indexOf(appliance));
//                         },
//                         color: Colors.redAccent,
//                       )),
//                     ]);
//                   }).toList(),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
