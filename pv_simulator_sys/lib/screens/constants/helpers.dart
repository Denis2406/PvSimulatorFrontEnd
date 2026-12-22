// import 'package:flutter/material.dart';
// import 'appliance_constants.dart';

// class ApplianceHelpers {
//   // Get icon for appliance
//   static IconData getIcon(String applianceName) {
//     return ApplianceConstants.applianceIcons[applianceName.toLowerCase()] ??
//         Icons.devices;
//   }

//   // Sort appliances alphabetically
//   static List<String> getSortedAppliances() {
//     List<String> sorted = List.from(ApplianceConstants.options);
//     sorted.sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
//     return sorted;
//   }

//   // Filter appliances by search query
//   static List<String> filterAppliances(
//     List<String> appliances,
//     String query,
//   ) {
//     if (query.isEmpty) return appliances;
//     return appliances
//         .where((item) => item.toLowerCase().contains(query.toLowerCase()))
//         .toList();
//   }

//   // Get items to display based on showAll and search
//   static List<String> getDisplayItems(
//     List<String> appliances,
//     bool showAll,
//     String searchQuery,
//   ) {
//     if (searchQuery.isNotEmpty) {
//       return appliances;
//     }
//     if (showAll) {
//       return appliances;
//     }
//     return appliances.take(ApplianceConstants.initialDisplayCount).toList();
//   }

//   // Validate appliance name
//   static String? validateName(String? value) {
//     if (value == null || value.isEmpty) {
//       return 'Select Appliance';
//     }
//     return null;
//   }
// }
