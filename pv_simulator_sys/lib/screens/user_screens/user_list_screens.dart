import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pv_simulator_sys/models/user_registration.dart';
import 'package:pv_simulator_sys/providers/user_reg_provider.dart';
import 'package:pv_simulator_sys/screens/user_screens/user_update_screen.dart';
import 'package:pv_simulator_sys/screens/user_screens/user_view_screen.dart';

class UserListScreen extends StatelessWidget {
  const UserListScreen({super.key});

  static const String routeName = "/userlist";

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text("List of App Users"),
          backgroundColor: const Color.fromARGB(255, 94, 74, 180),
        ),
        body: const Center(
          child: Column(
            children: [
              Text("View User Details By Taping."),
              UserListView(),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            //Navigator.pushNamed(context, UserFormScreen.routeName);
          },
          label: const Text("Add New Member"),
          icon: const Icon(Icons.account_circle),
        ),
      ),
    );
  }
}

class UserListView extends ConsumerWidget {
  const UserListView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lstUsers = ref.watch(userList);

    return lstUsers.when(
      data: (users) {
        return Expanded(
          child: RefreshIndicator(
            onRefresh: () async {
              ref.refresh(userList);
            },
            child: ListView.builder(
                physics: const AlwaysScrollableScrollPhysics(),
                itemCount: users.data.length,
                itemBuilder: (BuildContext context, int index) {
                  final user = RegisterUser(
                    id: users.data[index].id,
                    userAddress: users.data[index].userAddress,
                    name: users.data[index].name,
                    userPassword: users.data[index].userPassword,
                    email: users.data[index].email,
                    confirmPassword: users.data[index].confirmPassword,
                    userName: users.data[index].userName,
                    phoneNo: users.data[index].phoneNo,
                    userSurname: users.data[index].userSurname,
                  );
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Card(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.of(context).pushNamed(
                            UserViewScreen.routeName,
                            arguments: users.data[
                                index], // Passing the entire RegisterUser object
                          );
                        },
                        child: ListTile(
                          title: Text(
                              "${users.data[index].name} ${users.data[index].userSurname}"),
                          subtitle: Text("@${users.data[index].userName}"),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                  color: Colors.purple,
                                  onPressed: () {
                                    print(user);
                                    Navigator.of(context).pushNamed(
                                        EditUser.routeName,
                                        arguments: user);
                                  },
                                  icon: const Icon(Icons.edit)),
                              IconButton(
                                  color: Colors.red,
                                  onPressed: () {
                                    Navigator.of(context).pushNamed(
                                        EditUser.routeName,
                                        arguments: user);
                                  },
                                  icon: const Icon(Icons.delete)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),
          ),
        );
      },
      error: (err, stack) => Text('Error::, $err'),
      loading: () => const Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
