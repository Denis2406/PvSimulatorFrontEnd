import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pv_simulator_sys/screens/pdf_preview.dart';
import 'package:pv_simulator_sys/screens/sidemenu_screen.dart';

class Appliance {
  String name;
  int quantity;
  double hoursOnPerDay;
  int power;
  double wattHoursPerDay;

  Appliance(
      {required this.wattHoursPerDay,
      required this.name,
      required this.quantity,
      required this.hoursOnPerDay,
      required this.power});
}

class DecimalTextInputFormatter extends TextInputFormatter {
  static final RegExp _regExp = RegExp(r'^\d*\.?\d*$');

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    if (_regExp.hasMatch(newValue.text)) {
      return newValue;
    }
    return oldValue;
  }
}
//static const String routeName = "/pvcalc-view";

class SolarPVCalculator extends StatefulWidget {
  static const String routeName = "/pvcalc-view";

  const SolarPVCalculator({super.key});
  @override
  _SolarPVCalculatorState createState() => _SolarPVCalculatorState();
}

class _SolarPVCalculatorState extends State<SolarPVCalculator> {
  List<Appliance> appliances = [];

  final _formKey = GlobalKey<FormState>();
  final _formKey2 = GlobalKey<FormState>();
  final TextEditingController _batteryCapacityController =
      TextEditingController();
  final TextEditingController _solarPanelCapacityController =
      TextEditingController();
  final TextEditingController _solarPriceController = TextEditingController();
  final TextEditingController _batteryPriceController = TextEditingController();
  final TextEditingController _invertorController = TextEditingController();
  final TextEditingController _chargeController = TextEditingController();

  bool useDefaults = true;

  @override
  void dispose() {
    _batteryCapacityController.dispose();
    _solarPanelCapacityController.dispose();
    _solarPriceController.dispose();
    _batteryPriceController.dispose();
    _invertorController.dispose();
    _chargeController.dispose();
    super.dispose();
  }

  int get numInverters1 => 0;

  int get numBatteries1 => 0;

  int get numSolarPanels1 => 0;

  int get chargeControllerReq1 => 0;

  // Future<void> generatePdf(
  //     BuildContext context,
  //     List<Appliance> appliances,
  //     int numInverters,
  //     int numBatteries,
  //     int numSolarPanels,
  //     int chargeControllerReq) async {
  //   final pdf = pw.Document();

  //   pdf.addPage(
  //     pw.Page(
  //       build: (pw.Context context) {
  //         return pw.Column(
  //           crossAxisAlignment: pw.CrossAxisAlignment.start,
  //           children: [
  //             pw.Text('Requirements',
  //                 style: pw.TextStyle(
  //                     fontSize: 24, fontWeight: pw.FontWeight.bold)),
  //             pw.SizedBox(height: 16),
  //             pw.Text('Inverters required/month: $numInverters W'),
  //             pw.Text(
  //                 'Number of Batteries required/month each @ 12V: $numBatteries'),
  //             pw.Text(
  //                 'Number of Solar panels required/month each @ 250AH: $numSolarPanels'),
  //             pw.Text('Charge controller required: $chargeControllerReq A'),
  //             pw.SizedBox(height: 16),
  //             pw.Text('Appliances',
  //                 style: pw.TextStyle(
  //                     fontSize: 20, fontWeight: pw.FontWeight.bold)),
  //             pw.Table(
  //               border: pw.TableBorder.all(),
  //               children: [
  //                 pw.TableRow(
  //                   children: [
  //                     pw.Text('Appliance Name',
  //                         style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
  //                     pw.Text('Quantity',
  //                         style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
  //                     pw.Text('Hours On/Day',
  //                         style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
  //                     pw.Text('Power',
  //                         style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
  //                     pw.Text('Watt Hours/Day',
  //                         style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
  //                   ],
  //                 ),
  //                 for (var appliance in appliances)
  //                   pw.TableRow(
  //                     children: [
  //                       pw.Text('${appliance.name}'),
  //                       pw.Text('${appliance.quantity}'),
  //                       pw.Text('${appliance.hoursOnPerDay}'),
  //                       pw.Text('${appliance.power}'),
  //                       pw.Text('${appliance.wattHoursPerDay}'),
  //                     ],
  //                   ),
  //               ],
  //             ),
  //           ],
  //         );
  //       },
  //     ),
  //   );

  //   await Printing.layoutPdf(
  //     onLayout: (PdfPageFormat format) async => pdf.save(),
  //   );
  // }
  Future<String> savePdf(
    List<Appliance> appliances,
    int numInverters,
    int numBatteries,
    int numSolarPanels,
    int chargeControllerReq,
  ) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text('Requirements',
                  style: pw.TextStyle(
                      fontSize: 24, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 16),
              pw.Text('Inverters required: $numInverters W'),
              pw.Text('Number of Batteries required: $numBatteries'),
              pw.Text('Number of Solar panels required: $numSolarPanels'),
              pw.Text('Charge controller required: $chargeControllerReq A'),
              pw.SizedBox(height: 16),
              pw.Text('Appliances',
                  style: pw.TextStyle(
                      fontSize: 20, fontWeight: pw.FontWeight.bold)),
              pw.Table(
                border: pw.TableBorder.all(),
                children: [
                  pw.TableRow(
                    children: [
                      pw.Text('Appliance Name',
                          style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                      pw.Text('Quantity',
                          style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                      pw.Text('Hours On/Day',
                          style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                      pw.Text('Power',
                          style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                      pw.Text('Watt Hours/Day',
                          style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                    ],
                  ),
                  for (var appliance in appliances)
                    pw.TableRow(
                      children: [
                        pw.Text(appliance.name),
                        pw.Text('${appliance.quantity}'),
                        pw.Text('${appliance.hoursOnPerDay}'),
                        pw.Text('${appliance.power}'),
                        pw.Text('${appliance.wattHoursPerDay}'),
                      ],
                    ),
                ],
              ),
            ],
          );
        },
      ),
    );

    final output = await getApplicationDocumentsDirectory();
    final file = File("${output.path}/solar_panels_details.pdf");
    await file.writeAsBytes(await pdf.save());
    return file.path;
  }

