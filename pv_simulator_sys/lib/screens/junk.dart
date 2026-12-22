




// class CloudStorageInfo {
//   final String title;
//   final String imgSrc;

//   CloudStorageInfo({required this.title, required this.imgSrc});
// }

// class MyWidget extends StatelessWidget {
//   final List<CloudStorageInfo> cloudStorageInfo;

//   MyWidget({required this.cloudStorageInfo});

//   @override
//   Widget build(BuildContext context) {
//     return ListView.builder(
//       itemCount: cloudStorageInfo.length,
//       itemBuilder: (context, index) {
//         final info = cloudStorageInfo[index];
//         return GestureDetector(
//           onTap: () {
//             // Pass the index to the navigation callback
//             navigateToLocation(context, index);
//           },
//           child: Container(
//             // ... your container layout
//           ),
//         );
//       },
//     );
//   }

//   void navigateToLocation(BuildContext context, int index) {
//     // Handle navigation based on the index
//     if (index == 0) {
//       // Navigate to the first location
//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (context) => FirstLocationScreen(),
//         ),
//       );
//     } else if (index == 1) {
//       // Navigate to the second location
//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (context) => SecondLocationScreen(),
//         ),
//       );
//     } else if (index == 2) {
//       // Navigate to the third location
//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (context) => ThirdLocationScreen(),
//         ),
//       );
//     } else {
//       // Handle other indices or default navigation
//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (context) => DefaultLocationScreen(),
//         ),
//       );
//     }
//   }
// }
// Use code with caution.

// In this improved code:

// We've defined a separate navigateToLocation function to handle the navigation logic based on the index.
// Inside the GestureDetector's onTap callback, we pass the index as an argument to the navigateToLocation function.
// The navigateToLocation function uses the index to determine the appropriate navigation destination.
// This approach provides a cleaner and more modular way to handle navigation based on the index of the clicked item.




// import 'dart:convert';
// import 'dart:html';
// import 'package:http/http.dart' as http;

// Future<void> addAppliance(dynamic appliance) async {
//   print("addAppliance()");

//   if (appliance is! Map<String, dynamic>) {
//     List<dynamic> appliances = await fetchAppliances();
//     appliance = appliances.firstWhere((a) => a['name'] == appliance);
//   }

//   // get number of rows in table
//   var table = document.getElementById("appliance_table");
//   var num = table?.rows.length - 2;

//   // Increment the number of appliances by one
//   num++;
//   // Create a new table row element
//   var tr = document.createElement("tr");
//   // Create four table data elements for the appliance name, quantity, hours, and watt hours
//   var td1 = document.createElement("td");
//   var td2 = document.createElement("td");
//   var td3 = document.createElement("td");
//   var td4 = document.createElement("td");
//   var td5 = document.createElement("td");
//   var td6 = document.createElement("td");
//   // Create four input elements for the quantity, watts, hours, and watt hours
//   var input1 = document.createElement("input");
//   var input2 = document.createElement("input");
//   var input3 = document.createElement("input");
//   var input4 = document.createElement("input");
//   // Set the input attributes for the quantity, watts, hours, and watt hours
//   input1.setAttribute("type", "number");
//   input1.setAttribute("id", "q$num");
//   input1.setAttribute("value", "1");
//   input1.setAttribute("min", "0");
//   input1.setAttribute("onchange", "calculate()");
//   input2.setAttribute("type", "number");
//   input2.setAttribute("id", "w$num");
//   appliance != null ? input2.setAttribute("value", appliance['watts'].toString()) : input2.setAttribute("value", "0");
//   input2.setAttribute("min", "0");
//   input2.setAttribute("onchange", "calculate()");
//   input3.setAttribute("type", "number");
//   input3.setAttribute("id", "h$num");
//   input3.setAttribute("value", "0");
//   input3.setAttribute("min", "0");
//   input3.setAttribute("step", "0.01");
//   input3.setAttribute("onchange", "calculate()");
//   input4.setAttribute("type", "number");
//   input4.setAttribute("id", "wh$num");
//   input4.setAttribute("value", "0");
//   input4.setAttribute("min", "0");
//   input4.setAttribute("readonly", "true");
//   // Append the input elements to the table data elements
//   if (appliance != null) td1.appendChild(document.createTextNode(appliance['name']));
//   else td1.innerHTML = ('<input type="text" id="appliance_name" placeholder="Appliance Name">');
//   td2.appendChild(input1);
//   td3.appendChild(input2);
//   td4.appendChild(input3);
//   td5.appendChild(input4);
//   td6.innerHTML = '<span style="cursor: pointer" onclick="deleteRow(this)">x</span>';
//   // Append the table data elements to the table row element
//   tr.appendChild(td1);
//   tr.appendChild(td2);
//   tr.appendChild(td3);
//   tr.appendChild(td4);
//   tr.appendChild(td5);
//   tr.appendChild(td6);
//   // Insert the table row element before the last row of the table
//   var tableBody = table.getElementsByTagName("tbody")[0];
//   tableBody.insertBefore(tr, tableBody.children[tableBody.children.length - 1]);
//   // Reset the select element value to empty
//   select.value = "";
//   // Call the calculate function to update the total values
//   calculate();
// }

