
import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/core.dart';
import '../../facturacion/home_facturacion.dart';
import '../profile/state/profile_state.dart';
import 'empresa_sucursal/empresa_seleccion_page.dart';
import 'empresa_sucursal/puntos_emision_seleccion_page.dart';
import 'empresa_sucursal/sucursal_seleccion_page.dart';


class HomeModoPosPage extends ConsumerWidget {
  const HomeModoPosPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUserAsync = ref.watch(currentUserStateProvider);

    final currentUser = currentUserAsync.value!;
    final idPuntoEmision = 'ade1e4bd-7501-4ea0-adc4-d2541e637592';

    if (idPuntoEmision == null) {
      return const CommonPageScaffold(
        title: 'Error',
        child: Center(child: Text('No se encontró un punto de emisión asociado al usuario.')),
      );
    }

    // Llamamos a la inicialización
    ref.listen<AsyncValue<Map<String, dynamic>>>(
      sucursalInfoProvider(idPuntoEmision),
      (previous, next) {
        if (next.hasValue) {
          final sucursalInfo = next.value!;
          ref.read(selectedEmpresaProvider.notifier).state = sucursalInfo['idEmpresa'] as String;
          ref.read(selectedSucursalProvider.notifier).state = sucursalInfo['uid'] as String;
          ref.read(selectedPuntoEmisionProvider.notifier).state = idPuntoEmision;
          ref.read(modoAppProvider.notifier).state = sucursalInfo['modoApp'] as String;
        }
      },
    );

    return HomeFacturacion();
  }
}



final sucursalInfoProvider = FutureProvider.autoDispose.family<Map<String, dynamic>, String>((ref, idPuntoEmision) async {
  // Obtén una referencia a Firebase Firestore
  final firestore = FirebaseFirestore.instance;

  // Consulta para obtener todas las sucursales
  final querySnapshot = await firestore.collection('sucursales').get();

  if (querySnapshot.docs.isEmpty) {
    throw Exception('No se encontraron sucursales.');
  }

  // Buscar la sucursal que contenga el punto de emisión con el uid correspondiente
  for (var doc in querySnapshot.docs) {
    final sucursalData = doc.data();
    final puntosEmision = sucursalData['puntosEmision'] as List<dynamic>?;

    if (puntosEmision != null) {
      // Buscar el punto de emisión con el uid
      final puntoEmision = puntosEmision.cast<Map<String, dynamic>>().firstWhere(
        (p) => p['uid'] == idPuntoEmision,
        orElse: () => {}, // Retorno predeterminado vacío
      );

      // Si se encuentra un punto de emisión válido, devolver los datos necesarios
      if (puntoEmision.isNotEmpty) {
        return {
          'idEmpresa': sucursalData['idEmpresa'] ?? '',
          'uid': doc.id,
          'modoApp': puntoEmision['modoApp'] ?? '',
          'numero': puntoEmision['numero'] ?? '',
        };
      }
    }
  }

  throw Exception('No se encontró una sucursal con el punto de emisión $idPuntoEmision');
});
