import 'package:flutter/material.dart';

class WelcomeDialog extends StatelessWidget {
  final String userName;
  final IconData icon;

  const WelcomeDialog({Key? key, required this.userName, required this.icon}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 80, color: Theme.of(context).colorScheme.primary),
            SizedBox(height: 16),
            Text(
              'Bienvenido, $userName!',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                    fontWeight: FontWeight.bold,
                  ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16),
            Text(
              'Nos alegra verte de nuevo!',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w400, fontSize: 12),
              textAlign: TextAlign.center,
              
            ),
            SizedBox(height: 20),
            ElevatedButton(
              
              onPressed: () => Navigator.of(context).pop(), // Cierra el modal
              style: ElevatedButton.styleFrom(
                visualDensity: VisualDensity.standard,
                padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                backgroundColor: Theme.of(context).colorScheme.onPrimary.withOpacity(1),
              ),
              child: Text(
                'Cerrar',
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}