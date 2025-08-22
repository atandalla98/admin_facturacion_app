
import 'package:admin_facturacion_app/data/interfaces/sri_impuesto_interface.dart';
import 'package:admin_facturacion_app/domain/entity/sri_impuesto.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/producto/sri_impuesto.dart';
import '../../data/repository/sri_impuesto_respository.dart';

abstract interface class SRIImpuestoUseCase{
  Stream<List<SRIImpuesto>> getSRIImpuestosStream();
  Future<void> createSRIImpuesto(SRIImpuestoDataModel sriImpuesto);
  Future<void> editSRIImpuesto(SRIImpuestoDataModel sriImpuesto);
  Stream<SRIImpuesto> getSRIImpuestoById(String uid);
}

class _SRIImpuestoUseCase implements SRIImpuestoUseCase {
  _SRIImpuestoUseCase(
      this._sriImpuestoRepository);

  final SRIImpuestoRepository _sriImpuestoRepository;

  @override
  Future<void> createSRIImpuesto(
      SRIImpuestoDataModel impuesto) async {

    await _sriImpuestoRepository.createSRIImpuesto(
        uid: impuesto.uid,
        nombre: impuesto.nombre,
        codigo: impuesto.codigo,
        isEnabled: impuesto.isEnabled);
  }

  @override
  Future<void> editSRIImpuesto(SRIImpuestoDataModel sriImpuesto) {
    return _sriImpuestoRepository.updateSRIImpuesto(sriImpuesto);
  }

  @override
  Stream<List<SRIImpuesto>> getSRIImpuestosStream() async* {
     try {
      final sriImpuestosStream = _sriImpuestoRepository.getSRIImpuestosStream().map(
        (event) => event
            .map(
              (sriImpuestoDataModel) => SRIImpuesto.fromDataModel(sriImpuestoDataModel),
            )
            .toList(),
      );
      yield* sriImpuestosStream;
    } catch (e) {
      throw Exception('Error al obtener las identificaciones: $e');
    }
  }
  
  @override
  Stream<SRIImpuesto> getSRIImpuestoById(String uid) {
    return _sriImpuestoRepository.getSRIImpuestoById(uid).map(
          (sriImpuesto) => SRIImpuesto.fromDataModel(sriImpuesto),
        );
  }

}

// 3- Create a provider
final sriImpuestosUseCaseProvider = Provider<SRIImpuestoUseCase>(
  (ref) => _SRIImpuestoUseCase(
    ref.watch(sriImpuestoRepositoryProvider),
  ),
);