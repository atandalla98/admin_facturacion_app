// Provider para obtener las formas de pago
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
final formasPagoProvider = StreamProvider<List<FormaPago>>((ref) {
  final dbRef = FirebaseDatabase.instance.ref("formasPagos");
  return dbRef.onValue.map((event) {
    final data = event.snapshot.value as Map<dynamic, dynamic>;
    return data.entries.map((entry) {
      final id = entry.key;
      final value = entry.value as Map<dynamic, dynamic>;
      return FormaPago(
        id: int.parse(id),
        descripcion: value["descripcion"],
      );
    }).toList();
  });
});

final serviciosBancariosProvider = StreamProvider<List<ServicioBancario>>((ref) {
  final dbRef = FirebaseDatabase.instance.ref("serviciosBancarios");
  return dbRef.onValue.map((event) {
    final data = event.snapshot.value as List<dynamic>? ?? [];
    return data
        .where((item) => item != null)
        .map((item) => ServicioBancario(
              id: item["idServicioBancario"],
              descripcion: item["descripcion"],
            ))
        .toList();
  });
});

class FormaPago {
  final int id;
  final String descripcion;
  FormaPago({required this.id, required this.descripcion});
}

class ServicioBancario {
  final int id;
  final String descripcion;
  ServicioBancario({required this.id, required this.descripcion});
}



// StateNotifier para la forma de pago seleccionada
final formasPagoApiNotifier =
    StateNotifierProvider<FormasPagoNotifier, FormaPago?>((ref) {
  return FormasPagoNotifier();
});

class FormasPagoNotifier extends StateNotifier<FormaPago?> {
  FormasPagoNotifier() : super(null);

  void selectFormaPago(FormaPago forma) {
    state = forma;
  }
}