// void deleteRow(dynamic r) {
//   var i = r.parentNode.parentNode.rowIndex;
//   document.getElementById("appliance_table").deleteRow(i);
//   reassignIDs();
//   calculate();
// }

// Future<List<dynamic>> fetchAppliances() async {
//   print('fetchAppliances');
//   final response = await http.get(Uri.parse('./js/appliances_list.json'));
//   final data = jsonDecode(response.body);
//   return data;
// }

// void reassignIDs() {
//   var table = document.getElementById("appliance_table");
//   var rows = table.rows;
//   for (var i = 1; i < rows.length - 1; i++) {
//     rows[i].cells[1].children[0].setAttribute("id", "q$i");
//     rows[i].cells[2].children[0].setAttribute("id", "w$i");
//     rows[i].cells[3].children[0].setAttribute("id", "h$i");
//     rows[i].cells[4].children[0].setAttribute("id", "wh$i");
//   }
// }
// ////############################### 1st script from bottom $$$$$$$$
// onload functions

// void main() async {
//   print('onload');
//   List<Appliance> appliances = await fetchAppliances();
//   print(appliances);

//   // prefill table
//   for (int i = 0; i <= 2; i++) {
//     int randomNumber = (Random().nextInt(appliances.length) + 1).toInt();
//     addAppliance(appliances[randomNumber - 1]);
//   }

//   // prefill selection dropdown with appliances
//   DropdownButton<String> select = DropdownButton<String>(
//     items: appliances.map((appliance) {
//       return DropdownMenuItem<String>(
//         value: appliance.name,
//         child: Text(appliance.name),
//       );
//     }).toList(),
//     onChanged: (value) {
//       // Handle dropdown selection change
//     },
//   );
// }

// Future<List<Appliance>> fetchAppliances() async {
//   // Implement the logic to fetch appliances
//   return [
//     Appliance(name: 'Appliance 1'),
//     Appliance(name: 'Appliance 2'),
//     Appliance(name: 'Appliance 3'),
//   ];
// }

// void addAppliance(Appliance appliance) {
//   // Implement the logic to add an appliance to the table
// }

// class Appliance {
//   final String name;

//   Appliance({required this.name});
// }

// //############################### 2nd script from bottom $$$$$$$$
// void populateDropDown() {
//   print('populateDropDown');
//   var myDropdown = document.getElementById("myDropdown");
//   myDropdown?.classes.toggle("show");
//   if (myDropdown?.classes.contains("show") ?? false) {
//     var appliaceSearch = document.getElementById("myInput");
//     appliaceSearch?.value = '';
//     appliaceSearch?.focus();

//     var dropdown = document.getElementById("appliance_list");
//     dropdown?.innerHtml = '';
//     for (var i = 0; i < appliances.length; i++) {
//       var a = document.createElement("a");
//       a.innerHtml = appliances[i].name;
//       a.href = "#";
//       a.onClick = () {
//         document.getElementById("myInput")?.value = appliances[i];
//         filterFunction();
//       };
//       dropdown?.append(a);
//     }

//     var myDropdown = document.getElementById("myDropdown");
//     myDropdown?.addEventListener("focusout", (_) {
//       myDropdown.classes.remove("show");
//     });
//   }
// }

