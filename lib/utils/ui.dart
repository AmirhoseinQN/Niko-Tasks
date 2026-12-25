import 'package:flutter/material.dart';

extension GradientColors on List<Color> {
  Color colorAt(double percent) {
    assert(isNotEmpty);
    if (length == 1) return first;

    final scaled = (percent / 100).clamp(0.0, 1.0) * (length - 1);
    final i = scaled.floor().clamp(0, length - 2);

    return Color.lerp(this[i], this[i + 1], scaled - i)!;
  }
}