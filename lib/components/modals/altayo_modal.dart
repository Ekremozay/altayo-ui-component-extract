import 'package:flutter/material.dart';

import '../../tokens/altayo_tokens.dart';

class AltayoModal {
  const AltayoModal._();

  static Future<T?> showSheet<T>({
    required BuildContext context,
    required WidgetBuilder builder,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(borderRadius: AltayoRadius.card),
      builder: (context) =>
          Padding(padding: AltayoSpacing.cardPadding, child: builder(context)),
    );
  }
}