// void filterFunction() {
//   print('filterFunction');
//   var input = document.getElementById("myInput");
//   var filter = (input?.value ?? '').toUpperCase();
//   var div = document.getElementById("myDropdown");
//   var applianceList = document.getElementById("myDropdown")?.getElementsByTagName("a");
//   print(filter);
//   print(applianceList?.length ?? 0);
//   for (var i = 0; i < (applianceList?.length ?? 0); i++) {
//     print('loop $i');
//     print(applianceList?[i]);
//     var txtValue = applianceList?[i].text ?? '';
//     print(txtValue);
//     if (txtValue.toUpperCase().contains(filter)) {
//       var val = txtValue.toUpperCase().indexOf(filter);
//       print(val);
//       applianceList?[i].style.display = "";
//     } else {
//       print('not found');
//       applianceList?[i].style.display = "none";
//     }
//   }
// }

// //###############################   3rd script from bottom $$$$$$$$
// import 'dart:html';

// void calculate() {
//   num totalW = 0;
//   num totalWH = 0;
//   num totalKWH = 0;
//   num enterKWH = 0;
//   TableElement table = querySelector("#appliance_table") as TableElement;
//   List<TableRowElement> rows = table.getElementsByTagName("tr").toList();
//   for (int i = 1; i < rows.length - 1; i++) {
//     TableRowElement row = rows[i];
//     num quantity, watts, hours, wh;

//     if (row.getElementsByTagName("input")[0].id == "appliance_name") {
//       quantity = num.parse(row.getElementsByTagName("input")[1].value);
//       watts = num.parse(row.getElementsByTagName("input")[2].value);
//       hours = num.parse(row.getElementsByTagName("input")[3].value);
//       wh = row.getElementsByTagName("input")[4] as InputElement;
//     } else {
//       quantity = num.parse(row.getElementsByTagName("input")[0].value);
//       watts = num.parse(row.getElementsByTagName("input")[1].value);
//       hours = num.parse(row.getElementsByTagName("input")[2].value);
//       wh = row.getElementsByTagName("input")[3] as InputElement;
//     }
//     num whValue = watts * hours * quantity;
//     wh.value = whValue.toStringAsFixed(2);
//     totalW += watts * quantity;
//     totalWH += whValue;
//   }
//   querySelector("#totalW").value = totalW.toStringAsFixed(2);
//   querySelector("#totalWH").value = totalWH.toStringAsFixed(2);
//   querySelector("#totalKWH").value = (totalWH / 1000).toStringAsFixed(2);
//   querySelector("#enterKWH").value = (totalWH / 1000).toStringAsFixed(2);
// }

// void clearAll() {
//   TableElement table = querySelector("#appliance_table") as TableElement;
//   List<TableRowElement> rows = table.getElementsByTagName("tr").toList();

//   for (int i = 1; i <= rows.length - 2; i++) {
//     // Get the input elements for the quantity, watts, hours, and watt hours
//     InputElement q = querySelector("#q$i") as InputElement;
//     InputElement w = querySelector("#w$i") as InputElement;
//     InputElement h = querySelector("#h$i") as InputElement;
//     InputElement wh = querySelector("#wh$i") as InputElement;
//     // Set the input values to zero
//     q.value = "0";
//     w.value = "0";
//     h.value = "0";
//     wh.value = "0";
//   }
//   // Set the total values to zero
//   querySelector("#totalW").value = "0";
//   querySelector("#totalWH").value = "0";
//   querySelector("#totalKWH").value = "0";
//   querySelector("#enterKWH").value = "0";
// }

// //###############################   4th script from bottom $$$$$$$$
// /import 'dart:html';

// void calculateSystemSize() {
//   // harare effective sun hours
//   // TODO: Implement selection from winter to summer. Get recent data.
//   const double summerEffectiveSunHours = 8.3;
//   const double winterEffectiveSunHours = 4.5;
//   const double systemEfficiency = 0.73;
//   const double solarPanelOutput = 250; // TODO enable selection of solar panel output
//   const double solarPanelPrice = 120; // Assuming 200W panel

//   double totalWH = double.parse(querySelector('#totalWH')?.value ?? '0');

//   // panel selection
//   InputElement? solarPanelPower = querySelector('#solarPanelPower');
//   InputElement? numberOfSolarPanels = querySelector('#numberOfSolarPanels');
//   InputElement? panelCost = querySelector('#panelCost');

