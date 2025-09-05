import 'package:flutter/material.dart';
import 'package:online_store/utils/styles.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});
  static const String id = "dashboard";

  @override
  Widget build(BuildContext context) {
    return Container(
        child: const Center(
      child: Text(
        "DASHBOARD",
        style: StoreStyle.boldStyle,
      ),
    ));
  }
}
