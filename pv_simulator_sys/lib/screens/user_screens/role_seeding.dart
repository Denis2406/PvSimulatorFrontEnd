import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pv_simulator_sys/providers/user_reg_provider.dart';

class RoleSeeding extends StatelessWidget {
  static const String routeName = "/seedRoles";

  const RoleSeeding({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Seed Roles After Migrations'),
          backgroundColor: const Color.fromARGB(255, 94, 74, 180),
        ),
        body: const Center(
          child: SeedRolesButton(),
        ),
      ),
    );
  }
}

class SeedRolesButton extends ConsumerWidget {
  const SeedRolesButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final response = ref.watch(seedRolesProvider);

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton(
          onPressed: () async {
            ref.read(seedRolesProvider.notifier).seedRoles();
          },
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.fromLTRB(40, 15, 40, 15),
            //iconColor: Color.fromARGB(40, 39, 8, 95),
            backgroundColor: const Color.fromARGB(255, 25, 11, 146),
          ),
          child: const Text(
            'Seed Roles',
            style: TextStyle(
              color: Colors.white,
            ),
          ),
        ),
        if (response != null)
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(response.message),
          ),
      ],
    );
  }
}
