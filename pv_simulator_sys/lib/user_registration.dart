import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pv_simulator_sys/login.dart';
import 'package:pv_simulator_sys/models/user_registration.dart';
import 'package:pv_simulator_sys/providers/user_reg_provider.dart';

class RegisterUserForm extends StatelessWidget {
  const RegisterUserForm(RegisterPage registerPage, {super.key});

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
          child: const SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Text(
                  'Sign up',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 40,
                  ),
                ),
                SizedBox(
                  height: 60,
                ),
                RegisterPage(title: 'Register Ui')
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key, required this.title});
  final String title;

  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  var rememberValue = false;
  final _nameController = TextEditingController();
  final _userNameController = TextEditingController();
  final _userSurNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _addressController = TextEditingController();
  final _phoneNoController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: _nameController,
                onChanged: null,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter First Name!";
                  } else {
                    return null;
                  }
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  hintText: "Your First Name:",
                  labelText: "First Name",
                  prefixIcon: const Icon(Icons.person),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: _userSurNameController,
                onChanged: null,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter Your Surname!";
                  } else {
                    return null;
                  }
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  hintText: "Your Surname:",
                  labelText: "Surname",
                  prefixIcon: const Icon(Icons.person),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: _userNameController,
                onChanged: null,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter Nick Name!";
                  } else {
                    return null;
                  }
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  hintText: "Your Nick Name:",
                  labelText: "UserName",
                  prefixIcon: const Icon(Icons.person),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: _emailController,
                onChanged: null,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter Your Gmail!";
                  } else if (!value.contains('@')) {
                    return 'Your email should contain at least "@"';
                  } else {
                    return null;
                  }
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  hintText: "Enter Correct Gmail Format:",
                  labelText: "Email",
                  prefixIcon: const Icon(Icons.email),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: _addressController,
                onChanged: null,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter Your Home Address!";
                  } else {
                    return null;
                  }
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  hintText: "Your Home Address:",
                  labelText: "Address",
                  prefixIcon: const Icon(Icons.home),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: _phoneNoController,
                onChanged: null,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter Your Mobile Number!";
                  } else if (value.length != 10) {
                    return 'Phone number must have exactly 10 digits';
                  } else {
                    return null;
                  }
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  hintText: "Must Be 10 Digit And Non Numeric Allowed:",
                  labelText: "Phone Number",
                  prefixIcon: const Icon(Icons.phone),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: _passwordController,
                onChanged: null,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your password';
                  } else if (value.length < 8) {
                    return 'Password must be at least 8 characters long';
                  } else if (!value.contains(RegExp(r'[0-9]'))) {
                    return 'Password must contain at least one numeric character';
                  } else if (!value.contains(RegExp(r'[A-Z]'))) {
                    return 'Password must contain at least one uppercase letter';
                  } else {
                    return null;
                  }
                },
                maxLines: 1,
                obscureText: true,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.lock),
                  hintText: 'Enter your password',
                  labelText: "Password",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: _confirmPasswordController,
                onChanged: null,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please Enter Confirmation Paassword';
                  } else if (value != _passwordController.text) {
                    return 'Passwords Do Not Match';
                  } else {
                    return null; // Return null if the password is valid
                  }
                },
                maxLines: 1,
                obscureText: true,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.lock),
                  hintText: 'Enter Identical Password',
                  labelText: "Confirm Password",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    var user = RegisterUser(
                      id: '',
                      name: _nameController.text,
                      userName: _userNameController.text,
                      userSurname: _userSurNameController.text,
                      email: _emailController.text,
                      userPassword: _passwordController.text,
                      confirmPassword: _confirmPasswordController.text,
                      phoneNo: _phoneNoController.text,
                      userAddress: _addressController.text,
                    );
                    var res =
                        await ref.read(userFormProvider).onRegisterUser(user);
                    if (res.isSucced == true) {
                      _userNameController.clear();
                      _addressController.clear();
                      _emailController.clear();
                      _confirmPasswordController.clear();
                      _phoneNoController.clear();
                      _userSurNameController.clear();
                      _passwordController.clear();
                      _formKey.currentState!.reset();
                    }
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content: Text(res.message.toString()),
                          duration: const Duration(seconds: 5),
                          backgroundColor: (res.isSucced == true)
                              ? Colors.red
                              : Colors.blueAccent),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.fromLTRB(40, 15, 40, 15),
                  backgroundColor: const Color.fromARGB(255, 25, 11, 146),
                ),
                child: const Text(
                  'Sign up',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Already registered?'),
                TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginPage(
                          LoginForm(
                            title: "Login Ui",
                            errorMessage: 'Invalid token. Please login again.',
                          ),
                          loginFailed: false,
                        ),
                      ),
                    );
                  },
                  child: const Text('Sign in'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
