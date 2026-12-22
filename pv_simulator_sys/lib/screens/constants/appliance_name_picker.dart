import 'package:flutter/material.dart';
import 'package:marquee/marquee.dart';

class AppliancePicker extends StatefulWidget {
  final List<String> appliances;
  final String selectedAppliance;

  const AppliancePicker({
    super.key,
    required this.appliances,
    required this.selectedAppliance,
  });

  @override
  State<AppliancePicker> createState() => _AppliancePickerState();
}

class _AppliancePickerState extends State<AppliancePicker> {
  String searchQuery = '';
  bool showAll = false;

  List<String> get filteredAppliances {
    if (searchQuery.trim().isEmpty) {
      return widget.appliances;
    }

    return widget.appliances.where((appliance) {
      return appliance.toLowerCase().contains(searchQuery.toLowerCase());
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = filteredAppliances;

    final List<String> displayedAppliances;

    if (searchQuery.isNotEmpty || showAll) {
      displayedAppliances = filtered;
    } else {
      displayedAppliances = filtered.take(3).toList();
    }

    return Container(
      height: MediaQuery.of(context).size.height * 0.7,
      decoration: const BoxDecoration(
        color: Color(0xFF0D1117),
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(22),
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 12),

          // Handle
          Container(
            width: 45,
            height: 5,
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(10),
            ),
          ),

          const SizedBox(height: 15),

          const Text(
            'Select Appliance',
            style: TextStyle(
              color: Colors.blue,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          // SEARCH
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
            ),
            child: TextField(
              autofocus: true,
              style: const TextStyle(
                color: Colors.blue,
              ),
              cursorColor: Colors.blue,
              decoration: InputDecoration(
                hintText: 'Search appliances...',
                hintStyle: TextStyle(
                  color: Colors.blue.withOpacity(0.5),
                ),
                prefixIcon: const Icon(
                  Icons.search,
                  color: Colors.blue,
                ),
                suffixIcon: searchQuery.isNotEmpty
                    ? IconButton(
                        onPressed: () {
                          setState(() {
                            searchQuery = '';
                            showAll = false;
                          });
                        },
                        icon: const Icon(
                          Icons.clear,
                          color: Colors.blue,
                        ),
                      )
                    : null,
                filled: true,
                fillColor: const Color(0xFF121820),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),
          ),

          const SizedBox(height: 5),

          // COUNT + SHOW ALL
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
            ),
            child: Row(
              children: [
                Text(
                  '${filtered.length} appliances available',
                  style: TextStyle(
                    color: Colors.grey.shade400,
                    fontSize: 12,
                  ),
                ),
                const Spacer(),
                if (searchQuery.isEmpty && filtered.length > 3)
                  TextButton.icon(
                    onPressed: () {
                      setState(() {
                        showAll = !showAll;
                      });
                    },
                    icon: Icon(
                      showAll
                          ? Icons.keyboard_arrow_up
                          : Icons.keyboard_arrow_down,
                      color: Colors.blue,
                    ),
                    label: Text(
                      showAll ? 'Show less' : 'Show all',
                      style: const TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
          ),

          const Divider(
            color: Colors.blue,
            height: 1,
          ),

          // LIST
          Expanded(
            child: filtered.isEmpty
                ? const Center(
                    child: Text(
                      'No appliances found',
                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                  )
                : ListView.builder(
                    itemCount: displayedAppliances.length,
                    itemBuilder: (
                      BuildContext context,
                      int index,
                    ) {
                      final appliance = displayedAppliances[index];

                      final isSelected = appliance.toLowerCase() ==
                          widget.selectedAppliance.toLowerCase();

                      return Material(
                        color: Colors.transparent,
                        child: ListTile(
                          leading: const Icon(
                            Icons.electrical_services,
                            color: Colors.blue,
                          ),
                          title: Text(
                            appliance,
                            style: const TextStyle(
                              color: Colors.blue,
                            ),
                          ),
                          trailing: isSelected
                              ? const Icon(
                                  Icons.check_circle,
                                  color: Colors.blue,
                                )
                              : null,
                          onTap: () {
                            Navigator.pop(
                              context,
                              appliance,
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),

          // BOTTOM SHOW ALL
          if (!showAll && searchQuery.isEmpty && filtered.length > 3)
            SafeArea(
              child: TextButton.icon(
                onPressed: () {
                  setState(() {
                    showAll = true;
                  });
                },
                icon: const Icon(
                  Icons.keyboard_arrow_down,
                  color: Colors.blue,
                ),
                label: Text(
                  'Show ${filtered.length - 3} more appliances',
                  style: const TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class ApplianceMarquee extends StatelessWidget {
  final String text;
  final double height;
  final double velocity;
  final Color textColor;
  final double fontSize;

  const ApplianceMarquee({
    super.key,
    required this.text,
    this.height = 30,
    this.velocity = 35,
    this.textColor = Colors.blue,
    this.fontSize = 14,
  });

  @override
  Widget build(BuildContext context) {
    final String displayText = text.trim();

    // Nothing selected
    if (displayText.isEmpty) {
      return SizedBox(
        height: height,
        width: double.infinity,
        child: const Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Select Appliance',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Colors.grey,
              fontSize: 14,
            ),
          ),
        ),
      );
    }

    return Container(
      height: height,
      width: double.infinity,
      alignment: Alignment.centerLeft,
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        color: const Color(0xFF121820),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Marquee(
        text: displayText,

        style: TextStyle(
          color: textColor,
          fontSize: fontSize,
          fontWeight: FontWeight.w500,
        ),

        scrollAxis: Axis.horizontal,

        // Space between the end and beginning of text.
        blankSpace: 50,

        // Scrolling speed.
        velocity: velocity,

        // Wait before starting another cycle.
        pauseAfterRound: const Duration(seconds: 1),

        // Starting position.
        startPadding: 10,

        // Smooth acceleration.
        accelerationDuration: const Duration(milliseconds: 500),

        accelerationCurve: Curves.easeIn,

        // Smooth stopping.
        decelerationDuration: const Duration(milliseconds: 500),

        decelerationCurve: Curves.easeOut,
      ),
    );
  }
}
