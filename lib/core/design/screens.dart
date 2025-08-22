

import 'package:flutter/material.dart'; 

import 'package:flutter/widgets.dart';

class ScreenSize {
  static double width(BuildContext context) => MediaQuery.of(context).size.width;
  static double height(BuildContext context) => MediaQuery.of(context).size.height;
  static double aspectRatio(BuildContext context) => MediaQuery.of(context).size.aspectRatio;

  static bool isMobile(BuildContext context) => width(context) < 600;
  static bool isTablet(BuildContext context) => width(context) >= 600 && width(context) < 1200;
  static bool isDesktop(BuildContext context) => width(context) >= 1200;
}
