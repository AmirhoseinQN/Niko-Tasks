import 'package:flutter/material.dart';

class GoalProgressCardTheme{
  Color cardGradientStart;
  Color cardGradientEnd;
  Color secondaryCardGradientStart;
  Color secondaryCardGradientEnd;
  Color mainIconColor;
  Color title;
  Color offChart;
  Map<String, FieldWidgetTheme> fieldsTheme;
  String mainIcon;
  String iconsFolder;

  GoalProgressCardTheme({
    this.cardGradientStart = const Color(0x404CAF50),
    this.cardGradientEnd = const Color(0x1A2196F3),
    this.secondaryCardGradientStart = const Color.fromARGB(255, 8, 179, 8),
    this.secondaryCardGradientEnd = const Color.fromARGB(255, 0, 111, 255),
    this.mainIconColor =  const Color.fromARGB(255, 0, 196, 255),
    this.mainIcon = 'fitness.svg',
    this.iconsFolder = 'assets/icons/',
    this.title = Colors.white,
    this.offChart = const Color.fromARGB(255, 255, 136, 0),
    Map<String, FieldWidgetTheme>? fieldsTheme,
  }) : fieldsTheme = fieldsTheme ?? {};
}

class FieldWidgetTheme{
  List<Color>? gradients;
  Color? iconColor;
  Color? title;
  Color? value;
  Color? target;
  String icon;

  FieldWidgetTheme({this.gradients, this.icon = 'default.svg', this.title, this.target, this.value, this.iconColor});
}