import 'package:flutter/material.dart';

class GlobalSnackBar {
  /// Shows a dynamic SnackBar that shrinks to fit its content tightly
  static void show(
    BuildContext context, {
    required String message,
    String actionLabel = 'إغلاق',
    Color? backgroundColor,
    VoidCallback? onActionPressed,
  }) {
    // Hide any currently active SnackBar first to prevent stacking
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        behavior: SnackBarBehavior.floating,
        padding: EdgeInsets.zero,
        content: Center(
          child: Material(
            elevation: 6,
            borderRadius: BorderRadius.circular(8),
            color:
                backgroundColor ??
                Theme.of(context).snackBarTheme.backgroundColor ??
                Colors.grey[900],
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisSize:
                    MainAxisSize.min, // Shrinks horizontally to fit content
                children: [
                  Flexible(
                    child: Text(
                      message,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Optional convenience helper specifically for error messages
  static void showError(BuildContext context, {required String message}) {
    show(
      context,
      message: message,
      backgroundColor: Theme.of(context).colorScheme.error,
    );
  }

  static void showSuccess(BuildContext context, {required String message}) {
    show(
      context,
      message: message,
      backgroundColor: Theme.of(context).colorScheme.primary,
    );
  }
}
