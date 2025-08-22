
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/core.dart';
import '../../providers/forma_pago_state.dart';

class FormaPagoListScreen extends ConsumerWidget {
  const FormaPagoListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formasPagoAsync = ref.watch(formasPagoSRIStreamProvider);

    return CommonPageScaffold(
      title: 'Formas de Pago',
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          AppRouter.go(
            context,
            RouterNames.formaPagoCreateScreen,
          );
        },
        child: const Icon(Icons.add_rounded),
      ),
      child: formasPagoAsync.when(
        data: (formasPago) {
          if (formasPago.isEmpty) {
            return const Center(
              child: Text('No hay formas de pago disponibles.'),
            );
          }

          return ListView.builder(
            itemCount: formasPago.length,
            itemBuilder: (context, index) {
              final formaPago = formasPago[index];
              return ListTile(
                title: Text(formaPago.nombre),
                subtitle: Text('Código: ${formaPago.codigo}'),
                trailing: Icon(
                  formaPago.isEnabled ? Icons.check_circle : Icons.cancel,
                  color: formaPago.isEnabled ? Colors.green : Colors.red,
                ),
                onTap: () {
                  // Opcional: Agregar funcionalidad al tocar un elemento
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Seleccionaste: ${formaPago.nombre}',
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Text('Error: $error'),
        ),
      ),
    );
  }
}
