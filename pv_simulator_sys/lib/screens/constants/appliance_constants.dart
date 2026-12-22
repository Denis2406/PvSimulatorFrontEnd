import 'package:flutter/material.dart';

class ApplianceConstants {
  static const List<String> selectedName = [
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
        return Icons.airline_seat_flat_angled_rounded;
      case 'air conditioner':
        return Icons.ac_unit;
      case 'fan':
        return Icons.air;
      case 'iron':
        return Icons.iron;
      case 'toaster':
        return Icons.blender;
      case 'blender':
        return Icons.blender;
      case 'hair dryer':
        return Icons.face;
      case 'printer':
        return Icons.print;
      case 'router':
        return Icons.wifi;
      case 'refrigerator':
      case 'freezer':
        return Icons.kitchen;
      case 'oven':
      case 'grill':
        return Icons.fireplace;
      case 'food processor':
      case 'juicer':
        return Icons.blender;
      case 'kettle':
      case 'rice cooker':
      case 'slow cooker':
      case 'pressure cooker':
      case 'air fryer':
        return Icons.electric_bolt;
      case 'dehumidifier':
      case 'humidifier':
      case 'air purifier':
        return Icons.air;
      case 'space heater':
      case 'ceiling fan':
      case 'exhaust fan':
        return Icons.speed;
      case 'garage door opener':
        return Icons.garage;
      case 'security camera':
        return Icons.videocam;
      case 'doorbell':
        return Icons.doorbell;
      case 'smart speaker':
      case 'speaker':
        return Icons.speaker;
      case 'tablet':
        return Icons.tablet;
      case 'desktop computer':
      case 'server':
        return Icons.desktop_windows;
      default:
        return Icons.devices;
    }
  }

  static List<String> getSortedAppliances() {
    List<String> sorted = List.from(selectedName);
    sorted.sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
    return sorted;
  }
}