//   solarPanelPower?.value = (totalWH / (summerEffectiveSunHours * systemEfficiency)).toStringAsFixed(2);
//   numberOfSolarPanels?.value = (double.parse(solarPanelPower?.value ?? '0') / solarPanelOutput).ceil().toString();
//   panelCost?.value = (double.parse(numberOfSolarPanels?.value ?? '0') * solarPanelPrice).toString();

//   // battery selection
//   const double batteryVoltage = 12; // TODO enable selection of battery voltage
//   const double batteryEfficiency = 0.85; // TODO enable selection of battery efficiency
//   const double batteryDepthOfDischarge = 0.85; // TODO enable selection of battery depth of discharge
//   const double batterySize = 200; // TODO enable selection of battery size
//   const double batteryPrice = 400; // TODO enable variable price selection

//   InputElement? batteryCapacity = querySelector('#batteryCapacity');
//   InputElement? numberOfBatteries = querySelector('#numberOfBatteries');
//   InputElement? batteryCost = querySelector('#batteryCost');

//   batteryCapacity?.value = (totalWH / (batteryVoltage * batteryEfficiency * batteryDepthOfDischarge)).toStringAsFixed(2);
//   print(batteryCapacity?.value);
//   print('Battery Capacity');
//   numberOfBatteries?.value = (double.parse(batteryCapacity?.value ?? '0') / batterySize).ceil().toString();
//   batteryCost?.value = (double.parse(numberOfBatteries?.value ?? '0') * batteryPrice).toString();

//   // inverter selection
//   // TODO enable selection of inverter efficiency
//   const double inverterEfficiency = 0.75;
//   const double inverterPrice = 260;

//   double totalW = double.parse(querySelector('#totalW')?.value ?? '0');
//   InputElement? inverterPower = querySelector('#inverterPower');
//   // InputElement? inverterCost = querySelector('#inverterCost');

//   inverterPower?.value = ((totalW * 1.5) / inverterEfficiency).toStringAsFixed(2);
//   // inverterCost.value = 

//   // charge controller selection
//   InputElement? chargeControllerPower = querySelector('#chargeControllerPower');
//   chargeControllerPower?.value = (double.parse(solarPanelPower?.value ?? '0') / batteryVoltage).toStringAsFixed(2);
// }

// //###############################   1st div element from bottom $$$$$$$$
// //import 'dart:html';

// void main1() {
//   querySelector('#calculateButton')?.onClick.listen((event) {
//     calculateSystemSize();
//   });
// }

// //void calculateSystemSize() {
//   // Calculate system size logic here
// //}

// void main2() {
//   DivElement container = DivElement();

//   ButtonElement calculateButton = ButtonElement()
//     ..text = 'Calculate System Size'
//     ..style.margin = '0 auto'
//     ..style.display = 'block'
//     ..id = 'calculateButton';
//   calculateButton.onClick.listen((event) {
//     calculateSystemSize();
//   });

//   TableElement table = TableElement();

//   TableRowElement solarHeaderRow = TableRowElement();
//   TableCellElement solarHeaderCell = TableCellElement()
//     ..text = 'Solar';
//   solarHeaderRow.append(solarHeaderCell);
//   table.append(solarHeaderRow);

//   TableRowElement solarPanelPowerRow = TableRowElement();
//   TableCellElement solarPanelPowerLabelCell = TableCellElement()
//     ..text = 'Required Power from Solar Panel:';
//   TableCellElement solarPanelPowerInputCell = TableCellElement();
//   InputElement solarPanelPowerInput = InputElement()
//     ..type = 'number'
//     ..id = 'solarPanelPower'
//     ..value = '0'
//     ..min = '0'
//     ..readOnly = true;
//   solarPanelPowerInputCell.append(solarPanelPowerInput);
//   solarPanelPowerRow..append(solarPanelPowerLabelCell)..append(solarPanelPowerInputCell);
//   table.append(solarPanelPowerRow);

//   // Add the remaining table rows and cells here

//   container..append(calculateButton)..append(table);
//   document.body?.append(container);
// }

// //###############################   2nd div element and the last div from bottom $$$$$$$$
// //import 'dart:html';

// // void main3() {
// //   // Add your code here
// // }

