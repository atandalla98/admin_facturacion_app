import 'package:flutter/material.dart';

InputDecoration dropdownDecoration(BuildContext context,
    {String? label, String? errorText}) {
  return InputDecoration(
    labelText: label ?? 'SRI Impuesto',
    labelStyle: TextStyle(
      color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
      fontWeight: FontWeight.w500,
      fontSize: 16,
    ),
    filled: true,
    fillColor: Theme.of(context).colorScheme.surface.withOpacity(0.1),
    errorText: errorText,
    contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
        color: Theme.of(context).colorScheme.outline.withOpacity(0.3),
        width: 1.5,
      ),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
        color: Theme.of(context).colorScheme.primary.withOpacity(0.6),
        width: 1.8,
      ),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(
        color: Colors.redAccent,
        width: 1.5,
      ),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
        color: Colors.redAccent.withOpacity(0.8),
        width: 1.8,
      ),
    ),
  );
}
