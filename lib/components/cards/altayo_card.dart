import 'package:flutter/material.dart';

import '../../tokens/altayo_tokens.dart';

enum AltayoCardVariant { basic, selectable, elevated, info, action }

class AltayoCard extends StatelessWidget {
  const AltayoCard({
    super.key,
    required this.child,
    this.variant = AltayoCardVariant.basic,
    this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.footer,
    this.selected = false,
    this.onTap,
  });

  final Widget child;
  final AltayoCardVariant variant;
  final String? title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final Widget? footer;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: variant == AltayoCardVariant.elevated ? 2 : 0,
      shape: RoundedRectangleBorder(
        borderRadius: AltayoRadius.card,
        side: BorderSide(
          color: selected
              ? Theme.of(context).colorScheme.primary
              : AltayoColors.border,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: AltayoSpacing.cardPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (title != null ||
                  subtitle != null ||
                  leading != null ||
                  trailing != null)
                Row(
                  children: [
                    if (leading != null) ...[
                      leading!,
                      const SizedBox(width: AltayoSpacing.sm),
                    ],
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (title != null)
                            Text(
                              title!,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          if (subtitle != null)
                            Text(
                              subtitle!,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                        ],
                      ),
                    ),
                    if (trailing != null) trailing!,
                  ],
                ),
              if (title != null ||
                  subtitle != null ||
                  leading != null ||
                  trailing != null)
                const SizedBox(height: AltayoSpacing.md),
              child,
              if (footer != null) ...[
                const SizedBox(height: AltayoSpacing.md),
                footer!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}
