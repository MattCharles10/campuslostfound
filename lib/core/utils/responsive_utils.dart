import 'package:flutter/material.dart';

class ResponsiveUtils {
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < 600;
  }
  
  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= 600 && width < 1200;
  }
  
  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= 1200;
  }
  
  static double getResponsivePadding(BuildContext context) {
    if (isDesktop(context)) {
      return 60.0;
    } else if (isTablet(context)) {
      return 40.0;
    } else {
      return 24.0;
    }
  }
  
  static double getResponsiveIconSize(BuildContext context) {
    if (isDesktop(context)) {
      return 120.0;
    } else if (isTablet(context)) {
      return 100.0;
    } else {
      return 80.0;
    }
  }
}