import 'package:flutter/material.dart';
import 'package:pv_simulator_sys/screens/constants/appliance_constants.dart';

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
                String selectedName = displayItems[index];
                bool isSelected = widget.currentName == selectedName;

                return ListTile(
                  leading: Icon(
                    ApplianceConstants.getIcon(selectedName),
                    color: isSelected ? Colors.blue : Colors.grey[600],
                  ),
                  title: Text(
                    selectedName,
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
                    widget.onSelect(selectedName);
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
