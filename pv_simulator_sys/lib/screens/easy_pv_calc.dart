import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pv_simulator_sys/screens/constants/apliance_name_field.dart';

class Appliance {
  String name;
  int quantity;
  double hoursOnPerDay;
  int power;
  double wattHoursPerDay;

  Appliance({
    required this.name,
    this.quantity = 1,
    this.hoursOnPerDay = 0.0,
    this.power = 0,
    this.wattHoursPerDay = 0.0,
  });

  void calculateWattHours() {
    wattHoursPerDay = quantity * power * hoursOnPerDay;
  }
}

class EasyPVCalc extends StatefulWidget {
  const EasyPVCalc({Key? key}) : super(key: key);
  static const routeName = '/easy-pv-calc';

  @override
  _EasyPVCalcState createState() => _EasyPVCalcState();
}

class _EasyPVCalcState extends State<EasyPVCalc> {
  List<Appliance> appliances = [];

  // Form controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _quantityController =
      TextEditingController(text: '1');
  final TextEditingController _powerController =
      TextEditingController(text: '0');

  // Hours and minutes dropdown values
  int _selectedHours = 0;
  int _selectedMinutes = 0;

  // Focus nodes
  final FocusNode _nameFocus = FocusNode();
  final FocusNode _quantityFocus = FocusNode();
  final FocusNode _powerFocus = FocusNode();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isInitialized = false;

  List<int> get hoursList => List.generate(25, (index) => index);
  List<int> get minutesList => List.generate(12, (index) => index * 5);

  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  void _initializeData() {
    appliances = [];
    setState(() {
      _isInitialized = true;
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _quantityController.dispose();
    _powerController.dispose();
    _nameFocus.dispose();
    _quantityFocus.dispose();
    _powerFocus.dispose();
    super.dispose();
  }

  bool _validateForm() {
    if (_formKey.currentState!.validate()) {
      if (_selectedHours == 0 && _selectedMinutes == 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please select hours or minutes'),
            backgroundColor: Colors.orange,
            behavior: SnackBarBehavior.floating,
          ),
        );
        return false;
      }
      return true;
    }
    return false;
  }

  void _showValidationError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.orange,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // void _addAppliance() {
  //   if (!_validateForm()) {
  //     setState(() {
  //       double totalHours = _selectedHours + (_selectedMinutes / 60);

  //       Appliance newAppliance = Appliance(
  //         name: _nameController.text.trim(),
  //         quantity: int.tryParse(_quantityController.text.trim()) ?? 0,
  //         hoursOnPerDay: totalHours,
  //         power: int.tryParse(_powerController.text.trim()) ?? 0,
  //       );
  //       newAppliance.calculateWattHours();

  //       appliances.add(newAppliance);
  //       _clearForm();

  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(
  //           content: Text('${newAppliance.name} added successfully!'),
  //           backgroundColor: Colors.green,
  //           behavior: SnackBarBehavior.floating,
  //           duration: const Duration(seconds: 2),
  //         ),
  //       );
  //     });
  //   }
  // }

  void _addAppliance() {
    // Step 1: Validate all form fields using FormKey
    if (!_formKey.currentState!.validate()) {
      // Form validation failed - show notification
      _showValidationError('Please fill in all required fields correctly');
      return;
    }

    // Step 2: Additional validation for hours/minutes dropdowns
    if (_selectedHours == 0 && _selectedMinutes == 0) {
      _showValidationError('Please select hours or minutes');
      return;
    }

    // Step 3: Check if name is empty (double check)
    if (_nameController.text.trim().isEmpty) {
      _showValidationError('Please enter appliance name');
      _nameFocus.requestFocus();
      return;
    }

    // Step 4: Check if quantity is valid
    final quantity = int.tryParse(_quantityController.text);
    if (quantity == null || quantity < 1) {
      _showValidationError('Please enter a valid quantity (minimum 1)');
      _quantityFocus.requestFocus();
      return;
    }

    // Step 5: Check if power is valid
    final power = int.tryParse(_powerController.text);
    if (power == null || power < 0) {
      _showValidationError('Please enter a valid power (minimum 0)');
      _powerFocus.requestFocus();
      return;
    }

    // Step 6: All validations passed - add appliance
    setState(() {
      double totalHours = _selectedHours + (_selectedMinutes / 60);

      Appliance newAppliance = Appliance(
        name: _nameController.text.trim(),
        quantity: quantity,
        hoursOnPerDay: totalHours,
        power: power,
      );
      newAppliance.calculateWattHours();

      appliances.add(newAppliance);
      _clearForm();

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.check_circle, color: Colors.white),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '${newAppliance.name} added successfully!',
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
    });
  }