// // void calculate() {
// //   // Calculate logic here
// // }

// // void addAppliance([String? value]) {
// //   // Add appliance logic here
// // }

// // void clearAll() {
// //   // Clear all fields logic here
// // }

// void main4() {
//   DivElement container = DivElement();

//   HeadingElement heading = HeadingElement.h1()
//     ..text = 'Solar Way Load Calculator';

//   TableElement applianceTable = TableElement()
//     ..id = 'appliance_table';

//   TableRowElement headerRow = TableRowElement();
//   TableCellElement applianceHeaderCell = TableCellElement()
//     ..text = 'Appliance';
//   TableCellElement quantityHeaderCell = TableCellElement()
//     ..text = 'Quantity';
//   TableCellElement wattsHeaderCell = TableCellElement()
//     ..text = 'Watts (Volts x Amps)';
//   TableCellElement hoursOnHeaderCell = TableCellElement()
//     ..text = 'Hours On Per Day';
//   TableCellElement wattHoursHeaderCell = TableCellElement()
//     ..text = 'Watt Hours Per Day';
//   headerRow
//     ..append(applianceHeaderCell)
//     ..append(quantityHeaderCell)
//     ..append(wattsHeaderCell)
//     ..append(hoursOnHeaderCell)
//     ..append(wattHoursHeaderCell);
//   applianceTable.append(headerRow);

//   TableRowElement applianceRow = TableRowElement();
//   TableCellElement applianceCell = TableCellElement();
//   SelectElement select = SelectElement()
//     ..id = 'select'
//     ..onChange.listen((event) {
//       addAppliance(select.value);
//     });
//   applianceCell.append(select);
//   TableCellElement buttonCell = TableCellElement()
//     ..colSpan = 4;
//   ButtonInputElement addButton = ButtonInputElement()
//     ..type = 'button'
//     ..id = 'add'
//     ..value = '+ Add Appliance'
//     ..onClick.listen((event) {
//       addAppliance();
//     });
//   ButtonInputElement clearButton = ButtonInputElement()
//     ..type = 'button'
//     ..id = 'clear'
//     ..value = 'Clear All Fields'
//     ..onClick.listen((event) {
//       clearAll();
//     });
//   buttonCell..append(addButton)..append(clearButton);
//   applianceRow
//     ..append(applianceCell)
//     ..append(buttonCell);
//   applianceTable.append(applianceRow);

//   DivElement totalDiv = DivElement();
//   TableElement totalTable = TableElement()
//     ..style.width = '50%';

//   TableRowElement totalWattsRow = TableRowElement();
//   TableCellElement totalWattsLabelCell = TableCellElement()
//     ..text = 'Total Watts - (Peak Load):';
//   TableCellElement totalWattsInputCell = TableCellElement();
//   InputElement totalWattsInput = InputElement()
//     ..type = 'number'
//     ..id = 'totalW'
//     ..min = '0'
//     ..readOnly = true;
//   totalWattsInputCell.append(totalWattsInput);
//   totalWattsRow
//     ..append(totalWattsLabelCell)
//     ..append(totalWattsInputCell);
//   totalTable.append(totalWattsRow);

//   TableRowElement totalWattHoursRow = TableRowElement();
//   TableCellElement totalWattHoursLabelCell = TableCellElement()
//     ..text = 'Total Watt Hours Per Day:';
//   TableCellElement totalWattHoursInputCell = TableCellElement();
//   InputElement totalWattHoursInput = InputElement()
//     ..type = 'number'
//     ..id = 'totalWH'
//     ..min = '0'
//     ..readOnly = true;
//   totalWattHoursInputCell.append(totalWattHoursInput);
//   totalWattHoursRow
//     ..append(totalWattHoursLabelCell)
//     ..append(totalWattHoursInputCell);
//   totalTable.append(totalWattHoursRow);

//   TableRowElement totalKWHRow = TableRowElement();
//   TableCellElement totalKWHLabelCell = TableCellElement()
//     ..text = 'Kilowatt Hours Per Month:';
//   TableCellElement totalKWHInputCell = TableCellElement();
//   InputElement totalKWHInput = InputElement()
//     ..type = 'number'
//     ..id = 'totalKWH'
//     ..value = '56'
//     ..min = '0'
//     ..readOnly = true;
//   totalKWHInputCell.append(totalKWHInput);
//   totalKWHRow
//     ..append(totalKWHLabelCell)
//     ..append(totalKWHInputCell);
//   totalTable.append(totalKWHRow);

