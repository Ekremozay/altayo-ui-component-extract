import 'package:flutter/material.dart';

import '../../tokens/altayo_tokens.dart';

enum AltayoButtonVariant { primary, secondary, outline, text, danger }

enum AltayoButtonSize { small, medium, large }

class AltayoButton extends StatelessWidget {
  const AltayoButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AltayoButtonVariant.primary,
    this.size = AltayoButtonSize.medium,
    this.loading = false,
    this.fullWidth = true,
    this.leading,
    this.trailing,
  });

  final String label;
  final VoidCallback? onPressed;
  final AltayoButtonVariant variant;
  final AltayoButtonSize size;
  final bool loading;
  final bool fullWidth;
  final Widget? leading;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final height = switch (size) {
      AltayoButtonSize.small => 40.0,
      AltayoButtonSize.medium => 48.0,
      AltayoButtonSize.large => 56.0,
    };

    final content = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (loading)
          const SizedBox.square(
            dimension: 18,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
        else if (leading != null)
          leading!,
        if (loading || leading != null) const SizedBox(width: AltayoSpacing.sm),
        Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
        if (trailing != null) ...[
          const SizedBox(width: AltayoSpacing.sm),
          trailing!,
        ],
      ],
    );

    final button = switch (variant) {
      AltayoButtonVariant.primary || AltayoButtonVariant.danger => FilledButton(
        onPressed: loading ? null : onPressed,
        child: content,
      ),
      AltayoButtonVariant.secondary => FilledButton.tonal(
        onPressed: loading ? null : onPressed,
        child: content,
      ),
      AltayoButtonVariant.outline => OutlinedButton(
        onPressed: loading ? null : onPressed,
        child: content,
      ),
      AltayoButtonVariant.text => TextButton(
        onPressed: loading ? null : onPressed,
        child: content,
      ),
    };

    return SizedBox(
      width: fullWidth ? double.infinity : null,
      height: height,
      child: button,
    );
  }
}
