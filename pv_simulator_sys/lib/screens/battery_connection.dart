import 'package:flutter/material.dart';
import 'package:pv_simulator_sys/screens/pv_size_calc.dart';

class BatteryGrid extends StatefulWidget {
  static const String routeName = "/battery_conn";

  const BatteryGrid({super.key});
  @override
  _BatteryGridState createState() => _BatteryGridState();
}

class _BatteryGridState extends State<BatteryGrid> {
  List<String> batteries = [];
  bool isParallel = false;
  final TextEditingController _controller = TextEditingController();

  void updateBatteryList() {
    int count = int.tryParse(_controller.text) ?? 0;
    setState(() {
      batteries = List.generate(count, (index) => 'Battery ${index + 1}');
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
        title: const Text('Battery Arrangement'),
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
                labelText: 'Enter number of batteries',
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
                        text: 'Series Connection',
                        style: TextStyle(
                          fontStyle: FontStyle.italic,
                        ),
                        children: <TextSpan>[
                          TextSpan(
                            text:
                                ' involve connecting 2 or more batteries together to increase the voltage of the battery system but keeps the same amp-hour rating. Keep in mind in series connections each battery needs to have the same voltage and capacity rating, or you can end up damaging the battery. To connect batteries in series, you connect the positive terminal of one battery to the negative of another until the desired voltage is achieved. When charging batteries in series, you need to utilize a charger that matches the system voltage. We recommend you charge each battery individually, with a multi-bank charger, to avoid an imbalance between batteries.',
                            style: TextStyle(
                                fontStyle: FontStyle.normal,
                                color: Colors.green),
                          ),
                          TextSpan(
                            text: ' Parallel Connection',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color.fromARGB(255, 179, 34, 147)),
                          ),
                          TextSpan(
                            text:
                                ' involve connecting 2 or more batteries together to increase the amp-hour capacity of the battery bank, but your voltage stays the same. To connect batteries in parallel, the positive terminals are connected together via a cable and the negative terminals are connected together with another cable until you reach your desired capacity. A parallel connection is not meant to allow your batteries to power anything above its standard voltage output, but rather increase the duration for which it could power equipment. It’s important to note that when charging batteries that are connected in parallel, the increased amp-hour capacity may require a longer charge time.',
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
              itemCount: isParallel ? batteries.length * 2 : batteries.length,
              itemBuilder: (context, index) {
                String imagePath;
                String batteryLabel;

                if (isParallel) {
                  imagePath = index % 2 == 0
                      ? 'assets/images/batteryConn1.JPG'
                      : 'assets/images/batteryConn.JPG';
                  batteryLabel = 'Battery ${index ~/ 2 + 1}';
                } else {
                  imagePath = 'assets/images/batteryConn.JPG';
                  batteryLabel = batteries[index];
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