//   totalDiv
//     ..append(totalTable)
//     ..appendText('kWh/mo If you already know this total, you can enter it here. ');
//   InputElement enterKWHInput = InputElement()
//     ..type = 'number'
//     ..id = 'enterKWH'
//     ..value = '0'
//     ..min = '0'
//     ..onChange.listen((event) {
//       calculate();
//     });
//  DivElement enterKWHDiv = DivElement()
//     ..append(enterKWHInput);
//   totalDiv.append(enterKWHDiv);

//   container
//     ..append(heading)
//     ..append(applianceTable)
//     ..append(totalDiv);

//   document.body?.append(container);
// }


// //##################### to try this if everything fails $$$$$$$$$$$$$$$
// //import 'package:flutter/material.dart';

// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Table with Dropdown and Input',
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//       ),
//       home: MyHomePage(),
//     );
//   }
// }

// class MyHomePage extends StatefulWidget {
//   @override
//   _MyHomePageState createState() => _MyHomePageState();
// }

// class _MyHomePageState extends State<MyHomePage> {
//   List<String> names = ['Name 1', 'Name 2'];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Table with Dropdown and Input'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             Table(
//               columnWidths: {
//                 0: FlexColumnWidth(2),
//                 1: FlexColumnWidth(3),
//               },
//               children: [
//                 TableRow(
//                   children: [
//                     TableCell(
//                       child: DropdownButtonFormField<String>(
//                         value: names[0],
//                         items: names.map((String name) {
//                           return DropdownMenuItem<String>(
//                             value: name,
//                             child: Text(name),
//                           );
//                         }).toList(),
//                         onChanged: (String? newValue) {
//                           setState(() {
//                             names[0] = newValue!;
//                           });
//                         },
//                       ),
//                     ),
//                     TableCell(
//                       child: TextField(
//                         decoration: InputDecoration(
//                           hintText: 'Enter value',
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 for (int i = 1; i < names.length; i++)
//                   TableRow(
//                     children: [
//                       TableCell(
//                         child: DropdownButtonFormField<String>(
//                           value: names[i],
//                           items: names.map((String name) {
//                             return DropdownMenuItem<String>(
//                               value: name,
//                               child: Text(name),
//                             );
//                           }).toList(),
//                           onChanged: (String? newValue) {
//                             setState(() {
//                               names[i] = newValue!;
//                             });
//                           },
//                         ),
//                       ),
//                       TableCell(
//                         child: TextField(
//                           decoration: InputDecoration(
//                             hintText: 'Enter value',
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//               ],
//             ),
//             SizedBox(height: 16),
//             ElevatedButton(
//               onPressed: () {
//                 setState(() {
//                   names.add('Name ${names.length + 1}');
//                 });
//               },
//               child: Text('Add Name'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
/////////////////////// #######################
///class MyCustomForm extends StatefulWidget {
//   @override
//   _MyCustomFormState createState() => _MyCustomFormState();
// }

// class _MyCustomFormState extends State<MyCustomForm> {
//   final _formKey = GlobalKey<FormState>(); // Unique identifier for the form
//   List<Appliance> appliances = []; // Initialize your list of appliances

