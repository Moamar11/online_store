import 'package:flutter/material.dart';
import 'package:online_store/utils/styles.dart';

class   DeleteproductsScreen extends StatelessWidget {
  const DeleteproductsScreen({super.key});
  static const String id = "deleteproduct";

  @override
  Widget build(BuildContext context) {
    return Container(
        child: const Center(
      child: Text(
        "DELETE PRODUCT",
        style: StoreStyle.boldStyle,
      ),
    ));
  }
}
