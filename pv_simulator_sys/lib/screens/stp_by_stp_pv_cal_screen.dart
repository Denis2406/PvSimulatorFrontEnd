import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pv_simulator_sys/screens/constants/apliance_name_field.dart';
import 'package:pv_simulator_sys/screens/constants/appliance_constants.dart';
import 'package:pv_simulator_sys/screens/constants/appliance_name_picker.dart';
import 'package:pv_simulator_sys/screens/pdf_preview.dart';
import 'package:pv_simulator_sys/screens/pv_size_calc.dart';
import 'package:pv_simulator_sys/screens/sidemenu_screen.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;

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

class StepByStepPVCalc extends StatefulWidget {
  static const String routeName = "/stp_by_stp_pvcalc";
  const StepByStepPVCalc({super.key});

  @override
  State<StepByStepPVCalc> createState() => _StepByStepPVCalcState();
}

class _StepByStepPVCalcState extends State<StepByStepPVCalc> {
  List<Appliance> appliances = [
    Appliance(
        name: '', quantity: 1, hoursOnPerDay: 0, power: 0, wattHoursPerDay: 0),
  ];
  List<TextEditingController> _applianceNameControllers = [];

  double totalWattHours = 0;
  int totalPowerPerDay = 0;
  double totalKilowattHoursPerMonth = 0;
  double totalWattHoursPerDay = 0;
  final _formKey2 = GlobalKey<FormState>();

  // Update appliance name
  void _updateApplianceName(int index, String selectedName) {
    setState(() {
      appliances[index].name = selectedName;

      // Check if we need to add a new row
      _checkAndAddNewRow();
    });
  }

  // Update appliance quantity (your existing method)
  void _updateApplianceQuantity(int index, String value) {
    setState(() {
      appliances[index].quantity = int.tryParse(value) ?? 0;
      if (_formKey2.currentState!.validate()) {
        _calculateWattHours(appliances[index]);
      }
    });
  }

  void _calculateWattHours(Appliance appliance) {
    // Your calculation logic here
  }

  void _checkAndAddNewRow() {
    // Check if last row has a name and add new row
    if (appliances.isNotEmpty && appliances.last.name.isNotEmpty) {
      appliances.add(
        Appliance(
            name: '',
            quantity: 1,
            hoursOnPerDay: 0,
            power: 0,
            wattHoursPerDay: 0),
      );
    }
  }

  void calculateWattHours(Appliance appliance) {
    setState(() {
      appliance.wattHoursPerDay =
          appliance.quantity * appliance.hoursOnPerDay * appliance.power;
    });
  }

