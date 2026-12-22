import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ============ APPLIANCE CONSTANTS ============
class ApplianceConstants {
  static const List<String> applianceOptions = [
    'tv',
    'phone',
    'laptop',
    'fridge',
    'light',
    'stove',
    'washing machine',
    'microwave',
    'dishwasher',
    'coffee maker',
    'water heater',
    'vacuum cleaner',
    'air conditioner',
    'fan',
    'iron',
    'toaster',
    'blender',
    'hair dryer',
    'printer',
    'router',
    'speaker',
    'monitor',
    'charger',
    'modem',
    'game console',
    'projector',
    'refrigerator',
    'freezer',
    'oven',
    'grill',
    'food processor',
    'juicer',
    'kettle',
    'rice cooker',
    'slow cooker',
    'pressure cooker',
    'air fryer',
    'dehumidifier',
    'humidifier',
    'air purifier',
    'space heater',
    'ceiling fan',
    'exhaust fan',
    'garage door opener',
    'security camera',
    'doorbell',
    'smart speaker',
    'tablet',
    'desktop computer',
    'server',
  ];

  static IconData getIcon(String applianceName) {
    switch (applianceName.toLowerCase()) {
      case 'tv':
        return Icons.tv;
      case 'phone':
        return Icons.phone_android;
      case 'laptop':
        return Icons.laptop;
      case 'fridge':
        return Icons.kitchen;
      case 'light':
        return Icons.lightbulb;
      case 'stove':
        return Icons.fireplace;
      case 'washing machine':
        return Icons.local_laundry_service;
      case 'microwave':
        return Icons.microwave;
      case 'dishwasher':
        return Icons.kitchen;
      case 'coffee maker':
        return Icons.coffee;
      case 'water heater':
        return Icons.water;
      case 'vacuum cleaner':
        return Icons.cleaning_services;
      case 'air conditioner':
        return Icons.ac_unit;
      case 'fan':
        return Icons.air;
      case 'iron':
        return Icons.iron;
      case 'toaster':
        return Icons.kitchen;
      case 'blender':
        return Icons.blender;
      case 'hair dryer':
        return Icons.face;
      case 'printer':
        return Icons.print;
      case 'router':
        return Icons.wifi;
      default:
        return Icons.devices;
    }
  }

  static List<String> getSortedAppliances() {
    List<String> sorted = List.from(applianceOptions);
    sorted.sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
    return sorted;
  }
}

// ============ APPLIANCE MODAL ============
class ApplianceModal extends StatefulWidget {
  final String currentName;
  final Function(String) onSelect;

  const ApplianceModal({
    Key? key,
    required this.currentName,
    required this.onSelect,
  }) : super(key: key);

  @override
  _ApplianceModalState createState() => _ApplianceModalState();
}

class _ApplianceModalState extends State<ApplianceModal> {
  String searchQuery = '';
  bool showAll = false;
  List<String> sortedAppliances = [];

  @override
  void initState() {
    super.initState();
    sortedAppliances = ApplianceConstants.getSortedAppliances();
  }

  @override
  Widget build(BuildContext context) {
    // Filter appliances based on search query
    List<String> filteredAppliances = sortedAppliances
        .where((item) => item.toLowerCase().contains(searchQuery.toLowerCase()))
        .toList();

    // Determine which items to show - initially only 3
    List<String> displayItems;
    if (searchQuery.isNotEmpty) {
      displayItems = filteredAppliances;
    } else if (showAll) {
      displayItems = filteredAppliances;
    } else {
      displayItems = filteredAppliances.take(3).toList();
    }

    return Container(
      height: MediaQuery.of(context).size.height * 0.6,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildSearchBar(),
          const SizedBox(height: 10),
          _buildHeader(filteredAppliances),
          const SizedBox(height: 5),
          _buildApplianceList(displayItems),
          if (!showAll && searchQuery.isEmpty && filteredAppliances.length > 3)
            _buildShowAllButton(filteredAppliances),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return TextField(
      autofocus: true,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: 'Search appliances...',
        hintStyle: TextStyle(color: Colors.grey[600]),
        prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[800]!),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[800]!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.blue, width: 2),
        ),
        suffixIcon: searchQuery.isNotEmpty
            ? IconButton(
                icon: const Icon(Icons.clear, color: Colors.grey),
                onPressed: () {
                  setState(() {
                    searchQuery = '';
                    showAll = false;
                  });
                },
              )
            : null,
      ),
      onChanged: (value) {
        setState(() {
          searchQuery = value;
          if (value.isNotEmpty) {
            showAll = true;
          } else {
            showAll = false;
          }
        });
      },
    );
  }

  Widget _buildHeader(List<String> filteredAppliances) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '${filteredAppliances.length} appliances available',
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[500],
          ),
        ),
        if (searchQuery.isEmpty && filteredAppliances.length > 3)
          TextButton(
            onPressed: () {
              setState(() {
                showAll = !showAll;
              });
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  showAll ? 'Show less' : 'Show all',
                  style: const TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Icon(
                  showAll ? Icons.expand_less : Icons.expand_more,
                  color: Colors.blue,
                  size: 20,
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildApplianceList(List<String> displayItems) {
    return Expanded(
      child: displayItems.isEmpty
          ? Center(
              child: Text(
                'No appliances found',
                style: TextStyle(color: Colors.grey[600]),
              ),
            )
          : ListView.separated(
              itemCount: displayItems.length,
              separatorBuilder: (context, index) => Divider(
                color: Colors.grey[800],
                height: 1,
              ),
              itemBuilder: (context, index) {
                String appliance = displayItems[index];
                bool isSelected = widget.currentName == appliance;

                return ListTile(
                  leading: Icon(
                    ApplianceConstants.getIcon(appliance),
                    color: isSelected ? Colors.blue : Colors.grey[600],
                  ),
                  title: Text(
                    appliance,
                    style: TextStyle(
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.normal,
                      color: isSelected ? Colors.blue : Colors.white,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: isSelected
                      ? const Icon(Icons.check_circle, color: Colors.green)
                      : null,
                  onTap: () {
                    widget.onSelect(appliance);
                  },
                );
              },
            ),
    );
  }

  Widget _buildShowAllButton(List<String> filteredAppliances) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: TextButton(
        onPressed: () {
          setState(() {
            showAll = true;
          });
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Show ${filteredAppliances.length - 3} more appliances',
              style: const TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.w500,
              ),
            ),
            const Icon(Icons.keyboard_arrow_down, color: Colors.blue),
          ],
        ),
      ),
    );
  }
}

