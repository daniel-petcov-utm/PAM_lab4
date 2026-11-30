import 'package:flutter/material.dart';

/// Full-screen error message with an optional action button
/// ("Try again" by default).
class ErrorView extends StatelessWidget {
  final String message;
  final IconData icon;
  final VoidCallback? onAction;
  final String actionLabel;
  final IconData actionIcon;

  const ErrorView({
    super.key,
    required this.message,
    this.icon = Icons.cloud_off_rounded,
    this.onAction,
    this.actionLabel = 'Try again',
    this.actionIcon = Icons.refresh_rounded,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 56, color: const Color(0xFF9B9B9B)),
            const SizedBox(height: 20),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 15,
                height: 1.4,
                color: Color(0xFF373B49),
              ),
            ),
            if (onAction != null) ...[
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: onAction,
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF333333),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 28,
                    vertical: 14,
                  ),
                ),
                icon: Icon(actionIcon),
                label: Text(actionLabel),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
