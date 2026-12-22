import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:pv_simulator_sys/screens/pdf_preview.dart';

class UserPdfService {
  final storage = FlutterSecureStorage();

  // Function to store the token in secure storage
  Future<void> storeToken(
    String token,
  ) async {
    await storage.write(key: 'token', value: token);
  }

  // Function to get the token from secure storage (unchanged)
  Future<String?> getToken() async {
    return await storage.read(key: 'token');
  }

  Future<List<PdfFile>> fetchUserPdfs() async {
    try {
      String? token = await getToken();
      // final response = await http.get(
      //   Uri.parse('https://10.0.2.2:7001/api/Auth/userPdfs'),
      final response = await http.get(
        Uri.parse("https://10.12.90.113:7001/api/Auth/userPdfs"),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        List jsonResponse = json.decode(response.body);
        return jsonResponse.map((pdf) => PdfFile.fromJson(pdf)).toList();
      } else {
        throw Exception('Failed to load PDFs');
      }
    } catch (e) {
      print("Error Occured: $e");
      return [];
    }
  }
}
