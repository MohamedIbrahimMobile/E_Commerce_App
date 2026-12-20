import 'package:flutter/material.dart';

class DialogUtils {
  static void showLoading({
    required BuildContext context,
    required String message,
  }) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: colors.surface,
          content: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: colors.primary,
                ),
              ),
              const SizedBox(width: 16),
              Flexible(
                child: Text(
                  message,
                  style: textTheme.bodyLarge?.copyWith(color: colors.onSurface),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  static void hideLoading(BuildContext context) {
    Navigator.pop(context);
  }

  static void showMessage({
    required BuildContext context,
    required String message,
    String? title,
    String? posActionName,
    VoidCallback? posAction,
    String? negActionName,
    VoidCallback? negAction,
    bool isDestructive = false,
  }) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: colors.surface,
          title: title != null
              ? Text(
                  title,
                  style: textTheme.titleMedium?.copyWith(
                    color: colors.onSurface,
                  ),
                )
              : null,
          content: Text(
            message,
            style: textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          actions: [
            if (negActionName != null)
              TextButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                  negAction?.call();
                },
                child: Text(negActionName),
              ),
            if (posActionName != null)
              TextButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                  posAction?.call();
                },
                style: TextButton.styleFrom(
                  foregroundColor: isDestructive
                      ? colors.error
                      : colors.primary,
                ),
                child: Text(posActionName),
              ),
          ],
        );
      },
    );
  }
}