  //final _formKey = GlobalKey<FormState>();
  double totalWattHours = 0;
  int totalPowerPerDay = 0;
  double totalKilowattHoursPerMonth = 0;
  double totalWattHoursPerDay = 0;
  int numInverters = 0;
  int numBatteries = 0;
  int numSolarPanels = 0;
  int chargeControllerReq = 0;
  double wattsRequired1 = 0;
  double solarCostEstimation = 0.0;
  double inverterCostEstimation = 0.0;
  double batteriesCostEstimation = 0.0;
  double chargeControllerCostEst = 0.0;
  int batteryAmpH = 0;

  void calculateWattHours(Appliance appliance) {
    setState(() {
      appliance.wattHoursPerDay =
          appliance.quantity * appliance.hoursOnPerDay * appliance.power;
    });
  }

  void calculateTotalWattHours() {
    double total = 0;
    int totalPower = 0;
    for (var appliance in appliances) {
      total += (appliance.wattHoursPerDay / 1000) ?? 0;
      totalPower += appliance.power ?? 0;
    }
    setState(() {
      totalWattHours = total;
      totalWattHoursPerDay = double.parse((totalWattHours).toStringAsFixed(3));
      totalPowerPerDay = totalPower;
    });
  }

  void calculateTotalKilowattHoursPerMonth() {
    totalKilowattHoursPerMonth =
        double.parse((totalWattHours * 30).toStringAsFixed(3));
  }

  void addAppliance() {
    setState(() {
      appliances.add(Appliance(
          wattHoursPerDay: 0,
          name: '',
          quantity: 0,
          hoursOnPerDay: 0,
          power: 0));
    });
  }

  void removeAppliance(int index) {
    setState(() {
      appliances.removeAt(index);
    });
  }

  void clearAllFields() {
    setState(() {
      appliances.clear();
    });
  }

