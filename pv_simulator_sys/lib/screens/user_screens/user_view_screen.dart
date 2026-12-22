import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pv_simulator_sys/models/user_registration.dart';
import 'package:pv_simulator_sys/providers/user_reg_provider.dart';
import 'package:pv_simulator_sys/screens/user_screens/user_list_screens.dart';

class UserViewScreen extends ConsumerWidget {
  final Object? userObject;
  const UserViewScreen({super.key, required this.userObject});

  static const String routeName = "/user-view";

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    String? userEmail;
    try {
      if (userObject != null && userObject is RegisterUser) {
        RegisterUser user = userObject as RegisterUser;
        userEmail = user.email;
      }
      print("${userEmail}3633 user email");

      if (userEmail == null) {
        throw Exception("User email is not available.");
      }

      final singleUser = ref.watch(
        singleUserProvider(userEmail),
      );
      return SafeArea(
        child: Scaffold(
          appBar: AppBar(
            title: const Text("App User Details"),
            backgroundColor: const Color.fromARGB(255, 94, 74, 180),
          ),
          body: SingleChildScrollView(
            child: singleUser.when(
              data: (user) {
                return Container(
                  margin: const EdgeInsets.only(left: 2, right: 100),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "User Surname:         ${user.data?.userSurname ?? 'N/A'}",
                      ),
                      const Padding(
                        padding: EdgeInsets.only(
                          bottom: 50,
                        ),
                      ),
                      Text(
                        "First Name:          ${user.data?.name ?? 'N/A'}",
                      ),
                      const Padding(
                        padding: EdgeInsets.only(bottom: 50),
                      ),
                      Text(
                        "Email Address:          ${user.data?.email ?? 'N/A'}",
                      ),
                      const Padding(
                        padding: EdgeInsets.only(bottom: 50),
                      ),
                      Text(
                        "Phone Number:            ${user.data?.phoneNo ?? 'N/A'}",
                      ),
                      const Padding(
                        padding: EdgeInsets.only(bottom: 50),
                      ),
                      Text(
                        "User Name:       ${user.data?.userName ?? 'N/A'}",
                      ),
                      const Padding(
                        padding: EdgeInsets.only(bottom: 50),
                      ),
                      Text(
                        "Home Address:          ${user.data?.userAddress ?? 'N/A'}",
                      ),
                      const Padding(
                        padding: EdgeInsets.only(bottom: 30),
                      ),
                    ],
                  ),
                );
              },
              error: (err, stack) => Text('Error::, $err'),
              loading: () => const Center(
                child: CircularProgressIndicator(),

                /*Text(
            "Member Details:  " + userId.toString(),
          ),*/
              ),
            ),
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () {
              Navigator.pushNamed(context, UserListScreen.routeName);
            },
            label: const Text("List Return"),
            icon: const Icon(Icons.arrow_back),
          ),
        ),
      );
    } catch (e) {
      print("Error Here: #### $e");
      return Center(
        child: Text(e.toString()),
      );
    }
  }
}
