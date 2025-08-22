

import 'package:admin_facturacion_app/data/models/producto/sri_impuesto.dart';

abstract interface class SRIImpuestoRepository {
  Stream<List<SRIImpuestoDataModel>> getSRIImpuestosStream();

  Future<SRIImpuestoDataModel?> createSRIImpuesto({
    required String uid,
    required String nombre,
    required String codigo,
    required bool isEnabled,
  
  });

  Future<void> updateSRIImpuesto(SRIImpuestoDataModel sriImpuesto);

  Stream<SRIImpuestoDataModel> getSRIImpuestoById(String uid);
}