// ============ APPLIANCE NAME FIELD ============
class ApplianceNameField extends StatefulWidget {
  final String initialValue;
  final Function(String) onChanged;
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  final bool autoFocus;
  final String hintText;

  const ApplianceNameField({
    Key? key,
    required this.initialValue,
    required this.onChanged,
    this.validator,
    this.controller,
    this.autoFocus = false,
    this.hintText = 'Type or select',
  }) : super(key: key);

  @override
  _ApplianceNameFieldState createState() => _ApplianceNameFieldState();
}

class _ApplianceNameFieldState extends State<ApplianceNameField> {
  late TextEditingController _controller;
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _controller =
        widget.controller ?? TextEditingController(text: widget.initialValue);
    _focusNode.addListener(() {
      setState(() => _isFocused = _focusNode.hasFocus);
    });
  }

  @override
  void didUpdateWidget(ApplianceNameField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      _controller =
          widget.controller ?? TextEditingController(text: widget.initialValue);
    }
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool hasText = _controller.text.isNotEmpty;

    return Row(
      children: [
        Expanded(
          child: TextFormField(
            controller: _controller,
            focusNode: _focusNode,
            autofocus: widget.autoFocus,
            style: TextStyle(
              color: _isFocused ? Colors.blue : Colors.white,
              fontSize: 14,
            ),
            decoration: InputDecoration(
              hintText: widget.hintText,
              hintStyle: TextStyle(color: Colors.grey[600], fontSize: 13),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide(color: Colors.grey[800]!),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide(color: Colors.grey[800]!),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: const BorderSide(color: Colors.blue, width: 1.5),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: const BorderSide(color: Colors.red),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: const BorderSide(color: Colors.red, width: 1.5),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 12,
              ),
              suffixIcon: hasText
                  ? IconButton(
                      icon:
                          const Icon(Icons.clear, color: Colors.grey, size: 18),
                      onPressed: () {
                        setState(() {
                          _controller.clear();
                          widget.onChanged('');
                        });
                      },
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    )
                  : null,
            ),
            onChanged: (value) {
              widget.onChanged(value);
              setState(() {});
            },
            validator: widget.validator,
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9\s\-\.]')),
            ],
          ),
        ),
        const SizedBox(width: 4),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey[800]!),
            borderRadius: BorderRadius.circular(6),
          ),
          child: IconButton(
            icon:
                const Icon(Icons.arrow_drop_down, color: Colors.blue, size: 28),
            onPressed: () async {
              final selectedName = await showModalBottomSheet<String>(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.grey[900],
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                builder: (BuildContext context) {
                  return ApplianceModal(
                    currentName: _controller.text,
                    onSelect: (value) {
                      Navigator.pop(context, value);
                    },
                  );
                },
              );
              if (selectedName != null && selectedName.isNotEmpty) {
                setState(() {
                  _controller.text = selectedName;
                  widget.onChanged(selectedName);
                });
              }
            },
            tooltip: 'Select from list',
            padding: const EdgeInsets.symmetric(horizontal: 2),
            constraints: const BoxConstraints(minWidth: 30, minHeight: 30),
          ),
        ),
      ],
    );
  }
}
