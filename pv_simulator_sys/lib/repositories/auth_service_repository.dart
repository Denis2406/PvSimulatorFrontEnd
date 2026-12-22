import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:pv_simulator_sys/models/user_registration.dart';

class AuthService {
  Future<AuthServicesResponse> makeAdmin(UpdatePermissions updatePerm) async {
    final response = await http.post(
      Uri.parse('https://10.0.2.2:7001/api/Auth/user2admin'),
      body: jsonEncode(updatePerm.toJson()),
      headers: {'Content-Type': 'application/json'},
    );

    try {
      if (response.statusCode == 200) {
        return AuthServicesResponse.fromJson(jsonDecode(response.body));
      } else {
        print('Error response: ${response.body}');
        throw Exception('Failed to update user role');
      }
    } catch (e) {
      print('An error occurred: $e');
      // Handle the error as needed, possibly returning a default response or null
      return AuthServicesResponse(
          isSucced: false, message: 'An error occurred');
    }
  }
}

Future<AuthServicesResponse?> seedRoles() async {
  final url = Uri.parse('https://10.12.90.113:7001/api/Auth/seed-roles');
  try {
    final response = await http.post(url);

    if (response.statusCode == 200) {
      return AuthServicesResponse.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to seed roles');
    }
  } catch (e) {
    print('Error: $e');
    return null;
  }
}
