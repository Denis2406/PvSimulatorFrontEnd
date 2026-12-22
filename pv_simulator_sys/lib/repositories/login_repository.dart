import 'dart:convert';
import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:pv_simulator_sys/models/login.dart';
import 'package:pv_simulator_sys/providers/login_provider.dart';
import 'package:pv_simulator_sys/repositories/system_config.dart';

abstract class ILoginRepository {
  Future<UserLoginResponse> userLogin(LoginUser userLog);
}

class LoginRepository implements ILoginRepository {
  final _host = "https://10.0.2.2:7001/api/Auth/";
  // final port = "5000";
  // final ipAddress = "192.168.43.3";

  final Map<String, String> _headers = {
    HttpHeaders.acceptHeader: "application/json",
    HttpHeaders.contentTypeHeader: "application/json"
  };

  @override
  Future<UserLoginResponse> userLogin(LoginUser userLog) async {
    var url = "${_host}login_user";
    var body = json
        .encode({'email': userLog.email, 'userPassword': userLog.userPassword});

    var result = await http.post(Uri.parse(url),
        body: body, headers: _headers, encoding: Encoding.getByName("utf-8"));

    final jsonObject = json.decode(result.body);
    print("my json object @@@#####${json.encode(jsonObject)}");

    // Check if the response contains an error message
    if (jsonObject.containsKey('errors')) {
      var errors = jsonObject['errors'];
      if (errors.containsKey('email')) {
        var errorMessage = errors['email'][0];
        // Throw specific exception with the error message
        throw Exception(errorMessage);
      }
      if (errors.containsKey('userPassword')) {
        var errorMessage = errors['userPassword'][0];
        // Throw specific exception with the error message
        throw Exception(errorMessage);
      }
    }

    // Check if the response contains a valid token
    if (jsonObject.containsKey('message')) {
      var message = jsonObject['message'];

      if (message != null && message.isNotEmpty) {
        var response = UserLoginResponse.fromJson(jsonObject);
        response.message = message;
        // Assigning the token
        final token = message;

        if (token.isNotEmpty) {
          // Storing token in secure storage
          // await UserPdfService().storeToken(
          //   token,
          //await PdfViewerScreen().storeToken(token)
          //);
          //Future<void> loginUser(String token) async {
          // Assume login is successful and you have a token
          final container = ProviderContainer();
          container.read(tokenProvider2.notifier).saveToken(token);
          return response;
        } else {
          //message = 'Invalid token in response';
          throw Exception('Invalid token format in message');
        }
      } else {
        throw Exception('Invalid token in response');
      }
    } else {
      throw Exception('Token not found in response');
    }
  }
}
// class AuthService {
//   Future<AuthServicesResponse> makeAdmin(UpdatePermissions updatePerm) async {
//     final response = await http.post(
//       Uri.parse('https://10.0.2.2:7001/api/Auth/user2admin'),
//       body: jsonEncode(updatePerm.toJson()),
//       headers: {'Content-Type': 'application/json'},
//     );

//     if (response.statusCode == 200) {
//       return AuthServicesResponse.fromJson(jsonDecode(response.body));
//     } else {
//       throw Exception('Failed to update user role');
//     }
//   }
// }
