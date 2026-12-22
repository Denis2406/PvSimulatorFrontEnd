// import 'package:flutter/material.dart';
// import 'package:pv_simulator_sys/screens/dashbord_screen.dart';
// import 'package:pv_simulator_sys/screens/responsive.dart';
// import 'package:pv_simulator_sys/screens/sidemenu_screen.dart';

//44444444444444444444444444444444444444


//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'PV Simulator',
//       theme: ThemeData(
//         colorScheme: defaultColorScheme,
//         primarySwatch: Colors.blue,
//       ),
//       debugShowCheckedModeBanner: false,
//       home: const LoginPage(
//         LoginForm(
//           title: "Login Ui",
//           errorMessage: 'Invalid token. Please login again.',
//         ),
//         loginFailed: false,
//       ),
//       routes: {
//         //dashboard routes here
//         SideMenu.routeName: (context) => const SideMenu(),
//         Dashboard.routeName: (context) {
//           // Use ProviderScope.containerOf to access the provider
//           final container = ProviderScope.containerOf(context);
//           final String token = container.read(tokenProvider);
//           return Dashboard(token: token);
//         },
//         UserListScreen.routeName: (context) => const UserListScreen(),
//         EditUser.routeName: (context) => const EditUser(),
//         UserViewScreen.routeName: (context) => UserViewScreen(
//               userObject: ModalRoute.of(context)!.settings.arguments,
//             ),
//         ApplianceListScreen.routeName: (context) => const ApplianceListScreen(),
//         ApplianceFormScreen.routeName: (context) => const ApplianceFormScreen(),
//         EditAppliance.routeName: (context) => const EditAppliance(),
//         ApplianceViewScreen.routeName: (context) => ApplianceViewScreen(
//               applianceObject: ModalRoute.of(context)!.settings.arguments,
//             ),
//         CalculatorScreen.routeName: (context) => const CalculatorScreen(),
//         SolarPVCalculator.routeName: (context) => SolarPVCalculator(),
//         PdfListScreen.routeName: (context) => PdfListScreen(),
//       },
//     );
//   }
// } kindly provide the updated code with that footer 


// class MainScreen extends StatelessWidget {
//   const MainScreen({super.key});
//   static const String routeName = "/mainDashbord";

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             if (Responsive.isDesktop(context))
//               const Expanded(
//                 child: SideMenu(),
//               ),
//             const Expanded(
//               flex: 5,
//               child: DashboardScreen(),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }

// class DrawerListTile extends StatelessWidget {
//   const DrawerListTile({
//     required this.title,
//     required this.svgSrc,
//     required this.press,
//     super.key,
//   });
//   final String title;
//   final String svgSrc;
//   final VoidCallback press;

//   @override
//   Widget build(BuildContext context) {
//     return ListTile(
//       onTap: press,
//       horizontalTitleGap: 0.0,
//       leading: SvgPicture.asset(
//         svgSrc,
//         color: Colors.white54,
//         height: 16,
//       ),
//       title: Text(
//         title,
//         style: TextStyle(
//           color: Colors.white54,
//         ),
//       ),
//     );
//   }
// }
///33333333333333333333333333333333333###################
///import 'package:flutter/material.dart';

// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Solar Way Load Calculator',
//       home: Scaffold(
//         appBar: AppBar(
//           title: Text('Solar Way Load Calculator'),
//         ),
//         body: ApplianceTable(),
//       ),
//     );
//   }
// }

// class Appliance {
//   String name;
//   int quantity;
//   double watts;

//   Appliance({this.name, this.quantity, this.watts});
// }

// class ApplianceTable extends StatefulWidget {
//   @override
//   _ApplianceTableState createState() => _ApplianceTableState();
// }

// class _ApplianceTableState extends State<ApplianceTable> {
//   List<Appliance> appliances = [];

//   void addAppliance() {
//     setState(() {
//       appliances.add(Appliance(name: '', quantity: 0, watts: 0));
//     });
//   }

