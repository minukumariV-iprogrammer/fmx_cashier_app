import 'dart:math';

import 'package:flutter/material.dart';
class ColorUtils {
  ColorUtils._();

  static final Random _random = Random();
  /// Picks a random color from a predefined list of Material Colors.
  /// You can customize the [colorList] parameter if needed.
  static Color getRandomColorFromList({List<Color>? colorList}) {
    final predefinedColors = colorList ??
        [
          Colors.red,
          Colors.green,
          Colors.blue,
          Colors.yellow,
          Colors.purple,
          Colors.orange,
          Colors.pink,
          Colors.teal,
          Colors.cyan,
          Colors.amber,
          Colors.brown,
          Colors.indigo,
        ];

    if (predefinedColors.isEmpty) {
      return Colors.black;
    }
    return predefinedColors[_random.nextInt(predefinedColors.length)];
  }

  /// Generates a random Material accent color.
  static Color getRandomAccentColor() {
    final accentColors = <MaterialAccentColor>[
      Colors.redAccent,
      Colors.pinkAccent,
      Colors.purpleAccent,
      Colors.deepPurpleAccent,
      Colors.indigoAccent,
      Colors.blueAccent,
      Colors.lightBlueAccent,
      Colors.cyanAccent,
      Colors.tealAccent,
      Colors.greenAccent,
      Colors.lightGreenAccent,
      Colors.limeAccent,
      Colors.yellowAccent,
      Colors.amberAccent,
      Colors.orangeAccent,
      Colors.deepOrangeAccent,
    ];
    return accentColors[_random.nextInt(accentColors.length)];
  }
}

extension ColorExtension on String {
  /// Converts a hex color string to a Color object.
  Color toColor() {
    final hexCode = replaceAll('#', '');
    return Color(int.parse('FF$hexCode', radix: 16));
  }
}