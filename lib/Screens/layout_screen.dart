import 'package:flutter/widgets.dart';
import 'package:online_store/Screens/landing_screen.dart';
import 'package:online_store/Screens/web_side/web_login.dart';

class LayoutScreen extends StatelessWidget {
  const LayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, Constraints) {
        if (Constraints.minWidth > 600) {
          return const WebLoginScreen();
        } else {
          return LandingScreen();
        }
      },
    );
  }
}
