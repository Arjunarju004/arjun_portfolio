import 'package:flutter/material.dart';

class Responsive {
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 700;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 700 &&
          MediaQuery.of(context).size.width < 1100;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1100;

  static double horizontalPadding(BuildContext context) {
    if (isDesktop(context)) return 80;
    if (isTablet(context)) return 40;
    return 20;
  }

  static double heroTitleSize(BuildContext context) {
    if (isDesktop(context)) return 24;
    if (isTablet(context)) return 20;
    return 18;
  }

  static double nameSize(BuildContext context) {
    if (isDesktop(context)) return 80;
    if (isTablet(context)) return 60;
    return 42;
  }

  static double subtitleSize(BuildContext context) {
    if (isDesktop(context)) return 20;
    if (isTablet(context)) return 18;
    return 16;
  }

  static double bodySize(BuildContext context) {
    if (isDesktop(context)) return 18;
    if (isTablet(context)) return 17;
    return 15;
  }
}