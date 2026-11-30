import 'package:flutter/material.dart';

/// Section title with a "Show all" action on the right.
class SectionHeader extends StatelessWidget {
  final String title;
  final double titleSize;
  final String actionLabel;
  final double actionSize;
  final VoidCallback? onAction;

  const SectionHeader({
    super.key,
    required this.title,
    this.titleSize = 25,
    this.actionLabel = 'Show all',
    this.actionSize = 14,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              fontSize: titleSize,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
        ),
        TextButton(
          onPressed: onAction ?? () {},
          style: TextButton.styleFrom(
            foregroundColor: Colors.grey,
            padding: const EdgeInsets.symmetric(horizontal: 8),
          ),
          child: Text(
            actionLabel,
            style: TextStyle(fontSize: actionSize, fontWeight: FontWeight.w400),
          ),
        ),
      ],
    );
  }
}
