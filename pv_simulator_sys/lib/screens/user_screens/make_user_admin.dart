import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pv_simulator_sys/models/user_registration.dart';
import 'package:pv_simulator_sys/providers/user_reg_provider.dart';

class UpdateUserRoleForm extends ConsumerStatefulWidget {
  static const String routeName = "/makeUserAdmin";

  const UpdateUserRoleForm({super.key});

  @override
  _UpdateUserRoleFormState createState() => _UpdateUserRoleFormState();
}

class _UpdateUserRoleFormState extends ConsumerState<UpdateUserRoleForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Update User Role'),
          backgroundColor: const Color.fromARGB(255, 94, 74, 180),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _emailController,
                  decoration: const InputDecoration(labelText: 'User Email'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter an email';
                    }
                    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                      return 'Please enter a valid email';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      final email = _emailController.text;
                      final permUpdates =
                          UpdatePermissions(userId: "", email: email);
                      ref
                          .read(userRoleProvider.notifier)
                          .makeAdmin(permUpdates);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.fromLTRB(40, 15, 40, 15),
                    //iconColor: Color.fromARGB(40, 39, 8, 95),
                    backgroundColor: const Color.fromARGB(255, 25, 11, 146),
                  ),
                  child: const Text(
                    'makeAdmin',
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Consumer(
                  builder: (context, ref, child) {
                    final userRoleState = ref.watch(userRoleProvider);
                    if (userRoleState is UserRoleLoading) {
                      return const CircularProgressIndicator();
                    } else if (userRoleState is UserRoleSuccess) {
                      return const Text('User role updated successfully');
                    } else if (userRoleState is UserRoleError) {
                      return Text('Error: ${userRoleState.message}');
                    } else {
                      return Container();
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
