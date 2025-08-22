import 'package:flutter/material.dart';

class FormSubmitLoading extends StatelessWidget {
  const FormSubmitLoading({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textStyle = Theme.of(context).textTheme;
    return Container(
      color: Colors.black.withOpacity(0.8), // Fondo semi-transparente
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(color: colors.inversePrimary,),
            const SizedBox(height: 10),
            Text(
              'Procesando...',
              style: textStyle.labelMedium!.copyWith(color: Colors.white, fontWeight: FontWeight.bold), 
            ),
          ],
        ),
      ),
    );
  }
}
