class ApplianceResponse {
  late final bool isSucced;
  late final String message;
  late final List<Appliance> data;

  ApplianceResponse(
      {required this.isSucced, required this.message, required this.data});

  ApplianceResponse.fromJson(Map<String, dynamic> json) {
    isSucced = json['isSucced'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Appliance>[];
      json['data'].forEach((v) {
        data.add(Appliance.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['isSucced'] = isSucced;
    data['message'] = message;
    data['data'] = this.data.map((v) => v.toJson()).toList();
    return data;
  }
}

class Appliance {
  late int applianceId = 0;
  late String applianceName;
  late int quantity;
  late double power;
  late double hoursOnPerDay;
  late double wattHoursPerDay = 0;

  Appliance(
      {required this.applianceId,
      required this.applianceName,
      required this.quantity,
      required this.power,
      required this.hoursOnPerDay,
      required this.wattHoursPerDay});

  Appliance.fromJson(Map<String, dynamic> json) {
    applianceId = json['applianceId'];
    applianceName = json['applianceName'];
    quantity = json['quantity'];
    power = json['power'];
    hoursOnPerDay = json['hoursOnPerDay'];
    wattHoursPerDay = json['wattHoursPerDay'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['applianceId'] = applianceId;
    data['applianceName'] = applianceName;
    data['quantity'] = quantity;
    data['hoursOnPerDay'] = hoursOnPerDay;
    data['power'] = power;
    data['wattHoursPerDay'] = wattHoursPerDay;
    return data;
  }
}

class ApplianceCreateResponse {
  late final bool isSucced;
  late final String message;
  late final Appliance? data;

  ApplianceCreateResponse(
      {required this.isSucced, required this.message, required this.data});

  ApplianceCreateResponse.fromJson(Map<String, dynamic> json) {
    if (json['isSucced'] == 200) {
      isSucced = true;
    } else {
      isSucced = false;
    }
    //crseMessage = json['crseMessage'];
    //print(crseMessage);
    if (json['message'] != null) {
      message = json['message'];
    } else {
      message = 'what is going on....Course?';
    }

    data = (json['data'] != null) ? Appliance.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> jsonData = <String, dynamic>{};
    jsonData['isSucced'] = isSucced;
    jsonData['message'] = message;
    jsonData['data'] = this.data?.toJson();
    return jsonData;
  }
}
