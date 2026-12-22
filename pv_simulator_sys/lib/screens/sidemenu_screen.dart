import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pv_simulator_sys/screens/appliance_list_screen.dart';
import 'package:pv_simulator_sys/screens/calculator_Screen.dart';
import 'package:pv_simulator_sys/screens/constants.dart';
import 'package:pv_simulator_sys/screens/dashboard.dart';
import 'package:pv_simulator_sys/screens/easy_pv_calc.dart';
import 'package:pv_simulator_sys/screens/pdf_read_screen.dart';
import 'package:pv_simulator_sys/screens/pv_size_calc.dart';
import 'package:pv_simulator_sys/screens/select_demo.dart';
import 'package:pv_simulator_sys/screens/user_pdf_screen.dart';
import 'package:pv_simulator_sys/screens/user_screens/make_user_admin.dart';
import 'package:pv_simulator_sys/screens/user_screens/role_seeding.dart';
import 'package:pv_simulator_sys/screens/user_screens/user_list_screens.dart';

class SideMenu extends StatelessWidget {
  const SideMenu({
    Key? key,
  }) : super(key: key);

  static String routeName = "/sideMenu";

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: secondaryColor,
        child: ListView(
          children: [
            DrawerHeader(
              child: SvgPicture.asset("assets/icons/solar_panel_svg.svg"),
            ),
            DrawerListTile(
              title: "Dashboard",
              svgSrc: "assets/icons/menu_dashboard.svg",
              press: () {
                Navigator.pushNamed(context, Dashboard.routeName);
              },
            ),
            DrawerListTile(
              title: "App Users List",
              svgSrc: "assets/icons/menu_tran.svg",
              press: () {
                Navigator.pushNamed(context, UserListScreen.routeName);
              },
            ),
            DrawerListTile(
              title: "All Appliances",
              svgSrc: "assets/icons/menu_task.svg",
              press: () {
                Navigator.pushNamed(context, ApplianceListScreen.routeName);
              },
            ),
            DrawerListTile(
              title: "Calculator For You",
              svgSrc: "assets/icons/menu_task.svg",
              press: () {
                Navigator.pushNamed(context, CalculatorScreen.routeName);
              },
            ),
            DrawerListTile(
              title: "PV Calculator",
              svgSrc: "assets/icons/menu_task.svg",
              press: () {
                Navigator.pushNamed(context, SolarPVCalculator.routeName);
              },
            ),
            DrawerListTile(
              title: "PDFs List",
              svgSrc: "assets/icons/menu_doc.svg",
              press: () {
                Navigator.pushNamed(context, PdfListScreen.routeName);
              },
            ),
            DrawerListTile(
              title: "Update User Role",
              svgSrc: "assets/icons/menu_store.svg",
              press: () {
                Navigator.pushNamed(context, UpdateUserRoleForm.routeName);
              },
            ),
            DrawerListTile(
              title: "Seed Roles",
              svgSrc: "assets/icons/menu_notification.svg",
              press: () {
                Navigator.pushNamed(context, RoleSeeding.routeName);
              },
            ),
            DrawerListTile(
              title: "Your Pdfs",
              svgSrc: "assets/icons/menu_profile.svg",
              press: () {
                Navigator.pushNamed(context, UserPdfScreen.routeName);
              },
            ),
            DrawerListTile(
              title: "Select Appliance Demo",
              svgSrc: "assets/icons/menu_profile.svg",
              press: () {
                Navigator.pushNamed(context, ApplianceSelection.routeName);
              },
            ),
            DrawerListTile(
              title: "Easy PV Calculations",
              svgSrc: "assets/icons/menu_profile.svg",
              press: () {
                Navigator.pushNamed(context, EasyPVCalc.routeName);
              },
            ),
            DrawerListTile(
              title: "Profile",
              svgSrc: "assets/icons/menu_profile.svg",
              press: () {},
            ),
            DrawerListTile(
              title: "Settings",
              svgSrc: "assets/icons/menu_setting.svg",
              press: () {},
            ),
          ],
        ),
      ),
    );
  }
}

class DrawerListTile extends StatelessWidget {
  const DrawerListTile({
    Key? key,
    // For selecting those three line once press "Command+D"
    required this.title,
    required this.svgSrc,
    required this.press,
  }) : super(key: key);

  final String title, svgSrc;
  final VoidCallback press;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: press,
      horizontalTitleGap: 0.0,
      leading: SvgPicture.asset(
        svgSrc,
        colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
        height: 16,
      ),
      title: Text(
        title,
        style: const TextStyle(color: Colors.white),
      ),
    );
  }
}
