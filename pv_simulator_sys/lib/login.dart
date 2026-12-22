// import 'dart:convert';

// import 'package:flutter/material.dart';

// class LoginScreen extends StatefulWidget {
//   @override
//   _LoginScreenState createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final TextEditingController _usernameController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();

//   get http => null;

//   Future<void> _login() async {
//     final response = await http.post(
//       Uri.parse("https://10.0.2.2:700/api/Auth/login_user"),
//       headers: <String, String>{
//         'Content-Type': 'application/json; charset=UTF-8',
//       },
//       body: jsonEncode(<String, String>{
//         'username': _usernameController.text,
//         'password': _passwordController.text,
//       }),
//     );

//     if (response.statusCode == 200) {
//       // If the server returns an OK response, parse the JSON
//       var token = jsonDecode(response.body)['token'];
//       // Use this token for authenticated requests
//     } else {
//       // If the server did not return a 200 OK response,
//       // throw an exception.
//       throw Exception('Failed to login');
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Login'),
//       ),
//       body: Padding(
//         padding: EdgeInsets.all(16.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: <Widget>[
//             TextField(
//               controller: _usernameController,
//               decoration: InputDecoration(labelText: 'Username'),
//             ),
//             TextField(
//               controller: _passwordController,
//               decoration: InputDecoration(labelText: 'Password'),
//               obscureText: true,
//             ),
//             ElevatedButton(
//               onPressed: _login,
//               child: Text('Login'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pv_simulator_sys/models/login.dart';
import 'package:pv_simulator_sys/providers/login_provider.dart';
import 'package:pv_simulator_sys/screens/dashboard.dart';
import 'package:pv_simulator_sys/user_registration.dart';

class LoginPage extends StatelessWidget {
  const LoginPage(LoginForm loginForm,
      {super.key, this.errorMessage, required this.loginFailed});
  final String? errorMessage;
  final bool loginFailed;

  static const String routeName = "/userform";

  @override
  Widget build(BuildContext context) {
    //final user = ModalRoute.of(context)!.settings.arguments as User;
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Center(
            child: Text(
              'PhotoVoltaic Simulator System',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
          ),
          backgroundColor: const Color.fromARGB(255, 94, 74, 180),
        ),
        backgroundColor: Theme.of(context).colorScheme.surface,
        body: Container(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                const Text(
                  'Sign in',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 40,
                  ),
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(125.0),
                  child: Image.asset(
                    'assets/images/pv_logo.jpg',
                    width: 250.0,
                    height: 250.0,
                  ),
                ),
                const SizedBox(height: 10),
                const LoginForm(
                  title: 'Login Ui',
                  errorMessage: 'Invalid token. Please login again.',
                ),
                // body: SingleChildScrollView(
                //   scrollDirection: Axis.vertical,
                //   reverse: true,
                //   child: Center(
                //     child: Column(
                //       children: [
                //         Text("Test"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class LoginForm extends ConsumerStatefulWidget {
  const LoginForm({Key? key, required this.title, required String errorMessage})
      : super(key: key);
  final String title;
  final String errorMessage = 'Invalid token. Please login again.';

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  var rememberValue = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      // backgroundColor: Theme.of(context).colorScheme.background,
      // body: Container(
      //   padding: const EdgeInsets.all(20),
      //   child: Column(
      //     mainAxisAlignment: MainAxisAlignment.center,
      //     crossAxisAlignment: CrossAxisAlignment.center,
      //     children: <Widget>[
      //       const Text(
      //         'Sign in',
      //         style: TextStyle(
      //           fontWeight: FontWeight.bold,
      //           fontSize: 40,
      //         ),
      //       ),
      //       const SizedBox(
      //         height: 60,
      //       ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  controller: _emailController,
                  onChanged: null,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email';
                    }
                    return null;
                  },
                  maxLines: 1,
                  decoration: InputDecoration(
                    hintText: 'Enter your email',
                    prefixIcon: const Icon(Icons.email),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  controller: _passwordController,
                  onChanged: null,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your password';
                    }
                    // if (value.isEmpty) {
                    //   return 'Please enter a password';
                    // }
                    // if (value.length < 8) {
                    //   return 'Password must be at least 8 characters long';
                    // }
                    // if (!value.contains(RegExp(r'[0-9]'))) {
                    //   return 'Password must contain at least one numeric character';
                    // }
                    // if (!value.contains(RegExp(r'[A-Z]'))) {
                    //   return 'Password must contain at least one uppercase letter';
                    // }
                    return null; // Return null if the password is valid
                  },
                  maxLines: 1,
                  obscureText: true,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.lock),
                    hintText: 'Enter your password',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              CheckboxListTile(
                title: const Text("Remember me"),
                contentPadding: EdgeInsets.zero,
                value: rememberValue,
                activeColor: Theme.of(context).colorScheme.primary,
                onChanged: (newValue) {
                  setState(() {
                    rememberValue = newValue!;
                  });
                },
                controlAffinity: ListTileControlAffinity.leading,
              ),
              const SizedBox(
                height: 20,
              ),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    var userlog = LoginUser(
                      id: 0,
                      email: _emailController.text,
                      userPassword: _passwordController.text,
                    );
                    var res =
                        await ref.read(loginFormProvider).onSubmitUser(userlog);
                    try {
                      if (res.isSucced) {
                        _emailController.clear();
                        _passwordController.clear();
                        _formKey.currentState!.reset();
                        Navigator.pushNamed(
                          context,
                          Dashboard.routeName,
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                              content: Text(res.message.toString()),
                              duration: const Duration(seconds: 4),
                              backgroundColor: (res.isSucced == true)
                                  ? Colors.red
                                  : Colors.blueAccent),
                        );
                        // Handle login failure
                        print("Login failed: ${res.message}");
                      }
                    } catch (e) {
                      print("An error occurred: $e");
                    }
                  } else {
                    // Form is invalid, display the validation error message
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Please enter correct details!'),
                        duration: Duration(seconds: 4),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.fromLTRB(40, 15, 40, 15),
                  //iconColor: Color.fromARGB(40, 39, 8, 95),
                  backgroundColor: const Color.fromARGB(255, 25, 11, 146),
                ),
                child: const Text(
                  'Sign in',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Not registered yet?'),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const RegisterUserForm(
                            RegisterPage(title: 'Register Ui'),
                          ),
                        ),
                      );
                    },
                    child: const Text('Create an account'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
