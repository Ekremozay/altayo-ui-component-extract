import 'package:flutter/material.dart';

import '../../tokens/altayo_tokens.dart';
import '../buttons/altayo_button.dart';

class AltayoEmptyState extends StatelessWidget {
  const AltayoEmptyState({
    super.key,
    required this.title,
    this.message,
    this.icon,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? message;
  final Widget? icon;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: AltayoSpacing.cardPadding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            icon ?? const Icon(Icons.inbox_outlined, size: 40),
            const SizedBox(height: AltayoSpacing.md),
            Text(title, textAlign: TextAlign.center),
            if (message != null) ...[
              const SizedBox(height: AltayoSpacing.sm),
              Text(message!, textAlign: TextAlign.center),
            ],
            if (actionLabel != null) ...[
              const SizedBox(height: AltayoSpacing.lg),
              AltayoButton(
                label: actionLabel!,
                onPressed: onAction,
                fullWidth: false,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class AltayoLoading extends StatelessWidget {
  const AltayoLoading({super.key, this.label});

  final String? label;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(),
          if (label != null) ...[
            const SizedBox(height: AltayoSpacing.md),
            Text(label!),
          ],
        ],
      ),
    );
  }
}
