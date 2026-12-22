import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:pv_simulator_sys/models/login.dart';
import 'package:pv_simulator_sys/repositories/login_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

final logRepositoryProvider =
    Provider<ILoginRepository>((ref) => LoginRepository());
final tokenProvider = StateProvider<String>((ref) => '');

class LoginFormNotifier extends ChangeNotifier {
  LoginFormNotifier(this.ref) : super();

  final Ref ref;

  Future<UserLoginResponse> onSubmitUser(LoginUser userLog) async {
    final repository = ref.read(logRepositoryProvider);
    UserLoginResponse res;

    try {
      res = await repository.userLogin(userLog);

      ref.read(tokenProvider.notifier).state = res.message;
      // Store the token using shared preferences if it hasn't been stored already
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? storedToken = prefs.getString('token');
      if (storedToken == null) {
        await prefs.setString('token', res.message);
      }
    } catch (e) {
      // Handle the exception and display the error message to the user
      print("This is the error caused login failure: $e");
      throw Exception('Login failed. Due to $e.');
    }

    return res;
  }
}

final loginFormProvider = ChangeNotifierProvider<LoginFormNotifier>((ref) {
  return LoginFormNotifier(ref);
});

class TokenNotifier extends StateNotifier<String?> {
  final FlutterSecureStorage _storage;

  TokenNotifier(this._storage) : super(null);

  Future<void> loadToken() async {
    state = await _storage.read(key: 'token');
  }

  Future<void> saveToken(String token) async {
    state = token;
    await _storage.write(key: 'token', value: token);
  }

  Future<void> clearToken() async {
    state = null;
    await _storage.delete(key: 'token');
  }
}

final tokenProvider2 = StateNotifierProvider<TokenNotifier, String?>((ref) {
  const storage = FlutterSecureStorage();
  return TokenNotifier(storage)..loadToken();
});