  double totalPVCost = 0.00;
  void sysTotalCost() {
    if (_totalCost > 0 &&
        batteryCost1 > 0 &&
        chargeControllerPrice1 > 0 &&
        inverterPrice > 0) {
      setState(() {
        totalPVCost =
            _totalCost + batteryCost1 + chargeControllerPrice1 + inverterPrice;
      });
    } else {
      const snackBar = SnackBar(
        content: Text(
            'If you want total cost of the PV system. Follow every step!!'),
        backgroundColor: Colors.red,
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
  }

  void calculateTotalWattHours() {
    double total = 0;
    int totalPower = 0;
    for (var appliance in appliances) {
      total += (appliance.wattHoursPerDay / 1000) ?? 0;
      totalPower += appliance.power as int;
    }
    setState(() {
      totalWattHours = total;
      totalWattHoursPerDay = double.parse((totalWattHours).toStringAsFixed(3));
      totalPowerPerDay = totalPower;
    });
  }

  Future<String> savePdf(
    List<Appliance> appliances,
    double inverterSize,
    int inverterPrice,
    double requiredBatteryCapacity,
    double batteryCost1,
    int numOfBatteries,
    double totalPowerRequired,
    int totalSolarPanelsRequired1,
    double chargeControllerSize,
    int chargeControllerPrice1,
    double totalCost,
    double totalPVCost,
  ) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                'alienTouch',
                style: pw.TextStyle(
                    fontSize: 24,
                    fontStyle: pw.FontStyle.italic,
                    fontWeight: pw.FontWeight.bold),
                textAlign: pw.TextAlign.center,
              ),
              pw.Text(
                'Keep it Real. Keep it Simple',
                style: pw.TextStyle(
                  fontSize: 20,
                  fontStyle: pw.FontStyle.italic,
                ),
                textAlign: pw.TextAlign.center,
              ),
              pw.SizedBox(height: 16),
              pw.Text('Photovoltaic Simulation Report',
                  style: pw.TextStyle(
                      fontSize: 24, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 16),
              pw.Text('Appliances Details',
                  style: pw.TextStyle(
                      fontSize: 20, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 12),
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
              pw.SizedBox(height: 16),
              pw.Text('Requirements',
                  style: pw.TextStyle(
                      fontSize: 24, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 16),
              pw.Text('Inverters Required: $inverterSize W'),
              pw.Text('Inverters Price: $inverterPrice'),
              pw.Text(
                  'Total Capacity required from Batteries: $requiredBatteryCapacity Wh'),
              pw.Text('Number of Batteries Required: $numOfBatteries'),
              pw.Text('Batteries Required Cost: $batteryCost1'),
              pw.Text(
                  'Total Power Required from Solar Panels: $totalPowerRequired W'),
              pw.Text(
                  'Number of Solar panels required: $totalSolarPanelsRequired1'),
              pw.Text('Solar Panels Cost: $totalCost'),
              pw.Text('Charge Controller required: $chargeControllerSize A'),
              pw.Text('Charge Controller Cost: $chargeControllerPrice1'),
              pw.Text("System Requirements Total Cost in USD\$: $totalPVCost ",
                  style: pw.TextStyle(
                      fontSize: 18, fontWeight: pw.FontWeight.bold)),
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

  //final _totalEnergyController = TextEditingController();
  final _solarPriceController = TextEditingController();
  final _singleSolarOutputController = TextEditingController();
  final _solarIrradianceController = TextEditingController();
  double _selectedValue = 0.75;
  final _formKey = GlobalKey<FormState>();

  double _totalPowerRequired = 0.0;
  int _totalSolarPanelsRequired1 = 0;
  double _totalCost = 0.0;

  @override
  void initState() {
    super.initState();
    _applianceNameControllers = appliances
        .map((appliance) => TextEditingController(text: appliance.name))
        .toList();
  }

  @override
  void dispose() {
    // Dispose all controllers to prevent memory leaks
    for (var controller in _applianceNameControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _addAppliance() {
    setState(() {
      appliances.add(Appliance(
        name: '',
        quantity: 1,
        hoursOnPerDay: 0,
        power: 0,
        wattHoursPerDay: 0,
      ));
      _applianceNameControllers.add(TextEditingController(text: ''));
    });
  }

  void calculateSolarPanels() {
    if (totalWattHoursPerDay > 0) {
      final solarPrice = double.tryParse(_solarPriceController.text) ?? 0.0;
      final singleSolarOutput =
          double.tryParse(_singleSolarOutputController.text) ?? 0.0;
      final solarIrradiance =
          double.tryParse(_solarIrradianceController.text) ?? 0.0;

      if (solarIrradiance > 0 &&
          _selectedValue > 0.0 &&
          singleSolarOutput > 0) {
        // Calculate total power required from solar panels
        _totalPowerRequired =
            (totalWattHoursPerDay * 1000 / (solarIrradiance * _selectedValue));

        // Calculate total number of solar panels required
        _totalSolarPanelsRequired1 =
            (_totalPowerRequired / singleSolarOutput).ceil();

        // Calculate the total cost
        _totalCost = _totalSolarPanelsRequired1 * solarPrice;

        setState(() {});
      } else {
        const snackBar = SnackBar(
          content:
              Text('Total watt-hours is zero. Cannot calculate solar panels.'),
          backgroundColor: Colors.red,
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    }
  }

  List<double> values = [0.75, 0.80, 0.85, 0.93];

  final _formKey1 = GlobalKey<FormState>();
  int batteryAutonomy = 1;
  double depthofDischarge = 0.80;
  int batteryVolts = 2;
  double batteryLoss = 0.70;
  double batteryCost1 = 0.0;
  double requiredBatteryCapacity = 0.0;
  int numOfBatteries = 0;
  double batteryPrice = 0.0;
  double singleBatteryCapacity = 0.0;
  final _batteryPriceController = TextEditingController();
  final _singleBatteryOutputController = TextEditingController();
  List<double> batteryLossVl = [0.60, 0.70, 0.85, 0.95];
  List<double> depthofDischargeVl = [0.60, 0.70, 0.85, 0.95];

  void calculateNumBatteries() {
    if (totalWattHoursPerDay > 0) {
      final batteryPrice = double.tryParse(_batteryPriceController.text) ?? 0.0;
      final singleBatteryCapacity =
          double.tryParse(_singleBatteryOutputController.text) ?? 0.0;

      if (batteryLoss > 0 &&
          singleBatteryCapacity > 0.0 &&
          depthofDischarge > 0.0 &&
          batteryPrice > 0) {
        // Calculate total power required from batteries
        requiredBatteryCapacity = (totalWattHoursPerDay *
            1000 /
            (batteryVolts * depthofDischarge * batteryLoss));

        // Calculate total number of batteries required
        numOfBatteries = ((requiredBatteryCapacity * batteryAutonomy) /
                singleBatteryCapacity)
            .ceil();

        // Calculate the total cost
        batteryCost1 = numOfBatteries * batteryPrice;

        setState(() {});
      } else {
        const snackBar = SnackBar(
          content:
              Text('Total watt-hours is zero. Cannot calculate num battery.'),
          backgroundColor: Colors.red,
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }
    }
  }

  final _formKey3 = GlobalKey<FormState>();
  double safetyFactor = 0.30;
  double systemLoss = 0.70;
  double inverterSize = 0.0;
  int inverterPrice = 0;
  List<double> systemLossVl = [0.60, 0.70, 0.85, 0.95];
  List<double> safetyFactorVl = [0.20, 0.25, 0.30, 0.35];

  void calculateIverterReq() {
    if (totalPowerPerDay > 0) {
      if (safetyFactor > 0 && systemLoss > 0.0) {
        double result = (safetyFactor * totalPowerPerDay);
        // Calculate required inverter size
        inverterSize = (((totalPowerPerDay) + result) / systemLoss);

        setState(() {});
      } else {
        const snackBar = SnackBar(
          content:
              Text('Total power is zero. Cannot calculate  required inverter.'),
          backgroundColor: Colors.red,
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }

      if (inverterSize == 0) {
        inverterPrice = 0;
      } else if (inverterSize >= 0.5 && inverterSize <= 220) {
        inverterPrice = 30;
      } else if (inverterSize >= 221 && inverterSize <= 400) {
        inverterPrice = 40;
      } else if (inverterSize >= 401 && inverterSize <= 600) {
        inverterPrice = 50;
      } else if (inverterSize >= 601 && inverterSize <= 900) {
        inverterPrice = 70;
      } else if (inverterSize >= 901 && inverterSize <= 1000) {
        inverterPrice = 100;
      } else if (inverterSize >= 1001 && inverterSize <= 1500) {
        inverterPrice = 150;
      } else if (inverterSize >= 1501 && inverterSize <= 2000) {
        inverterPrice = 200;
      } else if (inverterSize >= 2001 && inverterSize <= 2500) {
        inverterPrice = 350;
      } else if (inverterSize >= 2501 && inverterSize <= 3000) {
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
    }
  }

  final _formKey4 = GlobalKey<FormState>();
  double chargeSftyFactor = 0.30;
  double chargeControllerSize = 0.0;
  int chargeControllerPrice1 = 0;
  List<double> chargeSftyFactorVl = [0.20, 0.25, 0.30, 0.35];

  void calculateChargeContrReq() {
    if (batteryVolts > 0 && _totalPowerRequired > 0) {
      if (chargeSftyFactor > 0) {
        double result =
            (chargeSftyFactor * (_totalPowerRequired / batteryVolts));
        // Calculate required inverter size
        chargeControllerSize =
            (((_totalPowerRequired / batteryVolts) + result));

        setState(() {});
      } else {
        const snackBar = SnackBar(
          content: Text(
              'Total power is zero. Cannot calculate  charge controller required.'),
          backgroundColor: Colors.red,
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }

      if (chargeControllerSize == 0) {
        chargeControllerPrice1 = 0;
      } else if (chargeControllerSize > 0 && chargeControllerSize < 120) {
        chargeControllerPrice1 = 100;
      } else if (chargeControllerSize >= 121 && chargeControllerSize <= 200) {
        chargeControllerPrice1 = 150;
      } else if (chargeControllerSize >= 201 && chargeControllerSize <= 300) {
        chargeControllerPrice1 = 160;
      } else if (chargeControllerSize >= 301 && chargeControllerSize <= 400) {
        chargeControllerPrice1 = 170;
      } else if (chargeControllerSize >= 401 && chargeControllerSize <= 500) {
        chargeControllerPrice1 = 180;
      } else if (chargeControllerSize >= 501 && chargeControllerSize <= 800) {
        chargeControllerPrice1 = 200;
      } else if (chargeControllerSize >= 801 && chargeControllerSize <= 1000) {
        chargeControllerPrice1 = 240;
      } else if (chargeControllerSize >= 1001 && chargeControllerSize <= 2000) {
        chargeControllerPrice1 = 260;
      } else if (chargeControllerSize >= 2001 && chargeControllerSize <= 3000) {
        chargeControllerPrice1 = 280;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Personalised PV Simulation'),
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
              child: Center(
                child: Text(
                  'Step By Step PhotoVoltaic Simulation',
                  style: TextStyle(
                    fontSize: 18.0,
                    fontStyle: FontStyle.italic,
                  ),
                  //textAlign: Center,
                ),
              ),
            ),
            const SizedBox(width: 23.0),
            Padding(
              padding: const EdgeInsets.all(6.0),
              child: Form(
                key: _formKey2,
                child: Table(
                  border: TableBorder.all(
                    color: const Color.fromARGB(255, 91, 150, 189),
                  ),
                  columnWidths: const {
                    0: FlexColumnWidth(3),
                    1: FlexColumnWidth(1),
                    2: FlexColumnWidth(1),
                    3: FlexColumnWidth(1),
                    4: FlexColumnWidth(0.5),
                  },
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
                    for (var i = 0; i < appliances.length; i++)
                      TableRow(
                        decoration: BoxDecoration(
                          color: i == appliances.length - 1 &&
                                  appliances[i].name.isEmpty
                              ? Colors.grey[850]
                              : null,
                        ),
                        children: [
                          TableCell(
                            verticalAlignment:
                                TableCellVerticalAlignment.middle,
                            child: Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: ApplianceNameField(
                                initialValue: appliances[i].name,
                                controller: _applianceNameControllers[i],
                                onChanged: (value) {
                                  setState(() {
                                    appliances[i].name = value ?? '';
                                    _applianceNameControllers[i].text =
                                        value ?? '';
                                  });
                                },
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return 'Enter Name';
                                  }

                                  int count = 0;
                                  for (var app in appliances) {
                                    if (app.name.trim().toLowerCase() ==
                                            value.trim().toLowerCase() &&
                                        app.name.trim().isNotEmpty) {
                                      count++;
                                    }
                                  }

                                  if (count > 1) {
                                    return 'Duplicate name';
                                  }

                                  return null;
                                },
                                autoFocus: i == appliances.length - 1 &&
                                    appliances[i].name.isEmpty,
                                hintText: 'Type or select',
                              ),
                            ),
                          ),

                          TableCell(
                            child: TextFormField(
                              decoration: const InputDecoration(
                                hintText: 'Enter Value',
                              ),
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              initialValue: appliances[i].quantity.toString(),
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
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return 'Enter Quantity';
                                }
                                return null;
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
                              initialValue:
                                  appliances[i].hoursOnPerDay.toString(),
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
                              // initialValue: appliances[i].power as double,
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
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return 'Enter Power';
                                }
                                return null;
                              },
                            ),
                          ),
                          TableCell(
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.only(top: 12.0),
                                child: Text(
                                  // appliances[i].wattHoursPerDay?.toString() ??
                                  //     '0',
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
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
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
                      // _showApplianceSelectionDialog();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 94, 74, 180),
                    ),
                    child: const Text(
                      'Select',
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
                      'Totals',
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
            ),
            Padding(
              padding:
                  const EdgeInsets.only(top: 6, bottom: 2, left: 2, right: 2),
              child: CardDetails(),
            ),
            Padding(
              padding: const EdgeInsets.all(2.0),
              child: SolarCalcFormCard(),
            ),
            Padding(
              padding: const EdgeInsets.all(2.0),
              child: BatteryCalcFormCard(),
            ),
            Padding(
              padding: const EdgeInsets.all(2.0),
              child: InverterCalcFormCard(),
            ),
            Padding(
              padding: const EdgeInsets.all(2.0),
              child: ChargeContCalcFormCard(),
            ),
            // Padding(
            //   padding: const EdgeInsets.all(2.0),
            //   child: ChargeControllerDetails(),
            // ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(
                child: ElevatedButton(
                  onPressed: () async {
                    String filePath = await savePdf(
                      appliances,
                      inverterSize,
                      inverterPrice,
                      requiredBatteryCapacity,
                      batteryCost1,
                      numOfBatteries,
                      _totalPowerRequired,
                      _totalSolarPanelsRequired1,
                      chargeControllerSize,
                      chargeControllerPrice1,
                      _totalCost,
                      totalPVCost,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('PDF Generated Successfully!',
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
                    sysTotalCost();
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
        child: Text(
          '© ${DateTime.now().year}  - All Rights Reserved - @alienTouch PV Simulator',
          style: const TextStyle(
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

  Card SolarCalcFormCard() {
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
                'Solar Details Calculation!',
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
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    // SwitchListTile(
                    //   title: const Text('Switch Back!'),
                    //   value: useDefaults,
                    //   onChanged: (bool value) {
                    //     setState(() {
                    //       useDefaults = value;
                    //     });
                    //   },
                    // ),
                    Padding(
                      padding: const EdgeInsets.only(top: 16, bottom: 8),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _singleSolarOutputController,
                              maxLines: 1,
                              obscureText: false,
                              decoration: InputDecoration(
                                labelText: 'Solar Panel Capacity',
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
                                    title: const Text('Single Panel Capacity!'),
                                    content: const Text(
                                        'Solar panel capacity refers to the maximum amount of electricity that a solar panel can produce under ideal conditions. Most solar panels produce an output between 250 watts to 400 watts, although some panels have been known to exceed 400 watts.'),
                                    actions: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(context),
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
                                labelText: 'Solar Panel Price',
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
                                    title: const Text('Solar Panel Price'),
                                    content: const Text(
                                        'You are adivised to enter the solar price based on types of solar panels available in your current market. The total cost varies based on the manufacturer, solar panel type, power capacity, installation fees and other factors.'),
                                    actions: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(context),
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
                              controller: _solarIrradianceController,
                              maxLines: 1,
                              obscureText: false,
                              decoration: InputDecoration(
                                labelText: 'Solar Irradiance',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                      decimal: true),
                              inputFormatters: [
                                DecimalTextInputFormatter(),
                              ],
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return 'Enter Hours on / Day';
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
                                    title: const Text('Solar Irradiance!'),
                                    content: const Text(
                                        " It's a measurement of the amount of sunlight that falls on a given area – a concept also known as solar irradiance or solar insolation. A peak sun hour is when the sun's intensity averages 1,000 watts of photovoltaic power per square meter. Note that in Zimbabwe, the worst-case peak sun hours in winter are usually 4.5 on average."),
                                    actions: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(context),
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
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Row(
                            children: [
                              const Text("System Efficiency"),
                              IconButton(
                                icon: const Icon(Icons.info_outline,
                                    color: Colors.blue),
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (context) {
                                      return AlertDialog(
                                        title: const Text('System Efficiency'),
                                        content: const Text(
                                            "The efficiency of photovoltaic solar panels is related to the quality of their photovoltaic (PV) cells. The conversion efficiency of a PV cell is the percentage of solar energy shining on a solar panel that is converted into usable electricity. The more efficient a solar panel is, the more energy output it will have per amount of light hitting the cell, which will, in turn, take up less surface area to meet your energy requirements."),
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
                          SizedBox(
                            height: 60,
                            child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: values.length,
                                itemBuilder: (context, index) {
                                  double value = values[index];
                                  return Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Radio<double>(
                                        value: value,
                                        groupValue: _selectedValue,
                                        onChanged: (double? newValue) {
                                          setState(() {
                                            _selectedValue = newValue!;
                                          });
                                        },
                                      ),
                                      Text(value.toString()),
                                      const SizedBox(
                                          width:
                                              16), // Space between radio buttons
                                    ],
                                  );
                                }),
                          ),
                        ],
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: ElevatedButton(
                        onPressed: () {
                          if ((_formKey.currentState?.validate() ?? false)) {
                            calculateTotalWattHours();
                            calculateSolarPanels();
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
            ),
            child: const Center(
              child: Text(
                'Calculated Results',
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
              color: Color.fromARGB(255, 131, 65, 218),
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
                      'Total Power Required: ${_totalPowerRequired.toStringAsFixed(2)} W',
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'Total Solar Panels Required: $_totalSolarPanelsRequired1',
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'Total Cost: \$${_totalCost.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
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

  Card BatteryCalcFormCard() {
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
                'Battery Details Calculation!',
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
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey1,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 16, bottom: 8),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _singleBatteryOutputController,
                              maxLines: 1,
                              obscureText: false,
                              decoration: InputDecoration(
                                labelText: 'Single Battery Capacity (Ah)',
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
                                        'Single Battery Capacity! (Ah)'),
                                    content: const Text(
                                        'As the name suggests this means how many amps the battery can deliver in an hour. For example, a 12V lithium battery with a capacity of 100Ah can deliver 100A to a 12-volt device for one hour. The same 100Ah battery could supply power for 4 hours (100/25=4) to a 25 ampere device.'),
                                    actions: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(context),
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
                                    title: const Text('Battery Price'),
                                    content: const Text(
                                        'You are adivised to enter the battery price based on types of batteries available in your current market. The total cost varies based on the manufacturer, battery type, power capacity, installation fees and other factors.'),
                                    actions: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(context),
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
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            const Text('Battery Autonomy'),
                            Radio(
                              value: 1,
                              groupValue: batteryAutonomy,
                              onChanged: (int? value) {
                                setState(() {
                                  batteryAutonomy = value!;
                                });
                              },
                            ),
                            const Text('1'),
                            Radio(
                              value: 2,
                              groupValue: batteryAutonomy,
                              onChanged: (int? value) {
                                setState(() {
                                  batteryAutonomy = value!;
                                });
                              },
                            ),
                            const Text('2'),
                            Radio(
                              value: 3,
                              groupValue: batteryAutonomy,
                              onChanged: (int? value) {
                                setState(() {
                                  batteryAutonomy = value!;
                                });
                              },
                            ),
                            const Text('3'),
                            Radio(
                              value: 5,
                              groupValue: batteryAutonomy,
                              onChanged: (int? value) {
                                setState(() {
                                  batteryAutonomy = value!;
                                });
                              },
                            ),
                            const Text('5'),
                            IconButton(
                              icon: const Icon(Icons.info_outline,
                                  color: Colors.blue),
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    return AlertDialog(
                                      title: const Text('Battery Autonomy'),
                                      content: const Text(
                                          'Autonomy is the length of time that a PV solar system can provide energy to the load without power from the solar module. The electrical load description of the power system, within the autonomy period, is needed for the sizing of the battery.'),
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
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 8, bottom: 8),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            const Text('Battery Voltage (V)'),
                            Radio(
                              value: 2,
                              groupValue: batteryVolts,
                              onChanged: (int? value) {
                                setState(() {
                                  batteryVolts = value!;
                                });
                              },
                            ),
                            const Text('2'),
                            Radio(
                              value: 12,
                              groupValue: batteryVolts,
                              onChanged: (int? value) {
                                setState(() {
                                  batteryVolts = value!;
                                });
                              },
                            ),
                            const Text('12'),
                            Radio(
                              value: 24,
                              groupValue: batteryVolts,
                              onChanged: (int? value) {
                                setState(() {
                                  batteryVolts = value!;
                                });
                              },
                            ),
                            const Text('24'),
                            Radio(
                              value: 48,
                              groupValue: batteryVolts,
                              onChanged: (int? value) {
                                setState(() {
                                  batteryVolts = value!;
                                });
                              },
                            ),
                            const Text('48'),
                            IconButton(
                              icon: const Icon(Icons.info_outline,
                                  color: Colors.blue),
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    return AlertDialog(
                                      title: const Text('Battery Voltage'),
                                      content: const Text(
                                          'You can use 12 volt DC directly in very small systems, adding 230 volt AC with a sinewave inverter if necessary. If you think you will have more than 500 watts of solar modules, consider 24 volts.'),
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
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 8, bottom: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Row(
                            children: [
                              const Text("Depth of Discharge"),
                              IconButton(
                                icon: const Icon(Icons.info_outline,
                                    color: Colors.blue),
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (context) {
                                      return AlertDialog(
                                        title: const Text('Depth of Discharge'),
                                        content: const Text(
                                            'Battery depth of discharge (DoD) indicates the percentage of the battery that has been discharged relative to the overall capacity of the battery. Depth of Discharge is defined as the capacity that is discharged from a fully charged battery, divided by battery nominal capacity.'),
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
                          SizedBox(
                            height: 60,
                            child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: depthofDischargeVl.length,
                                itemBuilder: (context, index) {
                                  double value = depthofDischargeVl[index];
                                  return Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Radio<double>(
                                        value: value,
                                        groupValue: depthofDischarge,
                                        onChanged: (double? newValue) {
                                          setState(() {
                                            depthofDischarge = newValue!;
                                          });
                                        },
                                      ),
                                      Text(value.toString()),
                                      const SizedBox(width: 16),
                                    ],
                                  );
                                }),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 8, bottom: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Row(
                            children: [
                              const Text("Battery Loss"),
                              IconButton(
                                icon: const Icon(Icons.info_outline,
                                    color: Colors.blue),
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (context) {
                                      return AlertDialog(
                                        title: const Text('Battery Loss'),
                                        content: const Text(
                                            'The term battery degradation refers to the progressive loss of battery capacity over time, which inevitably affects the battery ability to store and deliver power efficiently. This process does not occur uniformly across all batteries or even within the same battery type.'),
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
                          SizedBox(
                            height: 60,
                            child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: batteryLossVl.length,
                                itemBuilder: (context, index) {
                                  double value = batteryLossVl[index];
                                  return Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Radio<double>(
                                        value: value,
                                        groupValue: batteryLoss,
                                        onChanged: (double? newValue) {
                                          setState(() {
                                            batteryLoss = newValue!;
                                          });
                                        },
                                      ),
                                      Text(value.toString()),
                                      const SizedBox(width: 16),
                                    ],
                                  );
                                }),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: ElevatedButton(
                        onPressed: () {
                          if ((_formKey1.currentState?.validate() ?? false)) {
                            calculateTotalWattHours();
                            calculateNumBatteries();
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
            ),
            child: const Center(
              child: Text(
                'Calculated Results',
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
              color: Color.fromARGB(255, 131, 65, 218),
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
                      'Total Battery Required Capacity : ${requiredBatteryCapacity.toStringAsFixed(2)} Wh',
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'Total Batteries Required: $numOfBatteries',
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'Total Cost: \$${batteryCost1.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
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

  Card InverterCalcFormCard() {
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
                'Inverter Details Calculation!',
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
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey3,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 8, bottom: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Row(
                            children: [
                              const Text("Inverter Safety Factor"),
                              IconButton(
                                icon: const Icon(Icons.info_outline,
                                    color: Colors.blue),
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (context) {
                                      return AlertDialog(
                                        title: const Text(
                                            'Inverter Safety Factor'),
                                        content: const Text(
                                            'For safety, the inverter should be considered 25-30% bigger size. The inverter size should be about 190 W or greater.'),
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
                          SizedBox(
                            height: 60,
                            child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: safetyFactorVl.length,
                                itemBuilder: (context, index) {
                                  double value = safetyFactorVl[index];
                                  return Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Radio<double>(
                                        value: value,
                                        groupValue: safetyFactor,
                                        onChanged: (double? newValue) {
                                          setState(() {
                                            safetyFactor = newValue!;
                                          });
                                        },
                                      ),
                                      Text(value.toString()),
                                      const SizedBox(width: 16),
                                    ],
                                  );
                                }),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 8, bottom: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Row(
                            children: [
                              const Text("System Loss"),
                              IconButton(
                                icon: const Icon(Icons.info_outline,
                                    color: Colors.blue),
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (context) {
                                      return AlertDialog(
                                        title: const Text('System Loss'),
                                        content: const Text(
                                            'Inverter loss is the DC to AC conversion, this loss occurs when the inverter converts DC power to AC power. This loss depends on Inverter efficiency which can be described as how well a solar inverter converts DC energy into AC energy.'),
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
                          SizedBox(
                            height: 60,
                            child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: systemLossVl.length,
                                itemBuilder: (context, index) {
                                  double value = systemLossVl[index];
                                  return Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Radio<double>(
                                        value: value,
                                        groupValue: systemLoss,
                                        onChanged: (double? newValue) {
                                          setState(() {
                                            systemLoss = newValue!;
                                          });
                                        },
                                      ),
                                      Text(value.toString()),
                                      const SizedBox(width: 16),
                                    ],
                                  );
                                }),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: ElevatedButton(
                        onPressed: () {
                          if ((_formKey3.currentState?.validate() ?? false)) {
                            calculateTotalWattHours();
                            calculateIverterReq();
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
            ),
            child: const Center(
              child: Text(
                'Calculated Results',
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
              color: Color.fromARGB(255, 131, 65, 218),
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
                      'Required Inverter Capacity : ${inverterSize.toStringAsFixed(2)} W',
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'Inverter Cost: \$${inverterPrice.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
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

  Card ChargeContCalcFormCard() {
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
                'Charge Controller Calculation!',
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
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey4,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 8, bottom: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Row(
                            children: [
                              const Text("Charge Controller Safety Factor"),
                              IconButton(
                                icon: const Icon(Icons.info_outline,
                                    color: Colors.blue),
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (context) {
                                      return AlertDialog(
                                        title: const Text(
                                            'Charge Controller Safety Factor'),
                                        content: const Text(
                                            'A solar charge controller is used to manage the power from the solar cells to charge the batteries and supply the load in the solar power system. Safety factor is multiplier which takes into account the increased irradiance value and the ability of the module to produce more than the rated current.'),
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
                          SizedBox(
                            height: 60,
                            child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: chargeSftyFactorVl.length,
                                itemBuilder: (context, index) {
                                  double value = chargeSftyFactorVl[index];
                                  return Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Radio<double>(
                                        value: value,
                                        groupValue: chargeSftyFactor,
                                        onChanged: (double? newValue) {
                                          setState(() {
                                            chargeSftyFactor = newValue!;
                                          });
                                        },
                                      ),
                                      Text(value.toString()),
                                      const SizedBox(
                                          width:
                                              16), // Space between radio buttons
                                    ],
                                  );
                                }),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: ElevatedButton(
                        onPressed: () {
                          if ((_formKey4.currentState?.validate() ?? false)) {
                            calculateTotalWattHours();
                            calculateNumBatteries();
                            calculateSolarPanels();
                            calculateChargeContrReq();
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
            ),
            child: const Center(
              child: Text(
                'Calculated Results',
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
              color: Color.fromARGB(255, 131, 65, 218),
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
                      'Required Charge Controller: ${chargeControllerSize.toStringAsFixed(2)} A',
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'Total Cost: \$${chargeControllerPrice1.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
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
