import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class AppDialog extends StatelessWidget {
  final String title;
  const AppDialog({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: Text(title),
      actions: [
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context, false);
            },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.grey,
          ),
          child: Text("tombol_tidak".tr()),
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context, true);
            },
          child: Text("tombol_ya".tr()),
        ),
      ],
    );
  }
}
