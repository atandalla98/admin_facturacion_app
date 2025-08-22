import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/core.dart';
import 'state/home_state.dart';
import 'package:cloud_functions/cloud_functions.dart';

class HomeErrorUser extends ConsumerWidget {
  const HomeErrorUser({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return CommonPageScaffold(
      title: 'Error en FacturacionApp',
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Center(
              child: Text(
                'Hubo un problema al intentar cargar el sistema, vuelve a iniciar sesión.',
                style:
                    context.typography.headlineMedium?.copyWith(fontSize: 14),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            ElevatedButton(
                style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(
                        context.theme.colorScheme.onTertiary)),
                onPressed: () {
                  ref.read(signOutStateProvider);
                },
                child: Text('Iniciar sesión',
                    style: context.typography.headlineMedium)),
          ],
        ),
      ),
    );
  }
}
