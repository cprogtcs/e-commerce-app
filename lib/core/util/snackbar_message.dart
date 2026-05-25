import 'package:flutter/material.dart';

class SnackbarMessage {
  void showSuccessSnackBar({
    required String message,
    required BuildContext context,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: TextStyle(color: const Color.fromARGB(255, 102, 101, 101))),
        backgroundColor: const Color.fromARGB(255, 16, 4, 88),
      ),
    );
  }

  void showErrorSnackBar({
    required String message,
    required BuildContext context,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: TextStyle(color: const Color.fromARGB(255, 56, 53, 53))),
        backgroundColor: const Color.fromARGB(255, 117, 12, 4),
      ),
    );
  }
}
