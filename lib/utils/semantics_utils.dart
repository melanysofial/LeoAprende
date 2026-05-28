import 'package:flutter/material.dart';

class SemanticsUtils {
  static Widget labeled({required String label, required Widget child}) {
    return Semantics(
      label: label,
      button: true,
      child: child,
    );
  }
}