//   void removeAppliance(int index) {
//     setState(() {
//       appliances.removeAt(index);
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         RaisedButton(
//           onPressed: addAppliance,
//           child: Text('Add Appliance'),
//         ),
//         Table(
//           border: TableBorder.all(),
//           children: [
//             TableRow(
//               children: [
//                 TableCell(
//                   child: Text('Appliance'),
//                 ),
//                 TableCell(
//                   child: Text('Quantity'),
//                 ),
//                 TableCell(
//                   child: Text('Watts'),
//                 ),
//                 TableCell(
//                   child: Text('Actions'),
//                 ),
//               ],
//             ),
//             for (int i = 0; i < appliances.length; i++)
//               TableRow(
//                 children: [
//                   TableCell(
//                     child: TextFormField(
//                       initialValue: appliances[i].name,
//                       onChanged: (value) {
//                         setState(() {
//                           appliances[i].name = value;
//                         });
//                       },
//                     ),
//                   ),
//                   TableCell(
//                     child: TextFormField(
//                       initialValue: appliances[i].quantity.toString(),
//                       onChanged: (value) {
//                         setState(() {
//                           appliances[i].quantity = int.parse(value);
//                         });
//                       },
//                     ),
//                   ),
//                   TableCell(
//                     child: TextFormField(
//                       initialValue: appliances[i].watts.toString(),
//                       onChanged: (value) {
//                         setState(() {
//                           appliances[i].watts = double.parse(value);
//                         });
//                       },
//                     ),
//                   ),
//                   TableCell(
//                     child: IconButton(
//                       icon: Icon(Icons.delete),
//                       onPressed: () => removeAppliance(i),
//                     ),
//                   ),
//                 ],
//               ),
//           ],
//         ),
//       ],
//     );
//   }
// }

///////#############################################
///import 'package:flutter/material.dart';

// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Solar Way Load Calculator',
//       home: Scaffold(
//         appBar: AppBar(
//           title: Text('Solar Way Load Calculator'),
//         ),
//         body: ApplianceTable(),
//       ),
//     );
//   }
// }

// class Appliance {
//   String name;
//   int quantity;
//   double watts;

//   Appliance({this.name, this.quantity, this.watts});
// }

// class ApplianceTable extends StatefulWidget {
//   @override
//   _ApplianceTableState createState() => _ApplianceTableState();
// }

// class _ApplianceTableState extends State<ApplianceTable> {
//   List<Appliance> appliances = [
//     Appliance(name: 'Appliance 1', quantity: 1, watts: 100),
//     Appliance(name: 'Appliance 2', quantity: 2, watts: 200),
//     Appliance(name: 'Appliance 3', quantity: 3, watts: 300),
//   ];

//   bool showAllAppliances = false;

//   void removeAppliance(int index) {
//     setState(() {
//       appliances.removeAt(index);
//     });
//   }

//   void addAppliance(Appliance appliance) {
//     setState(() {
//       appliances.add(appliance);
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     List<Appliance> displayedAppliances =
//         showAllAppliances ? appliances : appliances.take(1).toList();

//     return Column(
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text('Show All Appliances'),
//             Switch(
//               value: showAllAppliances,
//               onChanged: (value) {
//                 setState(() {
//                   showAllAppliances = value;
//                 });
//               },
//             ),
//           ],
//         ),
//         RaisedButton(
//           onPressed: () {
//             // Show a dialog to select an existing appliance
//             showDialog(
//               context: context,
//               builder: (BuildContext context) {
//                 return AlertDialog(
//                   title: Text('Select an Appliance'),
//                   content: DropdownButton<Appliance>(
//                     value: null,
//                     items: appliances.map((Appliance appliance) {
//                       return DropdownMenuItem<Appliance>(
//                         value: appliance,
//                         child: Text(appliance.name),
//                       );
//                     }).toList(),
//                     onChanged: (Appliance selectedAppliance) {
//                       addAppliance(selectedAppliance);
//                       Navigator.of(context).pop();
//                     },
//                   ),
//                 );
//               },
//             );
//           },
//           child: Text('Add Appliance'),
//         ),
//         Table(
//           border: TableBorder.all(),
//           children: [
//             TableRow(
//               children: [
//                 TableCell(
//                   child: Text('Appliance'),
//                 ),
//                 TableCell(
//                   child: Text('Quantity'),
//                 ),
//                 TableCell(
//                   child: Text('Watts'),
//                 ),
//                 TableCell(
//                   child: Text('Actions'),
//                 ),
//               ],
//             ),
//             for (int i = 0; i < displayedAppliances.length; i++)
//               TableRow(
//                 children: [
//                   TableCell(
//                     child: Text(displayedAppliances[i].name),
//                   ),
//                   TableCell(
//                     child: Text(displayedAppliances[i].quantity.toString()),
//                   ),
//                   TableCell(
//                     child: Text(displayedAppliances[i].watts.toString()),
//                   ),
//                   TableCell(
//                     child: IconButton(
//                       icon: Icon(Icons.delete),
//                       onPressed: () => removeAppliance(i),
//                     ),
//                   ),
//                 ],
//               ),
//           ],
//         ),
//       ],
//     );
//   }
// }
///$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$$
///import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';

// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Solar Way Load Calculator',
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//       ),
//       home: MyHomePage(title: 'Solar Way Load Calculator'),
//     );
//   }
// }

// class MyHomePage extends StatefulWidget {
//   MyHomePage({Key key, this.title}) : super(key: key);

//   final String title;

//   @override
//   _MyHomePageState createState() => _MyHomePageState();
// }

// class _MyHomePageState extends State<MyHomePage> {
//   List<Appliance> appliances = [];

//   @override
//   void initState() {
//     super.initState();
//     fetchAppliances();
//   }

//   Future<void> fetchAppliances() async {
//     final response = await http.get(Uri.parse('http://localhost:5000/api/appliance'));
//     if (response.statusCode == 200) {
//       final List<dynamic> data = jsonDecode(response.body);
//       setState(() {
//         appliances = data.map((json) => Appliance.fromJson(json)).toList();
//       });
//     }
//   }

//   Future<void> addAppliance(Appliance appliance) async {
//     final response = await http.post(
//       Uri.parse('http://localhost:5000/api/appliance'),
//       headers: <String, String>{
//         'Content-Type': 'application/json',
//       },
//       body: jsonEncode(appliance.toJson()),
//     );
//     if (response.statusCode == 200) {
//       fetchAppliances();
//     }
//   }

//   Future<void> removeAppliance(String name) async {
//     final response = await http.delete(Uri.parse('http://localhost:5000/api/appliance/$name'));
//     if (response.statusCode == 200) {
//       fetchAppliances();
//     }
//   }

//   Future<void> calculateSystemSize() async {
//     final response = await http.get(Uri.parse('http://localhost:5000/api/appliance/calculate'));
//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       print('System Size: $data');
//       // Handle the calculated system size as needed
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(widget.title),
//       ),
//       body: Column(
//         children: [
//           Text(
//             'Appliances',
//             style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//           ),
//           Expanded(
//             child: ListView.builder(
//               itemCount: appliances.length,
//               itemBuilder: (context, index) {
//                 final appliance = appliances[index];
//                 return ListTile(
//                   title: Text(appliance.name),
//                   subtitle: Text('Quantity: ${appliance.quantity}, Watts: ${appliance.watts}'),
//                   trailing: IconButton(
//                     icon: Icon(Icons.delete),
//                     onPressed: () => removeAppliance(appliance.name),
//                   ),
//                 );
//               },
//             ),
//           ),
//           SizedBox(height: 20),
//           Text(
//             'Add Appliance',
//             style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//           ),
//           Padding(
//             padding: EdgeInsets.all(16),
//             child: Form(
//               child: Column(
//                 children: [
//                   TextFormField(
//                     decoration: InputDecoration(labelText: 'Name'),
//                     onChanged: (value) {},
//                   ),
//                   TextFormField(
//                     decoration: InputDecoration(labelText: 'Quantity'),
//                     keyboardType: TextInputType.number,
//                     onChanged: (value) {},
//                   ),
//                   TextFormField(
//                     decoration: InputDecoration(labelText: 'Watts'),
//                     keyboardType: TextInputType.number,
//                     onChanged: (value) {},
//                   ),
//                   SizedBox(height: 20),
//                   ElevatedButton(
//                     onPressed: () {
//                       // Add the appliance using the form values
//                       addAppliance(Appliance(
//                         name: '',
//                         quantity: 0,
//                         watts: 0,
//                       ));
//                     },
//                     child: Text('Add Appliance'),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           SizedBox(height: 20),
//           ElevatedButton(
//             onPressed: calculateSystemSize,
//             child: Text('Calculate System Size'),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class Appliance {
//   final String name;
//   final int quantity;
//   final double watts;

//   Appliance({
//     required this.name,
//     required this.quantity,
//     required this.watts,
//   });

//   factory Appliance.fromJson(Map<String, dynamic> json) {
//     return Appliance(
//       name: json['name'],
//       quantity: json['quantity'],
//       watts: json['watts'].toDouble(),
//     );
//   }
