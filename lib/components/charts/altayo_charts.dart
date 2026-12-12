import 'package:flutter/material.dart';

import '../../tokens/altayo_tokens.dart';

class AltayoProgressBar extends StatelessWidget {
  const AltayoProgressBar({super.key, required this.value, this.label});

  final double value;
  final String? label;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(label!),
          const SizedBox(height: AltayoSpacing.sm),
        ],
        ClipRRect(
          borderRadius: AltayoRadius.round,
          child: LinearProgressIndicator(value: value.clamp(0, 1)),
        ),
      ],
    );
  }
}

class AltayoTimelineStep {
  const AltayoTimelineStep({
    required this.title,
    this.subtitle,
    this.completed = false,
  });

  final String title;
  final String? subtitle;
  final bool completed;
}

class AltayoTimeline extends StatelessWidget {
  const AltayoTimeline({super.key, required this.steps});

  final List<AltayoTimelineStep> steps;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var index = 0; index < steps.length; index++)
          ListTile(
            leading: Icon(
              steps[index].completed
                  ? Icons.check_circle
                  : Icons.circle_outlined,
            ),
            title: Text(steps[index].title),
            subtitle: steps[index].subtitle == null
                ? null
                : Text(steps[index].subtitle!),
          ),
      ],
    );
  }
}