  void calculateRequirements() {
    double batteryCapacity = useDefaults
        ? 450.0
        : (double.tryParse(_batteryCapacityController.text) ?? 450.0);
    double solarPanelCapacity = useDefaults
        ? 350.0
        : (double.tryParse(_solarPanelCapacityController.text) ?? 350.0);
    double solarPrice = useDefaults
        ? 100.0
        : (double.tryParse(_solarPriceController.text) ?? 100.0);
    double batteryPrice = useDefaults
        ? 150.0
        : (double.tryParse(_batteryPriceController.text) ?? 150.0);
    double inverterPrice =
        useDefaults ? 0.0 : (double.tryParse(_invertorController.text) ?? 0.0);
    double chargeControllerPrice =
        useDefaults ? 0.0 : (double.tryParse(_chargeController.text) ?? 0.0);
    //double inverterPrice = 0;
    //double chargeControllerPrice = 0;

    // Assuming the specifications of your inverters, batteries, and solar panels
    // if (/* condition for specific inverter capacity */) {
    //   inverterCapacity = 5000; // in watts
    // } else if (/* condition for another inverter capacity */) {
    //   inverterCapacity = 6000; // in watts
    // } else {
    //   inverterCapacity = 7000; // in watts
    // }

    // if (/* condition for specific battery capacity */) {
    //   batteryCapacity = 10000; // in watt hours
    // } else if (/* condition for another battery capacity */) {
    //   batteryCapacity = 12000; // in watt hours
    // } else {
    //   batteryCapacity = 15000; // in watt hours
    // }

    // if (/* condition for specific solar panel capacity */) {
    //   solarPanelCapacity = 180; // in watts
    // } else if (/* condition for another solar panel capacity */) {
    //   solarPanelCapacity = 125; // in watts
    // } else {
    //   solarPanelCapacity = 400; // in watts
    // }

    // Calculate the number of inverters required
    int numInverters1 = (totalPowerPerDay * 1.25 / 0.96).ceil();

    // Calculate the number of batteries required
    int numBatteries1 =
        ((totalWattHours * 1000 / (12 * 0.85 * 0.85)) / (batteryCapacity))
            .ceil();
    double wattsRequired = (totalWattHours * 1000 / (12 * 0.85 * 0.85));

    // Calculate the number of solar panels required
    int numSolarPanels1 =
        ((totalWattHours * 1000 / (4.5 * 0.73)) / (solarPanelCapacity)).ceil();

    double solarCost = (numSolarPanels1 * solarPrice);
    double batteryCost = (numBatteries1 * batteryPrice);
    int batteryAmpHour = (totalWattHours * 1000 / (12 * 0.85 * 0.85)).ceil();

    int chargeControllerReq1 =
        (((totalWattHours * 1000) / (4.5 * 0.73)) / 12).ceil();

    if (numInverters == 0) {
      inverterPrice = 0;
    } else if (numInverters >= 0.5 && numInverters <= 220) {
      inverterPrice = 30;
    } else if (numInverters >= 221 && numInverters <= 400) {
      inverterPrice = 40;
    } else if (numInverters >= 401 && numInverters <= 600) {
      inverterPrice = 50;
    } else if (numInverters >= 601 && numInverters <= 900) {
      inverterPrice = 70;
    } else if (numInverters >= 901 && numInverters <= 1000) {
      inverterPrice = 100;
    } else if (numInverters >= 1001 && numInverters <= 1500) {
      inverterPrice = 150;
    } else if (numInverters >= 1501 && numInverters <= 2000) {
      inverterPrice = 200;
    } else if (numInverters >= 2001 && numInverters <= 2500) {
      inverterPrice = 350;
    } else if (numInverters >= 2501 && numInverters <= 3000) {
      inverterPrice = 400;
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Out Of Range!: No Price Estimation',
            style: TextStyle(
              fontSize: 18.0,
              color: Colors.white,
              fontStyle: FontStyle.italic,
            ),
          ),
          backgroundColor: Colors.red,
        ),
      );
    }

    if (chargeControllerReq1 == 0) {
      chargeControllerPrice = 0;
    } else if (chargeControllerReq1 < 120) {
      chargeControllerPrice = 100;
    } else if (chargeControllerReq1 >= 121 && chargeControllerReq1 <= 200) {
      chargeControllerPrice = 150;
    } else if (chargeControllerReq1 >= 201 && chargeControllerReq1 <= 300) {
      chargeControllerPrice = 160;
    } else if (chargeControllerReq1 >= 301 && chargeControllerReq1 <= 400) {
      chargeControllerPrice = 170;
    } else if (chargeControllerReq1 >= 401 && chargeControllerReq1 <= 500) {
      chargeControllerPrice = 180;
    } else if (chargeControllerReq1 >= 501 && chargeControllerReq1 <= 800) {
      chargeControllerPrice = 200;
    } else if (chargeControllerReq1 >= 801 && chargeControllerReq1 <= 1000) {
      chargeControllerPrice = 240;
    } else if (chargeControllerReq1 >= 1001 && chargeControllerReq1 <= 2000) {
      chargeControllerPrice = 260;
    } else if (chargeControllerReq1 >= 2001 && chargeControllerReq1 <= 3000) {
      chargeControllerPrice = 280;
    }

    setState(
      () {
        numInverters = numInverters1;
        numBatteries = numBatteries1;
        numSolarPanels = numSolarPanels1;
        chargeControllerReq = chargeControllerReq1;
        wattsRequired1 = wattsRequired;
        solarCostEstimation = solarCost;
        batteriesCostEstimation = batteryCost;
        inverterCostEstimation = inverterPrice;
        chargeControllerCostEst = chargeControllerPrice;
        batteryAmpH = batteryAmpHour;
      },
    );
    // Display the results
    // showDialog(
    //   context: context,
    //   builder: (BuildContext context) {
    //     return AlertDialog(
    //       title: Text('Requirements'),
    //       content: Column(
    //         crossAxisAlignment: CrossAxisAlignment.start,
    //         mainAxisSize: MainAxisSize.min,
    //         children: [
    //           Text('Inverters required: $numInverters1 W'),
    //           Text('Number of Batteries required each @ 12V: $numBatteries1'),
    //           Text(
    //               'Number of Solar panels required each @ 250AH: $numSolarPanels1'),
    //           Text('Charge controller required: $chargeControllerReq1 A'),
    //         ],
    //       ),
    //       actions: [
    //         TextButton(
    //           onPressed: () {
    //             Navigator.of(context).pop();
    //           },
    //           child: Text('Close'),
    //         ),
    //       ],
    //     );
    //   },
    // );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PhotoVoltaic Simulator'),
        backgroundColor: const Color.fromARGB(255, 94, 74, 180),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, SideMenu.routeName);
            },
            icon: const Icon(Icons.menu),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(width: 30.0),
            const Padding(
              padding: EdgeInsets.all(30.0),
              child: Text(
                'Estimate Your PhotoVoltaic Size',
                style: TextStyle(
                  fontSize: 18.0,
                  fontStyle: FontStyle.italic,
                ),
                //textAlign: Center,
              ),
            ),
            const SizedBox(width: 23.0),
            Padding(
              padding: const EdgeInsets.all(6.0),
              child: Form(
                key: _formKey2,
                child: Table(
                  border: TableBorder.all(),
                  children: [
                    const TableRow(
                      children: [
                        TableCell(
                          child: Text(
                            'Appliance Name',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        TableCell(
                          child: Text(
                            'Quantity',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        TableCell(
                          child: Text(
                            'Hours On/Day',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        TableCell(
                          child: Text(
                            'Power',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        TableCell(
                          child: Text(
                            'Watt Hours/Day',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        TableCell(
                          child: Text(
                            'Action',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    //for (var appliance in appliances)
                    for (var i = 0; i < appliances.length; i++)
                      TableRow(
                        children: [
                          TableCell(
                            child: TextFormField(
                              decoration: const InputDecoration(
                                hintText: 'Enter',
                              ),
                              keyboardType: TextInputType.text,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return 'Enter Appliance';
                                }
                                return null;
                              },
                              onChanged: (value) {
                                if (_formKey2.currentState!.validate()) {
                                  appliances[i].name = value ?? '';
                                }
                              },
                            ),
                          ),
                          TableCell(
                            child: TextFormField(
                              decoration: const InputDecoration(
                                hintText: 'Input',
                              ),
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return 'Enter Quantity';
                                }
                                return null;
                              },
                              onChanged: (value) {
                                setState(
                                  () {
                                    appliances[i].quantity =
                                        int.tryParse(value) ?? 0;
                                    if (_formKey2.currentState!.validate()) {
                                      calculateWattHours(appliances[i]);
                                    }
                                  },
                                );
                              },
                            ),
                          ),
                          TableCell(
                            child: TextFormField(
                              decoration: const InputDecoration(
                                hintText: 'Enter',
                              ),
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                      decimal: true),
                              inputFormatters: [
                                DecimalTextInputFormatter(),
                              ],
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return 'Enter Hours / Day';
                                }
                                double parsedValue =
                                    double.tryParse(value) ?? 0;

                                if (parsedValue < 0 || parsedValue > 24) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Enter Correct Hours Perday Between 0 and 24',
                                        style: TextStyle(
                                          fontSize: 18.0,
                                          color: Colors.white,
                                          fontStyle: FontStyle.italic,
                                        ),
                                      ),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                  return 'Invalid.';
                                }

                                // Check if the decimal part is within the valid range (0.0 to 0.59)
                                double decimalPart =
                                    parsedValue - parsedValue.floor();
                                if (decimalPart < 0.0 || decimalPart >= 0.60) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Enter Correct Minutes Between 0.00 and 0.59',
                                        style: TextStyle(
                                          fontSize: 18.0,
                                          color: Colors.white,
                                          fontStyle: FontStyle.italic,
                                        ),
                                      ),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                  return 'Invalid.';
                                }

                                return null;
                              },
                              onChanged: (value) {
                                setState(
                                  () {
                                    appliances[i].hoursOnPerDay =
                                        double.tryParse(value) ?? 0;
                                    if (_formKey2.currentState!.validate()) {
                                      calculateWattHours(appliances[i]);
                                    } else {
                                      return;
                                    }
                                  },
                                );
                              },
                            ),
                          ),
                          TableCell(
                            child: TextFormField(
                              decoration: const InputDecoration(
                                hintText: 'Input',
                              ),
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                DecimalTextInputFormatter(),
                              ],
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return 'Enter Power / Day';
                                }
                                return null;
                              },
                              onChanged: (value) {
                                setState(
                                  () {
                                    appliances[i].power =
                                        int.tryParse(value) ?? 0;
                                    if (_formKey2.currentState!.validate()) {
                                      calculateWattHours(appliances[i]);
                                    }
                                  },
                                );
                              },
                            ),
                          ),
                          TableCell(
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.only(top: 12.0),
                                child: Text(
                                  '${appliances[i].wattHoursPerDay ?? 0}',
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          ),
                          // TableCell(
                          //     child: Text('${appliance.wattHoursPerDay ?? 0}')),
                          TableCell(
                            child: IconButton(
                              icon: const Icon(Icons.delete),
                              onPressed: () {
                                removeAppliance(i);
                              },
                              color: Colors.redAccent,
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(top: 24.0),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(width: 8.0),
                ElevatedButton(
                  onPressed: addAppliance,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 94, 74, 180),
                  ),
                  child: const Text(
                    '+ Appliance',
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 8.0),
                ElevatedButton(
                  onPressed: () {
                    // Handle Calculate PV Size button action
                    calculateTotalWattHours();
                    calculateTotalKilowattHoursPerMonth();
                    //calculateRequirements();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 94, 74, 180),
                  ),
                  child: const Text(
                    'See Totals',
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 8.0),
                ElevatedButton(
                  onPressed: () {
                    // Handle Clear All Fields button action
                    clearAllFields();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 94, 74, 180),
                  ),
                  child: const Text(
                    'Clear Fields',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
            Padding(
              padding:
                  const EdgeInsets.only(top: 6, bottom: 2, left: 2, right: 2),
              child: CardDetails(),
            ),
            Padding(
              padding: const EdgeInsets.all(2.0),
              child: FormCard(),
            ),
            Padding(
              padding: const EdgeInsets.all(2.0),
              child: InverterCardDetails(),
            ),
            Padding(
              padding: const EdgeInsets.all(2.0),
              child: SolarCardDetails(),
            ),
            Padding(
              padding: const EdgeInsets.all(2.0),
              child: BatteryCardDetails(),
            ),
            Padding(
              padding: const EdgeInsets.all(2.0),
              child: ChargeControllerDetails(),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(
                child: ElevatedButton(
                  onPressed: () async {
                    String filePath = await savePdf(
                      appliances,
                      numInverters,
                      numBatteries,
                      numSolarPanels,
                      chargeControllerReq,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('PDF generated successfully!',
                            style: TextStyle(color: Colors.white)),
                        backgroundColor: Color.fromARGB(255, 94, 74, 180),
                      ),
                    );
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PdfViewerScreen(path: filePath),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.fromLTRB(40, 15, 40, 15),
                    backgroundColor: const Color.fromARGB(255, 94, 74, 180),
                  ),
                  child: const Text(
                    'Next',
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16.0),
        child: const Text(
          '© 2024 - All Rights Reserved - @alienTouch PV System',
          style: TextStyle(
              color: Color.fromARGB(255, 223, 200, 200),
              fontStyle: FontStyle.italic),
        ),
      ),
    );
  }

  Card CardDetails() {
    return Card(
      elevation: 5.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header Section
          Container(
            width: 600,
            decoration: const BoxDecoration(
              color: Color.fromARGB(255, 131, 65, 218),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10.0),
                topRight: Radius.circular(10.0),
              ),
            ),
            child: const Center(
              child: Text(
                'Energy and Power Details',
                style: TextStyle(
                  fontSize: 24.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ),
          // Body Section
          Container(
            width: 600,
            height: 150,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(10.0),
                bottomRight: Radius.circular(10.0),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.only(top: 20.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total KiloWatt Hours/Month: $totalKilowattHoursPerMonth kWh/mo',
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontStyle: FontStyle.italic,
                        color: Color(0xff000000),
                      ),
                    ),
                    Text(
                      'Total KiloWatt Hours Per Day: $totalWattHoursPerDay kW',
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontStyle: FontStyle.italic,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      'Total Power Per Day: $totalPowerPerDay W',
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontStyle: FontStyle.italic,
                        color: Color(0xff000000),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Card InverterCardDetails() {
    return Card(
      elevation: 10.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header Section
          Container(
            width: 600,
            decoration: const BoxDecoration(
              color: Color.fromARGB(255, 131, 65, 218),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10.0),
                topRight: Radius.circular(10.0),
              ),
            ),
            child: const Center(
              child: Text(
                'Inverter Required Details',
                style: TextStyle(
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ),
          // Body Section
          Container(
            width: 600,
            height: 150,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(10.0),
                bottomRight: Radius.circular(10.0),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.only(top: 20.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Inverters required: $numInverters W',
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontStyle: FontStyle.italic,
                        color: Color(0xff000000),
                      ),
                    ),
                    Text(
                      'Inverter Cost Estimation in USD: $inverterCostEstimation ',
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontStyle: FontStyle.italic,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Card SolarCardDetails() {
    return Card(
      elevation: 10.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header Section
          Container(
            width: 600,
            decoration: const BoxDecoration(
              color: Color.fromARGB(255, 131, 65, 218),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10.0),
                topRight: Radius.circular(10.0),
              ),
            ),
            child: const Center(
              child: Text(
                'Solar Panels Details',
                style: TextStyle(
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ),
          // Body Section
          Container(
            width: 600,
            height: 150,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(10.0),
                bottomRight: Radius.circular(10.0),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.only(top: 20.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Energy Requred From Solar panels: $wattsRequired1 W',
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontStyle: FontStyle.italic,
                        color: Color(0xff000000),
                      ),
                    ),
                    Text(
                      'Number of Solar panels required: $numSolarPanels',
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontStyle: FontStyle.italic,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      'Estimated Cost on Solar Panels: $solarCostEstimation',
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontStyle: FontStyle.italic,
                        color: Color(0xff000000),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Card BatteryCardDetails() {
    return Card(
      elevation: 10.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header Section
          Container(
            width: 600,
            decoration: const BoxDecoration(
              color: Color.fromARGB(255, 131, 65, 218),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10.0),
                topRight: Radius.circular(10.0),
              ),
            ),
            child: const Center(
              child: Text(
                'Battery Details',
                style: TextStyle(
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ),
          // Body Section
          Container(
            width: 600,
            height: 150,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(10.0),
                bottomRight: Radius.circular(10.0),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.only(top: 20.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Amper Hour Required From Battery: $batteryAmpH AH',
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontStyle: FontStyle.italic,
                        color: Color(0xff000000),
                      ),
                    ),
                    Text(
                      'Number of Batteries required: $numBatteries',
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontStyle: FontStyle.italic,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      'Batteries Cost Estimation: $batteriesCostEstimation',
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontStyle: FontStyle.italic,
                        color: Color(0xff000000),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Card FormCard() {
    return Card(
      elevation: 10.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header Section
          Container(
            width: 600,
            decoration: const BoxDecoration(
              color: Color.fromARGB(255, 131, 65, 218),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10.0),
                topRight: Radius.circular(10.0),
              ),
            ),
            child: const Center(
              child: Text(
                'User Specific Requirements Details',
                style: TextStyle(
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ),
          //header section ends
          //boddy section begins
          Container(
            width: 600,
            decoration: const BoxDecoration(
              color: Color.fromARGB(255, 82, 70, 70),
              borderRadius: BorderRadius.only(
                  // bottomLeft: Radius.circular(10.0),
                  // bottomRight: Radius.circular(10.0),
                  ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    SwitchListTile(
                      title: const Text('Switch Back!'),
                      value: useDefaults,
                      onChanged: (bool value) {
                        setState(() {
                          useDefaults = value;
                        });
                      },
                    ),
                    if (!useDefaults) ...[
                      Padding(
                        padding: const EdgeInsets.only(top: 16, bottom: 8),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: _batteryCapacityController,
                                maxLines: 1,
                                obscureText: false,
                                decoration: InputDecoration(
                                  labelText: 'Battery Capacity (Ah)',
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                keyboardType: TextInputType.number,
                                inputFormatters: [DecimalTextInputFormatter()],
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter a value';
                                  }
                                  return null;
                                },
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.info_outline,
                                  color: Colors.blue),
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    return AlertDialog(
                                      title: const Text(
                                          'Single Battery Capacity!'),
                                      content: const Text(
                                          'Battery capacity is a measure of the amount of electric charge a battery can store. It determines how long a battery can power a device before needing to be recharged. Battery capacity is typically measured in Ampere-hours (Ah) or milliampere-hours (mAh) for smaller batteries.'),
                                      actions: [
                                        TextButton(
                                          onPressed: () =>
                                              Navigator.pop(context),
                                          child: const Text('OK'),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 8, bottom: 8),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: _solarPanelCapacityController,
                                maxLines: 1,
                                obscureText: false,
                                decoration: InputDecoration(
                                  labelText: 'Solar Panel Capacity (W)',
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                keyboardType: TextInputType.number,
                                inputFormatters: [DecimalTextInputFormatter()],
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter a value';
                                  }
                                  return null;
                                },
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.info_outline,
                                  color: Colors.blue),
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    return AlertDialog(
                                      title: const Text('Solar Panel Capacity'),
                                      content: const Text(
                                          'Solar panel capacity refers to the maximum amount of electricity that a solar panel can produce under ideal conditions. Most solar panels produce an output between 250 watts to 400 watts, although some panels have been known to exceed 400 watts.'),
                                      actions: [
                                        TextButton(
                                          onPressed: () =>
                                              Navigator.pop(context),
                                          child: const Text('OK'),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 8, bottom: 8),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: _solarPriceController,
                                maxLines: 1,
                                obscureText: false,
                                decoration: InputDecoration(
                                  labelText: 'Solar Price',
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                keyboardType: TextInputType.number,
                                inputFormatters: [DecimalTextInputFormatter()],
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter a value';
                                  }
                                  return null;
                                },
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.info_outline,
                                  color: Colors.blue),
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    return AlertDialog(
                                      title: const Text('Solar Price'),
                                      content: const Text(
                                          'Enter the current price of the based on entered solar panel capacity.'),
                                      actions: [
                                        TextButton(
                                          onPressed: () =>
                                              Navigator.pop(context),
                                          child: const Text('OK'),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 8, bottom: 8),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: _batteryPriceController,
                                maxLines: 1,
                                obscureText: false,
                                decoration: InputDecoration(
                                  labelText: 'Battery Price',
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                keyboardType: TextInputType.number,
                                inputFormatters: [DecimalTextInputFormatter()],
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter a value';
                                  }
                                  return null;
                                },
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.info_outline,
                                  color: Colors.blue),
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    return AlertDialog(
                                      title: const Text('Battery Price!'),
                                      content: const Text(
                                          'Enter the current battery price based on the entered battery capacity.'),
                                      actions: [
                                        TextButton(
                                          onPressed: () =>
                                              Navigator.pop(context),
                                          child: const Text('OK'),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 8, bottom: 8),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: _invertorController,
                                maxLines: 1,
                                obscureText: false,
                                decoration: InputDecoration(
                                  labelText: 'Invertor Price',
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                keyboardType: TextInputType.number,
                                inputFormatters: [DecimalTextInputFormatter()],
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter a value';
                                  }
                                  return null;
                                },
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.info_outline,
                                  color: Colors.blue),
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    return AlertDialog(
                                      title: const Text('Inverter Price!'),
                                      content: const Text(
                                          'Enter the current inverter price basing on the calculated inverter required.'),
                                      actions: [
                                        TextButton(
                                          onPressed: () =>
                                              Navigator.pop(context),
                                          child: const Text('OK'),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 8, bottom: 8),
                        child: Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: _chargeController,
                                maxLines: 1,
                                obscureText: false,
                                decoration: InputDecoration(
                                  labelText: 'Charge Controller Price',
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                keyboardType: TextInputType.number,
                                inputFormatters: [DecimalTextInputFormatter()],
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter a value';
                                  }
                                  return null;
                                },
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.info_outline,
                                  color: Colors.blue),
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    return AlertDialog(
                                      title: const Text('Charge Controller!'),
                                      content: const Text(
                                          'Enter the current price of the calculated charge controller required.'),
                                      actions: [
                                        TextButton(
                                          onPressed: () =>
                                              Navigator.pop(context),
                                          child: const Text('OK'),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                    Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: ElevatedButton(
                        onPressed: () {
                          if (useDefaults ||
                              (_formKey.currentState?.validate() ?? false)) {
                            calculateRequirements();
                            calculateTotalWattHours();
                            calculateTotalKilowattHoursPerMonth();
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color.fromARGB(255, 94, 74, 180),
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('Calculate'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          //Card Footer Section
          Container(
            width: 600,
            decoration: const BoxDecoration(
              color: Color.fromARGB(255, 131, 65, 218),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(10.0),
                bottomRight: Radius.circular(10.0),
              ),
            ),
            child: const Center(
              child: Text(
                'Default Values Will Be Used! If Form Is Blank!!',
                style: TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Card ChargeControllerDetails() {
    return Card(
      elevation: 10.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header Section
          Container(
            width: 600,
            decoration: const BoxDecoration(
              color: Color.fromARGB(255, 131, 65, 218),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10.0),
                topRight: Radius.circular(10.0),
              ),
            ),
            child: const Center(
              child: Text(
                'Charge Controller Details',
                style: TextStyle(
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ),
          // Body Section
          Container(
            width: 600,
            height: 150,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(10.0),
                bottomRight: Radius.circular(10.0),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.only(top: 20.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Charge controller required: $chargeControllerReq A',
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontStyle: FontStyle.italic,
                        color: Color(0xff000000),
                      ),
                    ),
                    Text(
                      'Charge controller Cost Estimation: $chargeControllerCostEst',
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontStyle: FontStyle.italic,
                        color: Color(0xff000000),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Map<String, String> selectedValues = {};
// List<String> appliances = [
//   "Stove",
//   "Heater",
//   "Fridge",
//   "Toaster",
//   "Bulb",
//   "Fan",
//   "Tv",
//   "Laptop",
//   "Select Applliance",
// ];
// // the function for calculating watt-hours per day
// // double calculateWattHoursPerDay(double quantity, double power, double hours) {
// //   return quantity * power * hours;
// // }

// class SolarPVCalculator extends StatefulWidget {
//   static const String routeName = "/pvcalc-view";

//   @override
//   _SolarPVCalculatorState createState() => _SolarPVCalculatorState();
// }

// class _SolarPVCalculatorState extends State<SolarPVCalculator> {
//   String selectAppliance = "Select Applliance";
//   List<DropdownMenuItem<String>> getApplianceDropDown() {
//     List<DropdownMenuItem<String>> newItem = [];
//     for (String appliance in appliances) {
//       var menuItem = DropdownMenuItem(child: Text(appliance), value: appliance);
//       newItem.add(menuItem);
//     }
//     return newItem;
//   }

//   int quantity = 0;
//   int power = 0;
//   int hoursOnPerDay = 0;
//   int wattHoursPerDay = 0;

//   // void calculateWattHoursPerDay() {
//   //   setState(() {
//   //     wattHoursPerDay = quantity * power * hoursOnPerDay;
//   //   });
//   // }
//   int calculateWattHoursPerDay(int quantity, int power, int hoursOnPerDay) {
//     // Perform the necessary calculations
//     int wattHoursPerDay = quantity * power * hoursOnPerDay;
//     return wattHoursPerDay; // Return the calculated value
//   }

//   List<TableRow> tableRows = [
//     const TableRow(
//       children: [
//         TableCell(
//           child: Text(
//             'Appliance Name',
//             style: TextStyle(fontWeight: FontWeight.bold),
//           ),
//         ),
//         TableCell(
//           child: Text(
//             'Quantity',
//             style: TextStyle(fontWeight: FontWeight.bold),
//           ),
//         ),
//         TableCell(
//           child: Text(
//             'Watts (Volts x Amps)',
//             style: TextStyle(fontWeight: FontWeight.bold),
//           ),
//         ),
//         TableCell(
//           child: Text(
//             'Hours On Per Day',
//             style: TextStyle(fontWeight: FontWeight.bold),
//           ),
//         ),
//         TableCell(
//           child: Text(
//             'Watt Hours Per Day',
//             style: TextStyle(fontWeight: FontWeight.bold),
//           ),
//         ),
//       ],
//     ),
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Solar PV Calculator!'),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const SizedBox(width: 30.0),
//             const Padding(
//               padding: EdgeInsets.all(30.0),
//               child: Text(
//                 'Estimate Your PV Size',
//                 style: TextStyle(fontSize: 24.0),
//               ),
//             ),
//             const SizedBox(width: 23.0),
//             Padding(
//               padding: const EdgeInsets.all(6.0),
//               child: Table(
//                 border: TableBorder.all(),
//                 children: [
//                   ...tableRows, // Spreading the elements from tableRows list
//                   TableRow(
//                     children: [
//                       TableCell(
//                         child: TextFormField(
//                           initialValue: '',
//                           decoration: const InputDecoration(
//                             hintText: 'Appliance Name',
//                           ),
//                           keyboardType: TextInputType.text,
//                           onChanged: (value) {
//                             if (value.isNotEmpty) {
//                               setState(() {
//                                 // Create individual TableCell elements
//                                 TableCell applianceCell = TableCell(
//                                   child: TextFormField(
//                                     initialValue: '',
//                                     decoration: const InputDecoration(
//                                       hintText: 'Appliance Name',
//                                     ),
//                                     keyboardType: TextInputType.text,
//                                     validator: (value) {
//                                       if (value!.isEmpty) {
//                                         return 'Enter Appliance';
//                                       }
//                                       return null;
//                                     },
//                                   ),
//                                 );
//                                 TableCell quantityCell = TableCell(
//                                   child: TextFormField(
//                                     initialValue: '10',
//                                     decoration: const InputDecoration(
//                                       hintText: 'Quantity',
//                                     ),
//                                     keyboardType: TextInputType.number,
//                                     validator: (value) {
//                                       if (value!.isEmpty) {
//                                         return 'Enter Quantity!';
//                                       }
//                                       return null;
//                                     },
//                                     onChanged: (value) {
//                                       // setState(() {
//                                       //   // quantity = int.tryParse(value) ?? 0;
//                                       //   // calculateWattHoursPerDay(
//                                       //   //     power, quantity, hoursOnPerDay);
//                                       // });
//                                     },
//                                   ),
//                                 );
//                                 TableCell powerCell = TableCell(
//                                   child: TextFormField(
//                                     initialValue: '10',
//                                     decoration: const InputDecoration(
//                                       hintText: 'Enter Power',
//                                     ),
//                                     keyboardType: TextInputType.number,
//                                     validator: (value) {
//                                       if (value!.isEmpty) {
//                                         return 'Enter Power';
//                                       }
//                                       return null;
//                                     },
//                                     onChanged: (value) {
//                                       // setState(() {
//                                       //   power = int.tryParse(value) ?? 0;
//                                       //   calculateWattHoursPerDay(
//                                       //       quantity, power, hoursOnPerDay);
//                                       // });
//                                     },
//                                   ),
//                                 );
//                                 TableCell hoursCell = TableCell(
//                                   child: TextFormField(
//                                     decoration: const InputDecoration(
//                                       hintText: 'Enter Hours',
//                                     ),
//                                     keyboardType: TextInputType.number,
//                                     validator: (value) {
//                                       if (value!.isEmpty) {
//                                         return 'Enter Hours';
//                                       }
//                                       return null;
//                                     },
//                                     onChanged: (value) {
//                                       // setState(() {
//                                       //   hoursOnPerDay =
//                                       //       int.tryParse(value) ?? 0;
//                                       //   calculateWattHoursPerDay(
//                                       //       quantity, power, hoursOnPerDay);
//                                       // });
//                                     },
//                                   ),
//                                 );
//                                 TableCell wattHoursCell = TableCell(
//                                   child: Center(
//                                     child: Padding(
//                                       padding: const EdgeInsets.only(top: 12.0),
//                                       // child: Text(
//                                       //   calculateWattHoursPerDay(
//                                       //     quantity,
//                                       //     power,
//                                       //     hoursOnPerDay,
//                                       //   ).toString(),
//                                       child: Text(
//                                         "0",
//                                         textAlign: TextAlign.center,
//                                       ),
//                                     ),
//                                   ),
//                                 );

//                                 // Add the TableCell elements to the tableRows list
//                                 tableRows.add(TableRow(
//                                   children: [
//                                     applianceCell,
//                                     quantityCell,
//                                     powerCell,
//                                     hoursCell,
//                                     wattHoursCell,
//                                   ],
//                                 ));
//                               });
//                             }
//                           },
//                         ),
//                       ),
//                       TableCell(
//                         child: TextFormField(
//                           //initialValue: '3',
//                           decoration: const InputDecoration(
//                             hintText: 'Quantity',
//                           ),
//                           keyboardType: TextInputType.number,
//                           validator: (value) {
//                             if (value!.isEmpty) {
//                               return 'Enter Quantity';
//                             }
//                             return null;
//                           },
//                           onChanged: (value) {
//                             setState(() {
//                               quantity = int.tryParse(value) ?? 0;
//                               calculateWattHoursPerDay(
//                                   quantity, power, hoursOnPerDay);
//                             });
//                           },
//                         ),
//                       ),
//                       TableCell(
//                         child: TextFormField(
//                           initialValue: '120',
//                           decoration: const InputDecoration(
//                             hintText: 'Power',
//                           ),
//                           keyboardType: TextInputType.number,
//                           validator: (value) {
//                             if (value!.isEmpty) {
//                               return 'Enter Power';
//                             }
//                             return null;
//                           },
//                           onChanged: (value) {
//                             setState(() {
//                               power = int.tryParse(value) ?? 0;
//                               calculateWattHoursPerDay(
//                                   quantity, power, hoursOnPerDay);
//                             });
//                           },
//                         ),
//                       ),
//                       TableCell(
//                         child: TextFormField(
//                           initialValue: '24',
//                           decoration: const InputDecoration(
//                             hintText: 'Hours',
//                           ),
//                           keyboardType: TextInputType.number,
//                           validator: (value) {
//                             if (value!.isEmpty) {
//                               return 'Enter Hours';
//                             }
//                             return null;
//                           },
//                           onChanged: (value) {
//                             setState(() {
//                               hoursOnPerDay = int.tryParse(value) ?? 0;
//                               calculateWattHoursPerDay(
//                                   quantity, power, hoursOnPerDay);
//                             });
//                           },
//                         ),
//                       ),
//                       TableCell(
//                         child: Center(
//                           child: Padding(
//                             padding: const EdgeInsets.only(top: 12.0),
//                             child: Text(
//                               calculateWattHoursPerDay(
//                                       quantity, power, hoursOnPerDay)
//                                   .toString(),
//                               textAlign: TextAlign.center,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             /////////////////////////
//             // Padding(
//             //   padding: const EdgeInsets.all(6.0),
//             //   child: Table(
//             //     border: TableBorder.all(),
//             //     children: [
//             //       ...tableRows, // Spreading the elements from tableRows list
//             //       TableRow(
//             //         children: [
//             //           TableCell(
//             //             child: TextFormField(
//             //               initialValue: '',
//             //               decoration: const InputDecoration(
//             //                 hintText: 'Appliance Name',
//             //               ),
//             //               keyboardType: TextInputType.text,
//             //               onChanged: (value) {
//             //                 if (value.isNotEmpty) {
//             //                   setState(() {
//             //                     tableRows.add(
//             //                       TableRow(
//             //                         children: [
//             //                           TableCell(
//             //                             child: TextFormField(
//             //                               initialValue: '',
//             //                               decoration: const InputDecoration(
//             //                                 hintText: 'Appliance Name',
//             //                               ),
//             //                               keyboardType: TextInputType.text,
//             //                               validator: (value) {
//             //                                 if (value!.isEmpty) {
//             //                                   return 'Enter Appliance';
//             //                                 }
//             //                                 return null;
//             //                               },
//             //                             ),
//             //                           ),
//             //                           TableCell(
//             //                             child: TextFormField(
//             //                               initialValue: '10',
//             //                               decoration: const InputDecoration(
//             //                                 hintText: 'Quantity',
//             //                               ),
//             //                               keyboardType: TextInputType.number,
//             //                               validator: (value) {
//             //                                 if (value!.isEmpty) {
//             //                                   return 'Enter Quantity!';
//             //                                 }
//             //                                 return null;
//             //                               },
//             //                               onChanged: (value) {
//             //                                 setState(() {
//             //                                   quantity =
//             //                                       int.tryParse(value) ?? 0;
//             //                                   calculateWattHoursPerDay(power,
//             //                                       quantity, hoursOnPerDay);
//             //                                 });
//             //                               },
//             //                             ),
//             //                           ),
//             //                           TableCell(
//             //                             child: TextFormField(
//             //                               initialValue: '10',
//             //                               decoration: const InputDecoration(
//             //                                 hintText: 'Enter Power',
//             //                               ),
//             //                               keyboardType: TextInputType.number,
//             //                               validator: (value) {
//             //                                 if (value!.isEmpty) {
//             //                                   return 'Enter Power';
//             //                                 }
//             //                                 return null;
//             //                               },
//             //                               onChanged: (value) {
//             //                                 setState(() {
//             //                                   power = int.tryParse(value) ?? 0;
//             //                                   calculateWattHoursPerDay(quantity,
//             //                                       power, hoursOnPerDay);
//             //                                 });
//             //                               },
//             //                             ),
//             //                           ),
//             //                           TableCell(
//             //                             child: TextFormField(
//             //                               //initialValue: '10',
//             //                               decoration: const InputDecoration(
//             //                                 hintText: 'Enter Hours',
//             //                               ),
//             //                               keyboardType: TextInputType.number,
//             //                               validator: (value) {
//             //                                 if (value!.isEmpty) {
//             //                                   return 'Enter Hours';
//             //                                 }
//             //                                 return null;
//             //                               },
//             //                               onChanged: (value) {
//             //                                 setState(() {
//             //                                   hoursOnPerDay =
//             //                                       int.tryParse(value) ?? 0;
//             //                                   calculateWattHoursPerDay(quantity,
//             //                                       power, hoursOnPerDay);
//             //                                 });
//             //                               },
//             //                             ),
//             //                           ),
//             //                           TableCell(
//             //                             child: Center(
//             //                               child: Padding(
//             //                                 padding: const EdgeInsets.only(
//             //                                     top: 12.0),
//             //                                 child: Text(
//             //                                   calculateWattHoursPerDay(quantity,
//             //                                           power, hoursOnPerDay)
//             //                                       .toString(),
//             //                                   textAlign: TextAlign.center,
//             //                                 ),
//             //                               ),
//             //                             ),
//             //                           ),
//             //                         ],
//             //                       ),
//             //                     );
//             //                   });
//             //                 }
//             //               },
//             //             ),
//             //           ),
//             //           TableCell(
//             //             child: TextFormField(
//             //               //initialValue: '3',
//             //               decoration: const InputDecoration(
//             //                 hintText: 'Quantity',
//             //               ),
//             //               keyboardType: TextInputType.number,
//             //               validator: (value) {
//             //                 if (value!.isEmpty) {
//             //                   return 'Enter Quantity';
//             //                 }
//             //                 return null;
//             //               },
//             //               onChanged: (value) {
//             //                 setState(() {
//             //                   quantity = int.tryParse(value) ?? 0;
//             //                   calculateWattHoursPerDay(
//             //                       quantity, power, hoursOnPerDay);
//             //                 });
//             //               },
//             //             ),
//             //           ),
//             //           TableCell(
//             //             child: TextFormField(
//             //               initialValue: '120',
//             //               decoration: const InputDecoration(
//             //                 hintText: 'Power',
//             //               ),
//             //               keyboardType: TextInputType.number,
//             //               validator: (value) {
//             //                 if (value!.isEmpty) {
//             //                   return 'Enter Power';
//             //                 }
//             //                 return null;
//             //               },
//             //               onChanged: (value) {
//             //                 setState(() {
//             //                   power = int.tryParse(value) ?? 0;
//             //                   calculateWattHoursPerDay(
//             //                       quantity, power, hoursOnPerDay);
//             //                 });
//             //               },
//             //             ),
//             //           ),
//             //           TableCell(
//             //             child: TextFormField(
//             //               initialValue: '24',
//             //               decoration: const InputDecoration(
//             //                 hintText: 'Hours',
//             //               ),
//             //               keyboardType: TextInputType.number,
//             //               validator: (value) {
//             //                 if (value!.isEmpty) {
//             //                   return 'Enter Hours';
//             //                 }
//             //                 return null;
//             //               },
//             //               onChanged: (value) {
//             //                 setState(() {
//             //                   hoursOnPerDay = int.tryParse(value) ?? 0;
//             //                   calculateWattHoursPerDay(
//             //                       quantity, power, hoursOnPerDay);
//             //                 });
//             //               },
//             //             ),
//             //           ),
//             //           TableCell(
//             //             child: Center(
//             //               child: Padding(
//             //                 padding: const EdgeInsets.only(top: 12.0),
//             //                 child: Text(
//             //                   calculateWattHoursPerDay(
//             //                           quantity, power, hoursOnPerDay)
//             //                       .toString(),
//             //                   textAlign: TextAlign.center,
//             //                 ),
//             //               ),
//             //             ),
//             //           ),
//             //         ],
//             //       ),
//             //     ],
//             //   ),
//             // ),
//             Padding(
//               padding: const EdgeInsets.all(20.0),
//               child: SingleChildScrollView(
//                 child: DropdownButton<String>(
//                   value: selectAppliance,
//                   items: getApplianceDropDown(),
//                   onChanged: (value) {
//                     setState(() {
//                       selectAppliance = value!;
//                     });
//                   },
//                 ),
//               ),
//             ),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 const SizedBox(width: 8.0),
//                 ElevatedButton(
//                   child: Text('Calculate PV Size'),
//                   onPressed: () {
//                     // Handle Calculate PV Size button action
//                   },
//                 ),
//                 const SizedBox(width: 10),
//                 ElevatedButton(
//                   child: Text('Clear All Fields'),
//                   onPressed: () {
//                     // Handle Clear All Fields button action
//                   },
//                 ),
//                 const SizedBox(width: 10),
//               ],
//             ),
//             Container(
//               margin: const EdgeInsets.only(top: 16.0),
//               child: const Text(
//                 'Total Watt Hours Per Day: 0',
//                 style: TextStyle(fontSize: 18.0),
//               ),
//             ),
//           ],
//         ),
//       ),
//       bottomNavigationBar: Container(
//         padding: const EdgeInsets.all(16.0),
//         child: const Text(
//           '© 2024 - Easy Photovoltaic System - Privacy Policy',
//           style: TextStyle(color: Colors.grey),
//         ),
//       ),
//     );
//   }
// }
