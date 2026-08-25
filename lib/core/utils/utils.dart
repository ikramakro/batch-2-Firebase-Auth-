import 'package:flutter/material.dart';

showSnackBar({
  required BuildContext context,
  required String message,
  required Color color,
}) {
  return ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text(message), backgroundColor: color));
}
