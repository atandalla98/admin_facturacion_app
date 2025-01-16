
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../clientes/state/cliente_state.dart';
import '../widgets/home_cliente_selector.dart';

Future<bool> validateClient(String identificacion, BuildContext context,
    WidgetRef ref, Function setState) async {
  try {
    final clienteAsyncValue = await ref.read(clienteByIdentificacionProvider(identificacion).future);

    if (clienteAsyncValue != null) {ref.read(selectedClientProvider.notifier).state = clienteAsyncValue;
      Navigator.pop(context); // Cierra el modal si encuentra al cliente
      return true;
    } else {
      return false; // Retorna false si no encuentra al cliente
    }
  } catch (error) {
    setState(() {
      // Actualiza el mensaje de error en caso de excepción
      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(content: Text('Error: $error')),
      // );
    });
    return false;
  }
}

// Future<bool> validateClient(String query, BuildContext context, WidgetRef ref, Function setState) async {
//   ref.read(searchClienteQueryProvider.notifier).state = query;
  
//   final filteredClientes = ref.watch(filteredClientesProvider);
  
//   if (filteredClientes.isNotEmpty) {
//     final cliente = filteredClientes.first; // Toma el primer cliente que coincida

//     ref.read(selectedClientProvider.notifier).state = cliente;
//     Navigator.pop(context); // Cierra el modal si encuentra al cliente
//     return true;
//   } else {
//     setState(() {
//       // Muestra un mensaje de error si no encuentra el cliente
//       // ScaffoldMessenger.of(context).showSnackBar(
//       //   const SnackBar(content: Text('Cliente no encontrado')),
//       // );
//     });
//     return false;
//   }
// }


