import 'package:admin_facturacion_app/data/data/sri_impuesto_data_source.dart';
import 'package:admin_facturacion_app/data/models/producto/sri_impuesto.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../interfaces/sri_impuesto_interface.dart';

class _SRIImpuestoRepository implements SRIImpuestoRepository {
  const _SRIImpuestoRepository(
    this.contentDataSource,
  );
  final SRIImpuestoRepository contentDataSource;

  @override
  Future<SRIImpuestoDataModel?> createSRIImpuesto({
    required String uid,
    required String nombre,
    required String codigo,
    required bool isEnabled,
  }) {
    return contentDataSource.createSRIImpuesto(
      uid: uid,
      nombre: nombre,
      codigo: codigo,
      isEnabled: isEnabled,
    );
  }


  @override
  Stream<SRIImpuestoDataModel> getSRIImpuestoById(String uid) {
    return contentDataSource.getSRIImpuestoById(uid);
  }

  @override
  Stream<List<SRIImpuestoDataModel>> getSRIImpuestosStream() {
    return contentDataSource.getSRIImpuestosStream();
  }

  @override
  Future<void> updateSRIImpuesto(SRIImpuestoDataModel sriImpuesto) {
    return contentDataSource.updateSRIImpuesto(sriImpuesto);
  }
}

final sriImpuestoRepositoryProvider = Provider<SRIImpuestoRepository>(
  (ref) => _SRIImpuestoRepository(
    ref.watch(sriImpuestoDataSourceProvider),
  ),
);
