import 'package:flutter/material.dart';

class ColorsManager {
  ColorsManager._();

  static const Color primary1 = Color(0xff411F5C);
  static const Color bottomNavigatorIcon = Color(0xff6D4388);
  static const Color ultraLightPurple = Color(0xffA9A7E1);
  static const Color bottomNavigator = Color(0xff261F44);
  static const Color primary2 = Color(0xff261F5C);
  static const Color white =Colors.white;
  static const Color shadowColor = Color(0xff3097C5);
  static const Color lightPurple = Color(0xffB1AFE9);
  static const Color lightBlue = Color(0xff2F5D9A);
  static const Color purple = Color(0xff7C7AD1);

  static List<Color> screenBackgroundGradient = [
    ColorsManager.primary1,
    ColorsManager.primary2.withValues(alpha: .8),
  ];
  static LinearGradient bodyLinearGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: ColorsManager.screenBackgroundGradient,
  );
}
