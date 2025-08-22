import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/data.dart';

final getPuntoEmisionByUidProvider = FutureProvider.family<String?, String>((ref, uid) async {
  final firestore = FirebaseFirestore.instance;

  final snapshot = await firestore
      .collection('sucursales')
      .get();

  for (var doc in snapshot.docs) {
    final data = doc.data();
    if (data['puntosEmision'] != null) {
      final puntos = (data['puntosEmision'] as List)
          .map((e) => SucursalPuntoEmisionDataModel.fromJson(e as Map<String, dynamic>))
          .toList();
      final punto = puntos.firstWhere((p) => p.uid == uid, orElse: () => puntos.first);
      if (punto != null) {
        return doc.id; // Retorna el idSucursal si lo encuentra
      }
    }
  }

  return null; // Si no se encuentra el punto de emisión
});

// class PuntoEmisionPage extends ConsumerStatefulWidget {
//   const PuntoEmisionPage({Key? key}) : super(key: key);

//   @override
//   ConsumerState<PuntoEmisionPage> createState() => _PuntoEmisionPageState();
// }

// class _PuntoEmisionPageState extends ConsumerState<PuntoEmisionPage> {
//   final TextEditingController _puntoEmisionController = TextEditingController();
//   bool _isLoading = false;

//   Future<void> _validarPuntoEmision(String uid) async {
//     setState(() {
//       _isLoading = true;
//     });

//     try {
//       final sucursalId = await ref.read(getPuntoEmisionByUidProvider(uid).future);
//       if (sucursalId != null) {
//         final idEmpresa = await ref.read(selectedEmpresaProvider.notifier).state;
        
//         // Guardar en los estados
//         ref.read(selectedSucursalProvider.notifier).state = sucursalId;
//         ref.read(selectedPuntoEmisionProvider.notifier).state = uid;

//         // Guardar en SharedPreferences
//         final prefs = await SharedPreferences.getInstance();
//         await prefs.setString('selectedSucursalId', sucursalId);
//         await prefs.setString('selectedPuntoEmisionId', uid);

//         // Redirigir al HomePage o a tu lógica correspondiente
//         Navigator.of(context).pushReplacement(
//           MaterialPageRoute(builder: (context) => HomePage()),
//         );
//       } else {
//         _mostrarError('Punto de emisión no válido.');
//       }
//     } catch (e) {
//       _mostrarError('Error validando el punto de emisión.');
//     } finally {
//       setState(() {
//         _isLoading = false;
//       });
//     }
//   }

//   void _mostrarError(String mensaje) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text(mensaje), backgroundColor: Colors.red),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Validar Punto de Emisión')),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             TextField(
//               controller: _puntoEmisionController,
//               decoration: const InputDecoration(
//                 labelText: 'Ingrese UID del Punto de Emisión',
//                 border: OutlineInputBorder(),
//               ),
//             ),
//             const SizedBox(height: 20),
//             _isLoading
//                 ? const CircularProgressIndicator()
//                 : ElevatedButton(
//                     onPressed: () {
//                       final uid = _puntoEmisionController.text.trim();
//                       if (uid.isNotEmpty) {
//                         _validarPuntoEmision(uid);
//                       } else {
//                         _mostrarError('El campo UID no puede estar vacío.');
//                       }
//                     },
//                     child: const Text('Ingresar'),
//                   ),
//           ],
//         ),
//       ),
//     );
//   }
// }
