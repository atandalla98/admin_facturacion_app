
import 'package:flutter/material.dart';

class LoginDivider extends StatelessWidget {
  const LoginDivider({super.key, this.color});

  final Color? color;

  @override
  Widget build(BuildContext context) {
    final textColor = color ?? const Color(0xFFB9C1BE);

    return Row(
      children: [
        const Flexible(
          child: Divider(),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Text(
            'O',
            style: Theme.of(context)
                .textTheme
                .labelMedium
                ?.copyWith(color: textColor),
          ),
        ),
        const Flexible(
          child: Divider(),
        ),
      ],
    );
  }
}
