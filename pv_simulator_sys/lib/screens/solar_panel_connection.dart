import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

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

class SolarGridConnection extends StatefulWidget {
  static const String routeName = "/solar_conn";

  const SolarGridConnection({super.key});
  @override
  _SolarGridConnectionState createState() => _SolarGridConnectionState();
}

class _SolarGridConnectionState extends State<SolarGridConnection> {
  List<String> solarPanels = [];
  bool isParallel = false;
  final TextEditingController _controller = TextEditingController();

  void updateBatteryList() {
    int count = int.tryParse(_controller.text) ?? 0;
    setState(() {
      solarPanels = List.generate(count, (index) => 'Solar Panel ${index + 1}');
    });
  }

  void toggleArrangement() {
    setState(() {
      isParallel = !isParallel;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Solar Panel Connection'),
        actions: [
          const Text("Switch Connection"),
          IconButton(
            icon: Icon(
              isParallel ? Icons.grid_on : Icons.grid_off,
              color: Colors.blueAccent,
            ),
            onPressed: toggleArrangement,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Enter number of Solar Panels',
                border: OutlineInputBorder(),
              ),
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                DecimalTextInputFormatter(),
              ],
              onSubmitted: (value) => updateBatteryList(),
            ),
          ),
          ElevatedButton(
            onPressed: updateBatteryList,
            child: const Text('Show Connection'),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              isParallel ? 'Parallel Connection' : 'Series Connection',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.info_outline, color: Colors.blue),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title:
                        const Text('Series and Parallel Connection Explained'),
                    content: RichText(
                      text: const TextSpan(
                        text: 'Series Connection:',
                        style: TextStyle(
                          fontStyle: FontStyle.italic,
                        ),
                        children: <TextSpan>[
                          TextSpan(
                            text:
                                ' To wire solar panels in series, connect the positive terminal on the first panel to the negative terminal on the next, and so on. The resulting voltage will be the sum of all of the panel voltages in the series. However, the total current will be equal to the output current of a single panel with the minmum current. For example, lets say we have three same panels with 18-volt, 6-amp panels wired in series. The output voltage is 54 volts (18V + 18V + 18V = 54V), yet the output current is still 6 amps.',
                            style: TextStyle(
                                fontStyle: FontStyle.normal,
                                color: Colors.green),
                          ),
                          TextSpan(
                            text: ' Parallel Connection:',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color.fromARGB(255, 179, 34, 147)),
                          ),
                          TextSpan(
                            text:
                                ' To wire solar panels in parallel, connect all of the positive terminals on each panel together and then do the same for the negative terminals. The resulting current will be the sum of all of the panel amperages in the parallel array. However, the total voltage will be equal to the output voltage of a single panel. For example, lets say we have three same solar panels with 18-volt, 6-amp panels wired in parallel. The output current is 18 amps (6A + 6A + 6A = 18A), yet the output voltage is still 18 volts.',
                            style: TextStyle(fontStyle: FontStyle.normal),
                          ),
                        ],
                      ),
                    ),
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
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 0,
                mainAxisSpacing: 0,
              ),
              itemCount:
                  isParallel ? solarPanels.length * 2 : solarPanels.length,
              itemBuilder: (context, index) {
                String imagePath;
                String batteryLabel;

                if (isParallel) {
                  imagePath = index % 2 == 0
                      ? 'assets/images/solarPanel.JPG'
                      : 'assets/images/solarConn2.JPG';
                  batteryLabel = 'Solar Panel ${index ~/ 2 + 1}';
                } else {
                  imagePath = 'assets/images/solarConn2.JPG';
                  batteryLabel = solarPanels[index];
                }

                return Container(
                  margin: const EdgeInsets.all(0),
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(imagePath),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      batteryLabel,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
