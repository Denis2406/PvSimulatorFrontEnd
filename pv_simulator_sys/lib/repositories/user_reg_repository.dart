import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:pv_simulator_sys/models/user_registration.dart';

abstract class IUserRepository {
  Future<UserRegisterResponse> registerNewUser(RegisterUser user);
  Future<UserListResponse> fetchUserList();
  Future<UserRegisterResponse> getUserByEmail(String email);
  Future<UserRegisterResponse> updateUserDetails(
      String email, RegisterUser user);
  Future<UserRegisterResponse> deleteUserByEmail(String email);
}

class UserRepository implements IUserRepository {
  //final _host = "https://10.0.2.2:7001/api/Auth/";
  final _host = "https://10.12.90.113:7001/api/Auth/";
  final Map<String, String> _headers = {
    HttpHeaders.acceptHeader: "application/json",
    HttpHeaders.contentTypeHeader: "application/json"
  };
  @override
  Future<UserListResponse> fetchUserList() async {
    try {
      var getAllUsersUrl = "${_host}allUsers";
      var results =
          await http.get(Uri.parse(getAllUsersUrl), headers: _headers);
      final jsonObject = json.decode(results.body);
      var response = UserListResponse.fromJson(jsonObject);
      return response;
    } catch (error) {
      // Handle the error appropriately
      print('Error fetching user list: $error');
      rethrow; // Rethrow the error or return a default response
    }
  }

  @override
  Future<UserRegisterResponse> getUserByEmail(String email) async {
    var url = "${_host}getUser/$email";
    var results = await http.get(Uri.parse(url), headers: _headers);
    print("the result hayi $results");
    try {
      final jsonObject = json.decode(results.body);
      print("the jsonObject hayi $jsonObject");
      var response = UserRegisterResponse.fromJson(jsonObject);
      if (response.data != null) {
        var userEmail =
            response.data!.email; // Access the user email from the response
        print("$userEmail user email"); // Print the user email
      } else {
        print("User data not found");
      }
      return response;
    } catch (e) {
      print('Error Name/Origin: $e');
      // Handle the error (e.g., return an appropriate error response)
      return UserRegisterResponse(
        isSucced: false,
        message: 'Error fetching user data',
        data: null,
      );
    }
  }

  @override
  Future<UserRegisterResponse> registerNewUser(RegisterUser user) async {
    try {
      var url = "${_host}register_user";
      var body = json.encode(user);
      //print('######' + _body);

      var result = await http.post(Uri.parse(url),
          body: body, headers: _headers, encoding: Encoding.getByName("utf-8"));

      final jsonObject = json.decode(result.body);
      print("my register json object @@@#####${json.encode(jsonObject)}");
      var response = UserRegisterResponse.fromJson(jsonObject);
      return response;
    } catch (error) {
      // Handle any errors that occur during the registration process
      print('Error occurred during user registration: $error');
      rethrow;
    }
  }

  @override
  Future<UserRegisterResponse> updateUserDetails(
      String email, RegisterUser user) async {
    user.email = email;
    var url = "${_host}update_user/$email";
    var body = json.encode(user);
    print(body);

    var result = await http.put(Uri.parse(url),
        body: body, headers: _headers, encoding: Encoding.getByName("utf-8"));

    final jsonObject = json.decode(result.body);

    var response = UserRegisterResponse.fromJson(jsonObject);
    return response;
  }

  @override
  Future<UserRegisterResponse> deleteUserByEmail(String email) async {
    try {
      if (email.isEmpty) {
        throw ArgumentError('Id is null or empty');
      }

      var url = '${_host}deleteUser/$email';
      var results = await http.delete(Uri.parse(url), headers: _headers);
      final jsonObject = json.decode(results.body);
      var response = UserRegisterResponse.fromJson(jsonObject);
      return response;
    } catch (error) {
      print('Error occurred: $error');
      rethrow;
    }
  }
}
