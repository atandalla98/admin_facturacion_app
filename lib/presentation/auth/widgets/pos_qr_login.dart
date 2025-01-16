
import 'package:flutter/material.dart';

import '../../../core/design/design.dart';
import '../../../core/routing/routing.dart';
import '../../../core/ui/ui.dart';

class PosQrLogin extends StatelessWidget {
  const PosQrLogin({
    super.key,
    required this.icon,
    this.borderColor,
    this.onGooglePressed,
    this.onApplePressed,
  });
  
  final IconData icon; 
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
        padding: const EdgeInsets.all(9),
        decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: color,
            )),
        child: Icon(icon, size: ScreenSize.height(context) * 0.04,),
      ),
    );
  }
}
