
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/core.dart';
import '../state/factura_state.dart';

class ProceedToPaymentButton extends ConsumerWidget {
  const ProceedToPaymentButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final selectedClientId = ref.watch(selectedClientIdProvider);

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        style: const ButtonStyle(
            padding: WidgetStatePropertyAll(EdgeInsets.all(15))),
        onPressed: () {
  

          // Lee el estado de clientes antes de que se ejecute la lógica asíncrona
        AppRouter.go(context, RouterNames.facturacionDetailPage);
        
        },
        icon: Icon(
          Icons.arrow_forward,
          color: context.theme.colorScheme.onSurface,
        ),
        label: Text(
          'Siguiente: Ir a Pagar',
          style: context.typography.headlineMedium,
        ),
      ),
    );
  }
}
