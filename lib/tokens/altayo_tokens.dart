import 'package:flutter/widgets.dart';

class AltayoColors {
  const AltayoColors._();

  static const primary = Color(0xFF2563EB);
  static const secondary = Color(0xFF7C3AED);
  static const success = Color(0xFF16A34A);
  static const warning = Color(0xFFF59E0B);
  static const error = Color(0xFFDC2626);
  static const info = Color(0xFF0891B2);
  static const background = Color(0xFFF8FAFC);
  static const surface = Color(0xFFFFFFFF);
  static const surfaceMuted = Color(0xFFF1F5F9);
  static const border = Color(0xFFE2E8F0);
  static const text = Color(0xFF0F172A);
  static const textMuted = Color(0xFF64748B);
  static const onColor = Color(0xFFFFFFFF);
}

class AltayoSpacing {
  const AltayoSpacing._();

  static const none = 0.0;
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 16.0;
  static const lg = 24.0;
  static const xl = 32.0;
  static const xxl = 48.0;

  static const screenPadding = EdgeInsets.symmetric(horizontal: md);
  static const cardPadding = EdgeInsets.all(md);
  static const compactPadding = EdgeInsets.all(12);
}

class AltayoRadius {
  const AltayoRadius._();

  static const xs = 6.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 24.0;
  static const pill = 999.0;

  static const card = BorderRadius.all(Radius.circular(md));
  static const control = BorderRadius.all(Radius.circular(md));
  static const round = BorderRadius.all(Radius.circular(pill));
}

class AltayoMotion {
  const AltayoMotion._();

  static const fast = Duration(milliseconds: 150);
  static const normal = Duration(milliseconds: 250);
  static const slow = Duration(milliseconds: 400);
  static const curve = Curves.easeOutCubic;
}