//   void calculateWattHours(Appliance appliance) {
//     // Implement your calculation logic here
//     // ...
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Form(
//       key: _formKey,
//       child: Column(
//         children: [
//           // Other form fields...
//           TableCell(
//             child: TextFormField(
//               decoration: const InputDecoration(
//                 hintText: 'Input',
//               ),
//               keyboardType: TextInputType.number,
//               validator: (value) {
//                 if (value!.isEmpty) {
//                   return 'Enter Quantity';
//                 }
//                 return null; // No error
//               },
//               onChanged: (value) {
//                 setState(() {
//                   appliances[i].quantity = int.tryParse(value) ?? 0;
//                   if (_formKey.currentState!.validate()) {
//                     // Form is valid, invoke the calculation
//                     calculateWattHours(appliances[i]);
//                   }
//                 });
//               },
//             ),
//           ),
//           // Other widgets...
//         ],
//       ),
//     );
//   }
// }
//////////////////#########################
///import 'package:pdf/pdf.dart';
// import 'package:pdf/widgets.dart' as pw;

// // Create a PDF document
// final pdf = pw.Document();

// // Add pages, headers, and content to the PDF
// pdf.addPage(
//   pw.Page(
//     build: (pw.Context context) {
//       return pw.Center(
//         child: pw.Text('My Calculations'),
//       );
//     },
//   ),
// );

// // Save the PDF to a file or display it
// // (You can save it to Firebase Storage or local storage)

// // Display the PDF (optional)
// // You can use a PDF viewer widget to display the generated PDF.
// // Inside your PDF generation function:
// void generateAndSavePDF(List<Appliance> appliances) {
//   final pdf = pw.Document();

//   // Add headers, metadata, and other content to the PDF

//   // Add a table with rows for each appliance
//   pdf.addPage(
//     pw.Page(
//       build: (pw.Context context) {
//         return pw.Table(
//           children: [
//             // Header row
//             pw.TableRow(
//               children: [
//                 pw.Text('Appliance'),
//                 pw.Text('Watt-Hours/Day'),
//                 // Other columns...
//               ],
//             ),
//             // Rows for each appliance
//             for (var appliance in appliances)
//               pw.TableRow(
//                 children: [
//                   pw.Text(appliance.name),
//                   pw.Text(appliance.wattsHoursPerDay.toStringAsFixed(2)),
//                   // Other cells...
//                 ],
//               ),
//           ],
//         );
//       },
//     ),
//   );

//   // Save the PDF to a file (platform-specific code)
//   // Display the PDF (optional)
// }
///////import 'package:flutter/material.dart';
// import 'package:pdf/widgets.dart' as pw;
// import 'package:printing/printing.dart';

// class PdfGenerator {
//   Future<void> generatePdf(BuildContext context, List<Appliance> appliances, int numInverters, int numBatteries, int numSolarPanels, int chargeControllerReq) async {
//     final pdf = pw.Document();

//     pdf.addPage(
//       pw.Page(
//         build: (pw.Context context) {
//           return pw.Column(
//             crossAxisAlignment: pw.CrossAxisAlignment.start,
//             children: [
//               pw.Text('Requirements', style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold)),
//               pw.SizedBox(height: 16),
//               pw.Text('Inverters required/month: $numInverters W'),
//               pw.Text('Number of Batteries required/month each @ 12V: $numBatteries'),
//               pw.Text('Number of Solar panels required/month each @ 250AH: $numSolarPanels'),
//               pw.Text('Charge controller required: $chargeControllerReq A'),
//               pw.SizedBox(height: 16),
//               pw.Text('Appliances', style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold)),
//               pw.Table(
//                 border: pw.TableBorder.all(),
//                 children: [
//                   pw.TableRow(
//                     children: [
//                       pw.Text('Appliance Name', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
//                       pw.Text('Quantity', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
//                       pw.Text('Hours On/Day', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
//                       pw.Text('Power', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
//                       pw.Text('Watt Hours/Day', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
//                     ],
//                   ),
//                   for (var appliance in appliances)
//                     pw.TableRow(
//                       children: [
//                         pw.Text(appliance.name),
//                         pw.Text('${appliance.quantity}'),
//                         pw.Text('${appliance.hoursOnPerDay}'),
//                         pw.Text('${appliance.power}'),
//                         pw.Text('${appliance.wattHoursPerDay}'),
//                       ],
//                     ),
//                 ],
//               ),
//             ],
//           );
//         },
//       ),
//     );

//     await Printing.layoutPdf(
//       onLayout: (PdfPageFormat format) async => pdf.save(),
//     );
//   }
// }

// ElevatedButton(
//   child: const Text('Generate PDF'),
//   onPressed: () {
//     PdfGenerator().generatePdf(context, appliances, numInverters, numBatteries, numSolarPanels, chargeControllerReq);
//   },
// ),

// class Appliance {
//   String name;
//   int quantity;
//   double hoursOnPerDay;
//   int power;
//   int wattHoursPerDay;

//   Appliance({
//     required this.name,
//     required this.quantity,
//     required this.hoursOnPerDay,
//     required this.power,
//     required this.wattHoursPerDay,
//   });
// }