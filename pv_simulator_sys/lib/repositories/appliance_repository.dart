import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:pv_simulator_sys/models/appliance.dart';

abstract class IApplianceRepository {
  Future<ApplianceResponse> fetchApplianceList();
  Future<ApplianceCreateResponse> createNewAppliance(Appliance appliance);
  Future<ApplianceCreateResponse> updateApplianceDetails(
      int applianceId, Appliance appliance);
  Future<ApplianceCreateResponse> getApplianceById(int applianceId);
  Future<ApplianceCreateResponse> deleteApplianceById(int applianceId);
}

class ApplianceRepository implements IApplianceRepository {
  final _host = "https://10.12.90.113:7001/api/Appliance/";
  final Map<String, String> _headers = {
    HttpHeaders.acceptHeader: "application/json",
    HttpHeaders.contentTypeHeader: "application/json"
  };

  @override
  Future<ApplianceResponse> fetchApplianceList() async {
    var getAllApplianceUrl = "${_host}allAppliances";
    var results =
        await http.get(Uri.parse(getAllApplianceUrl), headers: _headers);
    final jsonObject = json.decode(results.body);
    var response = ApplianceResponse.fromJson(jsonObject);
    return response;
  }

  @override
  Future<ApplianceCreateResponse> createNewAppliance(
      Appliance appliance) async {
    var url = "${_host}register_appliance";
    var body = json.encode(appliance);

    var result = await http.post(Uri.parse(url),
        body: body, headers: _headers, encoding: Encoding.getByName("utf-8"));

    final jsonObject = json.decode(result.body);

    var response = ApplianceCreateResponse.fromJson(jsonObject);
    return response;
  }

  @override
  Future<ApplianceCreateResponse> updateApplianceDetails(
      int applianceId, Appliance appliance) async {
    var url = "${_host}update_appliance/$applianceId";
    var body = json.encode(appliance);

    var result = await http.put(Uri.parse(url),
        body: body, headers: _headers, encoding: Encoding.getByName("utf-8"));

    final jsonObject = json.decode(result.body);

    var response = ApplianceCreateResponse.fromJson(jsonObject);
    return response;
  }

  @override
  Future<ApplianceCreateResponse> getApplianceById(int applianceId) async {
    var url = "${_host}getAppliance/$applianceId";
    var results = await http.get(Uri.parse(url), headers: _headers);
    final jsonObject = json.decode(results.body);
    var response = ApplianceCreateResponse.fromJson(jsonObject);
    return response;
  }

  @override
  Future<ApplianceCreateResponse> deleteApplianceById(int applianceId) async {
    var url = "${_host}deleteAppliance/$applianceId";
    var results = await http.delete(Uri.parse(url), headers: _headers);
    final jsonObject = json.decode(results.body);
    var response = ApplianceCreateResponse.fromJson(jsonObject);
    return response;
  }
}
