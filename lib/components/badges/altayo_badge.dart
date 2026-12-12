import 'package:flutter/material.dart';

import '../../tokens/altayo_tokens.dart';

enum AltayoBadgeTone { neutral, primary, success, warning, error, info }

class AltayoBadge extends StatelessWidget {
  const AltayoBadge({
    super.key,
    required this.label,
    this.tone = AltayoBadgeTone.neutral,
  });

  final String label;
  final AltayoBadgeTone tone;

  @override
  Widget build(BuildContext context) {
    final color = switch (tone) {
      AltayoBadgeTone.primary => AltayoColors.primary,
      AltayoBadgeTone.success => AltayoColors.success,
      AltayoBadgeTone.warning => AltayoColors.warning,
      AltayoBadgeTone.error => AltayoColors.error,
      AltayoBadgeTone.info => AltayoColors.info,
      AltayoBadgeTone.neutral => AltayoColors.textMuted,
    };

    return DecoratedBox(
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: AltayoRadius.round,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AltayoSpacing.sm,
          vertical: AltayoSpacing.xs,
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(color: color),
        ),
      ),
    );
  }
}
