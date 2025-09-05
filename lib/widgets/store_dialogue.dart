import 'package:flutter/material.dart';
import 'package:online_store/widgets/store_button.dart';

class StoreDialogue extends StatelessWidget {
  final String? title;
  const StoreDialogue({super.key, this.title});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(title!),
      actions: [
        StoreButton(
          title: 'CLOSE',
          onPress: () {
            Navigator.pop(context);
          },
        )
      ],
    );
  }
}
