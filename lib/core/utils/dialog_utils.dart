import 'package:flutter/material.dart';

class DialogUtils {
  static Future<T?> showCustomDialog<T>({
    required BuildContext context,
    required Widget child,
    bool barrierDismissible = true,
  }) {
    return showDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (context) => Dialog(
        child: child,
      ),
    );
  }

  static Future<void> showLoadingDialog({
    required BuildContext context,
    String message = 'Loading...',
  }) {
    return showCustomDialog(
      context: context,
      barrierDismissible: false,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Text(message),
          ],
        ),
      ),
    );
  }
}