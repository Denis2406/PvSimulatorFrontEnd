import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pv_simulator_sys/login.dart';
import 'package:pv_simulator_sys/screens/appliance_form_screen.dart';
import 'package:pv_simulator_sys/screens/appliance_list_screen.dart';
import 'package:pv_simulator_sys/screens/appliance_update_screen.dart';
import 'package:pv_simulator_sys/screens/appliance_view_screen.dart';
import 'package:pv_simulator_sys/screens/battery_connection.dart';
import 'package:pv_simulator_sys/screens/calculator_Screen.dart';
import 'package:pv_simulator_sys/screens/constants.dart';
import 'package:pv_simulator_sys/screens/dashboard.dart';
import 'package:pv_simulator_sys/providers/login_provider.dart';
import 'package:pv_simulator_sys/screens/easy_pv_calc.dart';
import 'package:pv_simulator_sys/screens/pdf_read_screen.dart';
import 'package:pv_simulator_sys/screens/pv_size_calc.dart';
import 'package:pv_simulator_sys/screens/select_demo.dart';
import 'package:pv_simulator_sys/screens/sidemenu_screen.dart';
import 'package:pv_simulator_sys/screens/solar_panel_connection.dart';
import 'package:pv_simulator_sys/screens/stp_by_stp_pv_cal_screen.dart';
import 'package:pv_simulator_sys/screens/user_pdf_screen.dart';
import 'package:pv_simulator_sys/screens/user_screens/make_user_admin.dart';
import 'package:pv_simulator_sys/screens/user_screens/role_seeding.dart';
import 'package:pv_simulator_sys/screens/user_screens/user_list_screens.dart';
import 'package:pv_simulator_sys/screens/user_screens/user_update_screen.dart';
import 'package:pv_simulator_sys/screens/user_screens/user_view_screen.dart';

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

void main() {
  HttpOverrides.global = MyHttpOverrides();
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PV Simulator',
      theme: ThemeData(
        colorScheme: defaultColorScheme,
        primarySwatch: Colors.blue,
      ),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: const LoginPage(
          LoginForm(
            title: "Login Ui",
            errorMessage: 'Invalid token. Please login again.',
          ),
          loginFailed: false,
        ),
        bottomNavigationBar: Container(
          padding: const EdgeInsets.all(16.0),
          child: const Text(
            '© 2024 - All Rights Reserved - @alienTouch PV System',
            style: TextStyle(
              color: Color.fromARGB(255, 223, 200, 200),
              fontStyle: FontStyle.italic,
            ),
          ),
        ),
      ),
      routes: {
        //dashboard routes here
        SideMenu.routeName: (context) => const SideMenu(),
        Dashboard.routeName: (context) {
          // Use ProviderScope.containerOf to access the provider
          final container = ProviderScope.containerOf(context);
          final String token = container.read(tokenProvider);
          return Dashboard(token: token);
        },

        UserListScreen.routeName: (context) => const UserListScreen(),
        EditUser.routeName: (context) => const EditUser(),
        UserViewScreen.routeName: (context) => UserViewScreen(
              userObject: ModalRoute.of(context)!.settings.arguments,
            ),
        ApplianceListScreen.routeName: (context) => const ApplianceListScreen(),
        ApplianceFormScreen.routeName: (context) => const ApplianceFormScreen(),
        EditAppliance.routeName: (context) => const EditAppliance(),
        ApplianceViewScreen.routeName: (context) => ApplianceViewScreen(
              applianceObject: ModalRoute.of(context)!.settings.arguments,
            ),
        CalculatorScreen.routeName: (context) => const CalculatorScreen(),
        SolarPVCalculator.routeName: (context) => const SolarPVCalculator(),
        PdfListScreen.routeName: (context) => const PdfListScreen(),
        UpdateUserRoleForm.routeName: (context) => const UpdateUserRoleForm(),
        RoleSeeding.routeName: (context) => const RoleSeeding(),
        UserPdfScreen.routeName: (context) => const UserPdfScreen(),
        StepByStepPVCalc.routeName: (context) => const StepByStepPVCalc(),
        BatteryGrid.routeName: (context) => const BatteryGrid(),
        SolarGridConnection.routeName: (context) => const SolarGridConnection(),
        ApplianceSelection.routeName: (context) => const ApplianceSelection(),
        EasyPVCalc.routeName: (context) => const EasyPVCalc(),
      },
    );
  }
}
