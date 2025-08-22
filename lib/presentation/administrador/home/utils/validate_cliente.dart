import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../../clientes/state/cliente_state.dart';
import '../widgets/home_cliente_selector.dart';
import 'validate_id_ruc.dart';

Future<Map<String, dynamic>> validateClient(
  String identificacion,
  BuildContext context,
  WidgetRef ref,
  String tipoIdentificacion,
) async {
  try {
    ref.read(clienteTemporalProvider.notifier).reset(); // Limpia datos previos
    // Validación local para tipo '05' (cédulas)
    if (tipoIdentificacion == '05' && !verificaIdentificacion(identificacion)) {
      return {
        'success': false,
        'cliente': null,
        'error': 'Cédula inválida. Verifique y vuelva a intentarlo.'
      };
    }

    if (tipoIdentificacion  == '04' && !verificaIdentificacion(identificacion)) {
      return {
        'success': false,
        'cliente': null,
        'error': 'RUC inválido. ¿Desea corregirlo o continuar?'
      };
    }

    // Intenta obtener el cliente existente de la base de datos
    final clienteAsyncValue = await ref
        .read(clienteByIdentificacionProvider(identificacion).future)
        .catchError((error) {
      debugPrint('Error al obtener cliente: $error');
      return null;
    });

    if (clienteAsyncValue != null) {
      // Si el cliente ya existe, lo seleccionamos y cerramos el modal
      ref.read(selectedClientProvider.notifier).state = clienteAsyncValue;
      Navigator.pop(context);
      return {'success': true, 'cliente': clienteAsyncValue};
    }

    // Si el tipo de identificación es distinto de '05', permite crear cliente
    if (tipoIdentificacion != '05') {
      debugPrint(
          'Tipo de identificación distinto de 05. Se permite crear el cliente.');

      return {'success': false, 'cliente': null};
    }

    // Validar la identificación con la API
    final apiResponse = await validateIdentificationWithAPI(identificacion);

    if (apiResponse != null && apiResponse.isNotEmpty) {
      debugPrint('Identificación válida según la API.');
      final fullName = apiResponse['nombre'] ?? '';
      final splitResult = splitName(fullName);

      ref
          .read(clienteTemporalProvider.notifier)
          .setNombre(splitResult['nombre']!);
      ref
          .read(clienteTemporalProvider.notifier)
          .setApellido(splitResult['apellido']!);
      Navigator.pop(context);
      return {'success': false, 'cliente': null};
    } else {
      return {'success': false, 'cliente': null};
    }
  } catch (e) {
    debugPrint('Error en validateClient: $e');
    return {'success': true, 'cliente': null};
  }
}

Future<Map<String, dynamic>?> validateIdentificationWithAPI(
    String identificacion) async {
  final baseUrl =
      'http://codestructure-001-site1.qtempurl.com/WeatherForecast/ConsulaCedulaV2';
  final url = '$baseUrl?cedulaDtoV3=$identificacion';

  try {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data != null && data.isNotEmpty) {
        return data; // Devuelve la respuesta decodificada si no está vacía
      } else {
        debugPrint('La respuesta de la API está vacía.');
        return null;
      }
    } else if (response.statusCode == 404) {
      debugPrint('API retornó 404: Recurso no encontrado.');
      return null; // Cliente no encontrado en la API
    } else {
      debugPrint('Error de servidor: ${response.statusCode}');
      throw Exception('Error de servidor: ${response.statusCode}');
    }
  } catch (e) {
    debugPrint('Error al comunicarse con la API: $e');
    return null; // Retorna nulo en caso de errores de comunicación
  }
}

Map<String, String> splitName(String fullName) {
  // Divide el nombre completo en palabras
  final parts = fullName.trim().split(' ');

  if (parts.length <= 2) {
    // Si solo hay dos partes, considera la primera como apellido y la segunda como nombre
    return {
      'apellido': parts.first,
      'nombre': parts.last,
    };
  }

  // Los apellidos (TANDALLA VELASCO) son las primeras dos palabras
  final apellido = parts.take(2).join(' ');

  // El resto del nombre (ANTHONY ALEXANDER)
  final nombre = parts.skip(2).join(' ');

  return {
    'apellido': apellido,
    'nombre': nombre,
  };
}

// State para manejar el cliente temporal
class ClienteTemporalState {
  final String nombre;
  final String apellido;

  ClienteTemporalState({this.nombre = '', this.apellido = ''});
}

// StateNotifier para manejar el cliente temporal
class ClienteTemporalNotifier extends StateNotifier<ClienteTemporalState> {
  ClienteTemporalNotifier() : super(ClienteTemporalState());

  void setNombre(String nombre) {
    state = ClienteTemporalState(nombre: nombre, apellido: state.apellido);
  }

  void setApellido(String apellido) {
    state = ClienteTemporalState(nombre: state.nombre, apellido: apellido);
  }

  void reset() {
    state = ClienteTemporalState();
  }
}

// Provider para el cliente temporal
final clienteTemporalProvider =
    StateNotifierProvider<ClienteTemporalNotifier, ClienteTemporalState>(
        (ref) => ClienteTemporalNotifier());




// Future<bool> validateClient(String identificacion, BuildContext context,
//     WidgetRef ref, Function setState) async {
//   try {
//     final clienteAsyncValue = await ref.read(clienteByIdentificacionProvider(identificacion).future);

//     if (clienteAsyncValue != null) {ref.read(selectedClientProvider.notifier).state = clienteAsyncValue;
//       Navigator.pop(context); // Cierra el modal si encuentra al cliente
//       return true;
//     } else {
//       return false; // Retorna false si no encuentra al cliente
//     }
//   } catch (error) {
//     setState(() {
//       // Actualiza el mensaje de error en caso de excepción
//       // ScaffoldMessenger.of(context).showSnackBar(
//       //   SnackBar(content: Text('Error: $error')),
//       // );
//     });
//     return false;
//   }
// }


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


