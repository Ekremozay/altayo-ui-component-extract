import 'package:flutter/material.dart';

import '../../tokens/altayo_tokens.dart';
import '../badges/altayo_badge.dart';
import '../cards/altayo_card.dart';

class AltayoDashboardSection extends StatelessWidget {
  const AltayoDashboardSection({
    super.key,
    required this.title,
    required this.child,
    this.action,
  });

  final String title;
  final Widget child;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return AltayoCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              if (action != null) action!,
            ],
          ),
          const SizedBox(height: AltayoSpacing.md),
          child,
        ],
      ),
    );
  }
}

class AltayoMetricCard extends StatelessWidget {
  const AltayoMetricCard({
    super.key,
    required this.label,
    required this.value,
    this.icon,
    this.badge,
  });

  final String label;
  final String value;
  final Widget? icon;
  final AltayoBadge? badge;

  @override
  Widget build(BuildContext context) {
    return AltayoCard(
      child: Row(
        children: [
          if (icon != null) ...[icon!, const SizedBox(width: AltayoSpacing.md)],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label),
                Text(value, style: Theme.of(context).textTheme.headlineSmall),
              ],
            ),
          ),
          if (badge != null) badge!,
        ],
      ),
    );
  }
}

class AltayoActionGrid extends StatelessWidget {
  const AltayoActionGrid({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: AltayoSpacing.md,
      mainAxisSpacing: AltayoSpacing.md,
      children: children,
    );
  }
}