  void _clearForm() {
    _nameController.clear();
    _quantityController.text = '1';
    _powerController.text = '0';
    _selectedHours = 0;
    _selectedMinutes = 0;
    _nameFocus.requestFocus();
    _formKey.currentState?.reset();
  }

  void _removeAppliance(int index) {
    setState(() {
      String removedName = appliances[index].name;
      appliances.removeAt(index);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('$removedName removed'),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 1),
        ),
      );
    });
  }

  double _calculateTotalWattHours() {
    double total = 0;
    for (var appliance in appliances) {
      total += appliance.wattHoursPerDay;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    if (!_isInitialized) {
      return Scaffold(
        backgroundColor: Colors.grey[900],
        appBar: AppBar(
          title: const Text('Step by Step PV Calculator'),
          backgroundColor: Colors.grey[900],
          elevation: 0,
        ),
        body: const Center(
          child: CircularProgressIndicator(color: Colors.blue),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        title: const Text('Step by Step PV Calculator'),
        backgroundColor: Colors.grey[900],
        elevation: 0,
        actions: [
          if (appliances.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep, color: Colors.red),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    backgroundColor: Colors.grey[850],
                    title: const Text(
                      'Clear All',
                      style: TextStyle(color: Colors.white),
                    ),
                    content: const Text(
                      'Are you sure you want to clear all appliances?',
                      style: TextStyle(color: Color.fromARGB(255, 90, 85, 85)),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Cancel'),
                      ),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            appliances.clear();
                          });
                          Navigator.pop(context);
                        },
                        child: const Text(
                          'Clear All',
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    ],
                  ),
                );
              },
              tooltip: 'Clear all appliances',
            ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              // Input Form
              Expanded(
                child: SingleChildScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  child: _buildInputForm(),
                ),
              ),
              const SizedBox(height: 20),

              // Summary Card
              if (appliances.isNotEmpty) ...[
                _buildSummaryCard(),
                const SizedBox(height: 8),
              ],

              // Table or Empty State - Takes remaining space
              Expanded(
                child: appliances.isNotEmpty
                    ? Container(
                        decoration: BoxDecoration(
                          border:
                              Border.all(color: Colors.blue.withOpacity(0.3)),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: SingleChildScrollView(
                          scrollDirection: Axis.vertical,
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: _buildTable(),
                          ),
                        ),
                      )
                    : _buildEmptyState(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.devices_other,
            size: 60,
            color: Colors.grey[700],
          ),
          const SizedBox(height: 12),
          Text(
            'No Appliances Added',
            style: TextStyle(
              color: Colors.grey[500],
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Fill in all fields and tap "Add Appliance"',
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputForm() {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.grey[850],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue.withOpacity(0.3)),
      ),
      child: Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Appliance Name
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 3.0),
              child: ApplianceNameField(
                initialValue: '',
                controller: _nameController,
                onChanged: (value) {
                  setState(() {});
                },
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Enter appliance name';
                  }
                  for (var app in appliances) {
                    if (app.name.trim().toLowerCase() ==
                        value.trim().toLowerCase()) {
                      return 'Appliance already exists';
                    }
                  }
                  return null;
                },
                autoFocus: true,
                hintText: 'Type or select appliance',
              ),
            ),

            // Quantity
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 3.0),
              child: TextFormField(
                controller: _quantityController,
                focusNode: _quantityFocus,
                decoration: InputDecoration(
                  hintText: 'Enter quantity',
                  labelText: 'Quantity',
                  labelStyle: const TextStyle(color: Colors.blue),
                  border: const OutlineInputBorder(),
                  focusedBorder: const OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                  suffixIcon: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove,
                            color: Colors.white, size: 20),
                        onPressed: () {
                          int current =
                              int.tryParse(_quantityController.text) ?? 1;
                          if (current > 1) {
                            _quantityController.text = (current - 1).toString();
                            _formKey.currentState?.validate();
                          }
                        },
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add,
                            color: Colors.white, size: 20),
                        onPressed: () {
                          int current =
                              int.tryParse(_quantityController.text) ?? 1;
                          _quantityController.text = (current + 1).toString();
                          _formKey.currentState?.validate();
                        },
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                    ],
                  ),
                ),
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                ],
                style: const TextStyle(color: Colors.white),
                onChanged: (value) {
                  _formKey.currentState?.validate();
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Enter quantity';
                  }
                  final intValue = int.tryParse(value);
                  if (intValue == null) {
                    return 'Invalid number';
                  }
                  if (intValue < 1) {
                    return 'Minimum 1';
                  }
                  return null;
                },
              ),
            ),

            // Hours and Minutes
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 3.0),
              child: Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<int>(
                      value: _selectedHours,
                      decoration: const InputDecoration(
                        labelText: 'Hours',
                        labelStyle: TextStyle(color: Colors.blue),
                        border: OutlineInputBorder(),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.blue),
                        ),
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      ),
                      dropdownColor: Colors.grey[800],
                      style: const TextStyle(color: Colors.white),
                      items: hoursList.map((hour) {
                        return DropdownMenuItem<int>(
                          value: hour,
                          child: Text(
                            '$hour ${hour == 1 ? 'hr' : 'hrs'}',
                            style: const TextStyle(color: Colors.white),
                          ),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedHours = value ?? 0;
                        });
                        _formKey.currentState?.validate();
                      },
                      validator: (value) {
                        if (_selectedHours == 0 && _selectedMinutes == 0) {
                          return 'Select time';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: DropdownButtonFormField<int>(
                      value: _selectedMinutes,
                      decoration: const InputDecoration(
                        labelText: 'Minutes',
                        labelStyle: TextStyle(color: Colors.blue),
                        border: OutlineInputBorder(),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.blue),
                        ),
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      ),
                      dropdownColor: Colors.grey[800],
                      style: const TextStyle(color: Colors.white),
                      items: minutesList.map((minute) {
                        return DropdownMenuItem<int>(
                          value: minute,
                          child: Text(
                            '$minute ${minute == 1 ? 'min' : 'mins'}',
                            style: const TextStyle(color: Colors.white),
                          ),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedMinutes = value ?? 0;
                        });
                        _formKey.currentState?.validate();
                      },
                      validator: (value) {
                        if (_selectedHours == 0 && _selectedMinutes == 0) {
                          return 'Select time';
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
            ),

            // Power
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 3.0),
              child: TextFormField(
                controller: _powerController,
                focusNode: _powerFocus,
                decoration: InputDecoration(
                  hintText: 'Enter power in watts',
                  labelText: 'Power (Watts)',
                  labelStyle: const TextStyle(color: Colors.blue),
                  border: const OutlineInputBorder(),
                  focusedBorder: const OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                  suffixIcon: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove,
                            color: Colors.white, size: 20),
                        onPressed: () {
                          int current =
                              int.tryParse(_powerController.text) ?? 0;
                          if (current >= 10) {
                            _powerController.text = (current - 10).toString();
                            _formKey.currentState?.validate();
                          }
                        },
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add,
                            color: Colors.white, size: 20),
                        onPressed: () {
                          int current =
                              int.tryParse(_powerController.text) ?? 0;
                          _powerController.text = (current + 10).toString();
                          _formKey.currentState?.validate();
                        },
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                    ],
                  ),
                ),
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                ],
                style: const TextStyle(color: Colors.white),
                onChanged: (value) {
                  _formKey.currentState?.validate();
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Enter power';
                  }
                  final intValue = int.tryParse(value);
                  if (intValue == null) {
                    return 'Invalid number';
                  }
                  if (intValue < 0) {
                    return 'Cannot be negative';
                  }
                  return null;
                },
              ),
            ),

            // Add Button
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 3.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _addAppliance,
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text(
                    'Add Appliance',
                    style: TextStyle(fontSize: 14),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 40),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard() {
    double totalWattHours = _calculateTotalWattHours();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[850],
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.green.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(Icons.energy_savings_leaf,
                  color: Colors.green[400], size: 20),
              const SizedBox(width: 6),
              Text(
                'Total:',
                style: TextStyle(
                  color: Colors.grey[400],
                  fontSize: 13,
                ),
              ),
            ],
          ),
          Row(
            children: [
              Text(
                '${totalWattHours.toStringAsFixed(1)} Wh',
                style: const TextStyle(
                  color: Colors.green,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.grey[800],
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  '${appliances.length}',
                  style: TextStyle(
                    color: Colors.grey[400],
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTable() {
    return DataTable(
      columnSpacing: 8,
      headingRowColor: MaterialStateProperty.resolveWith(
        (states) => Colors.grey[850],
      ),
      dataRowColor: MaterialStateProperty.resolveWith(
        (states) => Colors.grey[900],
      ),
      border: TableBorder.all(
        color: Colors.grey[800]!,
      ),
      columns: const [
        DataColumn(
          label: Text(
            'Appliance',
            style: TextStyle(
              color: Colors.blue,
              fontWeight: FontWeight.bold,
              fontSize: 11,
            ),
          ),
        ),
        DataColumn(
          label: Text(
            'Qty',
            style: TextStyle(
              color: Colors.blue,
              fontWeight: FontWeight.bold,
              fontSize: 11,
            ),
            textAlign: TextAlign.center,
          ),
          numeric: true,
        ),
        DataColumn(
          label: Text(
            'Hrs',
            style: TextStyle(
              color: Colors.blue,
              fontWeight: FontWeight.bold,
              fontSize: 11,
            ),
            textAlign: TextAlign.center,
          ),
          numeric: true,
        ),
        DataColumn(
          label: Text(
            'W',
            style: TextStyle(
              color: Colors.blue,
              fontWeight: FontWeight.bold,
              fontSize: 11,
            ),
            textAlign: TextAlign.center,
          ),
          numeric: true,
        ),
        DataColumn(
          label: Text(
            'Wh',
            style: TextStyle(
              color: Colors.blue,
              fontWeight: FontWeight.bold,
              fontSize: 11,
            ),
            textAlign: TextAlign.center,
          ),
          numeric: true,
        ),
        DataColumn(
          label: Text(
            '',
            style: TextStyle(
              color: Colors.blue,
              fontWeight: FontWeight.bold,
              fontSize: 11,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
      rows: [
        for (var i = 0; i < appliances.length; i++)
          DataRow(
            cells: [
              DataCell(
                Text(
                  appliances[i].name,
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              DataCell(
                Text(
                  appliances[i].quantity.toString(),
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                  textAlign: TextAlign.center,
                ),
              ),
              DataCell(
                Text(
                  appliances[i].hoursOnPerDay.toStringAsFixed(2),
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                  textAlign: TextAlign.center,
                ),
              ),
              DataCell(
                Text(
                  appliances[i].power.toString(),
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                  textAlign: TextAlign.center,
                ),
              ),
              DataCell(
                Text(
                  appliances[i].wattHoursPerDay.toStringAsFixed(1),
                  style: TextStyle(
                    color: appliances[i].wattHoursPerDay > 0
                        ? Colors.green
                        : Colors.grey[600],
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              DataCell(
                IconButton(
                  icon: const Icon(
                    Icons.delete_outline,
                    color: Colors.redAccent,
                    size: 16,
                  ),
                  onPressed: () => _removeAppliance(i),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ),
            ],
          ),
      ],
    );
  }
}
