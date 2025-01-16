import 'package:flutter/material.dart';

import '../../../core/design/design.dart';
import '../../../core/ui/ui.dart';

class SocialLogin extends StatelessWidget {
  const SocialLogin({
    super.key,
    required this.icon,
    this.borderColor,
    this.onGooglePressed,
    this.onApplePressed,
  });
  final String icon;
  final Color? borderColor;
  final VoidCallback? onGooglePressed;
  final VoidCallback? onApplePressed;

  @override
  Widget build(BuildContext context) {
    final color = borderColor ?? ChateoColors.grey;
    return InkWell(
        onTap: onGooglePressed,
        customBorder: const CircleBorder(),
        child: Container(
          clipBehavior: Clip.hardEdge,
          padding: const EdgeInsets.all(ChateoDimens.dimen_4),
          decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: color,
              )),
          child: Image.asset(
            icon,
            height:
                MediaQuery.of(context).size.height * 0.046, // 10% de la altura),
          ),
        ));
  }
}
