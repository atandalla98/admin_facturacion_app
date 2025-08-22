import 'package:flutter/material.dart';

import '../../../../core/core.dart';

class MenuConfig {
  final String label;
  final IconData icon;
  final RouterNames route;

  MenuConfig({
    required this.label,
    required this.icon,
    required this.route,
  });
}
