import 'package:admin_facturacion_app/core/design/context_helper.dart';
import 'package:flutter/material.dart';

import '../../core/design/design.dart';

BoxDecoration buildDecoration(
    {required bool isSelected,
    required Color startColor,
    required Color endColor}) {
  return BoxDecoration(
    gradient: isSelected
        ? LinearGradient(
            colors: [startColor, endColor],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          )
        : LinearGradient(
            colors: [Colors.grey.shade500, Colors.grey.shade600],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
    borderRadius: BorderRadius.circular(12),
    boxShadow: isSelected
        ? [
            BoxShadow(
              color: startColor.withOpacity(0.4),
              blurRadius: 4,
              offset: const Offset(2, 2),
            ),
          ]
        : [],
  );
}

class SelectableOption extends StatelessWidget {
  final String label;
  final String value;
  final String groupValue;
  final Function(String) onChanged;
  final Color startColor;
  final Color endColor;

  const SelectableOption({
    Key? key,
    required this.label,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    required this.startColor,
    required this.endColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isSelected = value == groupValue;

    return GestureDetector(
      onTap: () => onChanged(value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding:  EdgeInsets.all(ScreenSize.height(context) * 0.02,),
        decoration: buildDecoration(
          isSelected: isSelected,
          startColor: startColor,
          endColor: endColor,
        ),
        child: Center(
          child: Text(
            label,
            style: context.typography.bodySmall?.copyWith(
              color: Colors.white,

              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              fontSize: isSelected ? ScreenSize.height(context) * 0.015 : ScreenSize.height(context) * 0.015,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }
}
