import 'package:flutter/material.dart';

import '../constants/app_constants.dart';

class UiScaler {
  static double scale(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return (width / AppConstants.baseWidth).clamp(0.9, 1.4);
  }

  static double scaled(BuildContext context, double value) {
    return value * scale(context);
  }
}
