import 'package:flutter/material.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:pv_simulator_sys/login.dart';
import 'package:pv_simulator_sys/screens/dashbord_screen.dart';
import 'package:pv_simulator_sys/screens/responsive.dart';
import 'package:pv_simulator_sys/screens/sidemenu_screen.dart';

class Dashboard extends StatefulWidget {
  final String token;
  const Dashboard({Key? key, required this.token}) : super(key: key);

  static const String routeName = "/dashboard";

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  String emailaddress = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      try {
        Map<String, dynamic> jwtDecodedToken = JwtDecoder.decode(widget.token);
        print("This is my jwt token yeah");
        print(jwtDecodedToken);

        if (isEmailClaimPresent(jwtDecodedToken)) {
          setState(() {
            emailaddress = jwtDecodedToken[
                'http://schemas.xmlsoap.org/ws/2005/05/identity/claims/emailaddress'];
          });
        } else {
          // print('Emailaddress claim not found in token');
          setState(() {
            emailaddress = 'Emailaddress claim not found in token';
          });
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Email address claim not found in token'),
              duration: Duration(seconds: 4),
              backgroundColor: Colors.red,
            ),
          );
        }
      } catch (e) {
        print('Error decoding token: $e');
        setState(() {
          emailaddress = 'Error decoding token';
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Invalid Login Credentials. Try Again!!',
              style: TextStyle(
                color: Colors.white,
              ),
            ),
            duration: Duration(seconds: 4),
            backgroundColor: Colors.red,
          ),
        );
      }
    });
  }

  bool isEmailClaimPresent(Map<String, dynamic> jwtDecodedToken) {
    return jwtDecodedToken.containsKey(
        'http://schemas.xmlsoap.org/ws/2005/05/identity/claims/emailaddress');
  }

  @override
  Widget build(BuildContext context) {
    if (emailaddress == 'Error decoding token' ||
        emailaddress == 'Emailaddress claim not found in token') {
      // Return the login page with the error message
      return const LoginPage(
        LoginForm(
          title: "Login UI",
          errorMessage: 'Invalid token. Please login again.',
        ),
        loginFailed: false,
      );
    } else {
      return Scaffold(
        body: SafeArea(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (Responsive.isDesktop(context))
                Expanded(
                  child: Row(
                    children: [
                      const SideMenu(),
                      Text('Welcome, $emailaddress!'),
                    ],
                  ),
                ),
              const Expanded(
                flex: 5,
                child: DashboardScreen(),
              )
            ],
          ),
        ),
      );
    }
  }
  // Render the dashboard screen with the user's email address
  // return Scaffold(
  //   appBar: AppBar(
  //     title: Text('Dashboard'),
  //   ),
  //   body: Center(
  //     child: Text('Welcome, $emailaddress!'),
  //   ),
  // );
}

class DrawerListTile extends StatelessWidget {
  const DrawerListTile({
    required this.title,
    required this.svgSrc,
    required this.press,
    super.key,
  });
  final String title;
  final String svgSrc;
  final VoidCallback press;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: press,
      horizontalTitleGap: 0.0,
      // leading: SvgPicture.asset(
      //   svgSrc,
      //   color: Colors.white54,
      //   height: 16,
      // ),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white54,
        ),
      ),
    );
  }
}
