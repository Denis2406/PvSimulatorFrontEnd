import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pv_simulator_sys/models/user_registration.dart';
import 'package:pv_simulator_sys/providers/user_reg_provider.dart';

class EditUser extends StatelessWidget {
  const EditUser({super.key});

  static const String routeName = "/userUpdate";

  @override
  Widget build(BuildContext context) {
    final dynamic user =
        ModalRoute.of(context)!.settings.arguments as RegisterUser;

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Update User Details'),
          backgroundColor: const Color.fromARGB(255, 94, 74, 180),
        ),
        body: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          reverse: true,
          child: Center(
            child: Column(
              children: [
                const Text("Test"),
                UserForm(
                  user: user,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class UserForm extends ConsumerStatefulWidget {
  final RegisterUser user;

  // final id;
  const UserForm({required this.user, super.key});
  @override
  _UserFormState createState() => _UserFormState();
}

class _UserFormState extends ConsumerState<UserForm> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _userSurnameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneNoController = TextEditingController();
  final TextEditingController _userNameController = TextEditingController();
  final TextEditingController _userAddressController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  late final DateTime? doB;

  @override
  void initState() {
    _phoneNoController.text = widget.user.phoneNo;
    _nameController.text = widget.user.name;
    _confirmPasswordController.text = widget.user.confirmPassword;
    _emailController.text = widget.user.email;
    _userAddressController.text = widget.user.userAddress;
    _passwordController.text = widget.user.userPassword;
    _userSurnameController.text = widget.user.userSurname;
    _userNameController.text = widget.user.userName;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    String? userEmail = widget.user.email;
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
                maxLines: null,
                controller: _userSurnameController,
                onChanged: null,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter Your Surname!";
                  } else {
                    return null;
                  }
                },
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Last Name",
                  labelText: "Surname",
                ),
              ),
            ),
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
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Your First Name Required",
                  labelText: "Name",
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
                    return "Enter Your Email!";
                  } else {
                    return null;
                  }
                },
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "denis@example.com",
                  labelText: "Email Address",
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
                maxLength: 14,
                controller: _phoneNoController,
                onChanged: (value) {},
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter Phone Number!";
                  } else {
                    return null;
                  }
                },
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Your Mobile Number Required",
                  labelText: "Mobile Number",
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: _userAddressController,
                onChanged: null,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter Home Address!";
                  } else {
                    return null;
                  }
                },
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Your Address Required",
                  labelText: "Address",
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
                    return "Enter UserName!";
                  } else {
                    return null;
                  }
                },
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Your UserName Required",
                  labelText: "UserName",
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
                      id: widget.user.id,
                      phoneNo: _phoneNoController.text,
                      name: _nameController.text,
                      userAddress: _userAddressController.text,
                      email: _emailController.text,
                      userName: _userNameController.text,
                      userPassword: _passwordController.text,
                      confirmPassword: _confirmPasswordController.text,
                      userSurname: _userSurnameController.text,
                    );
                    var res = await ref
                        .read(updateUserProvider)
                        .onUpdateUser(userEmail, user);
                    if (res.isSucced == true) {
                      _nameController.clear();
                      _userAddressController.clear();
                      _emailController.clear();
                      _userSurnameController.clear();
                      _phoneNoController.clear();
                      _userNameController.clear();
                      _passwordController.clear();
                      _confirmPasswordController.clear();
                      _formKey.currentState!.reset();
                    }
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content: Text(res.message.toString()),
                          duration: const Duration(seconds: 4),
                          backgroundColor: (res.isSucced == true)
                              ? Colors.red
                              : Colors.blueAccent),
                    );
                  }
                },
                child: const Text("Update"),
              ),
            ),
            ElevatedButton(
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.all<Color>(Colors.red),
              ),
              onPressed: () async {
                print("user id is as follows");
                print(userEmail);
                var res =
                    await ref.watch(deleteUserProvider).onDeleteUser(userEmail);
                if (res.isSucced == true) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                        content: Text(res.message.toString()),
                        duration: const Duration(seconds: 4),
                        backgroundColor: (res.isSucced == true)
                            ? Colors.purple
                            : Colors.red),
                  );
                }
                // User deleted successfully
              },
              child: const Text('Delete'),
            ),
          ],
        ),
      ),
    );
  }
}
