import 'package:flutter/material.dart';

class AppToast {
  AppToast._();

  static void show(
      BuildContext context, {
        required String message,
        Duration duration = const Duration(seconds: 1),
      }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          duration: duration,
        ),
      );
  }
}