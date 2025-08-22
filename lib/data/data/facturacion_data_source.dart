import 'package:firebase_cloud_firestore/firebase_cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/collections.dart';
import '../../presentation/administrador/home/widgets/detalle_pago/detalle_pago_modelo.dart';
import '../data.dart';
import '../models/factura/producto_factura.dart';

class _FacturaDataSource implements FacturaRepository {
  _FacturaDataSource({
    required this.firestore,
  });

  final FirebaseFirestore firestore;

  @override
  Future<FacturaDataModel?> createFactura(
      {required String userId,
      required String idCliente,
      required String idUsuario,
      required String idEmpresa,
      required List<ProductoFacturaDataModel> listaProductosConCantidad,
      required List<DetallePagoModelo> detallesPago,
      required String subtotalConIVA,
      required String subtotalSinIVA,
      required String pvpReal,
      required String impuestoIVA,
      required String impuestoICE,
      required String impuestoIRBPNR,
      required String totalImpuestos,
      required String total,
      required String numeroFactura,
      required String claveAcceso,
      required String guiaRemision,
      required String tipoAmbiente,
      required String tipoEmision,
      required String formaPago,
      required bool isEnabled}) async {
    try {
      final factura = FacturaDataModel(
          uid: '',
          numeroFactura: numeroFactura,
          idUsuario: idUsuario,
          idCliente: idCliente,
          idEmpresa: idEmpresa,
          listaProductosConCantidad: listaProductosConCantidad,
          subtotalConIVA: subtotalConIVA,
          subtotalSinIVA: subtotalSinIVA,
          impuestoICE: impuestoICE,
          impuestoIRBPNR: impuestoIRBPNR,
          impuestoIVA: impuestoIVA,
          pvpReal: pvpReal,
          totalImpuestos: totalImpuestos,
          total: total,
          claveAcceso: claveAcceso,
          formaPago: formaPago,
          guiaRemision: guiaRemision,
          tipoAmbiente: tipoAmbiente,
          tipoEmision: tipoEmision,
          detallesPago: detallesPago,
          isEnabled: isEnabled,
          timestamp: DateTime.now());

      // Convertir la factura a JSON antes de enviarla a Firebase
      final facturaJson = factura.toJson();

      // Asegurarte de que 'listaProductosConCantidad' sea una lista de mapas JSON
      facturaJson['listaProductosConCantidad'] =
          factura.listaProductosConCantidad.map((e) => e.toJson()).toList();

      // Asegurar que 'detallesPago' también sea una lista de mapas JSON
      facturaJson['detallesPago'] =
          factura.detallesPago.map((e) => e.toJson()).toList();

      // Guardar en Firestore y obtener referencia del documento
      final document = await firestore
          .collection(CollectionsName.facturas.name)
          .add(facturaJson);

      // Obtener el documento guardado para retornar el UID asignado
      final savedSnapshot = await document.get();

      if (savedSnapshot.exists) {
        return FacturaDataModel.fromJson({
          ...savedSnapshot.data()!,
          'uid': savedSnapshot.id,
        });
      } else {
        throw Exception('No se pudo obtener la factura guardada.');
      }
    } catch (e) {
      throw Exception('Failed to create factura: $e');
    }
  }

  @override
  Future<void> deleteFactura(String facturaId) {
    return firestore
        .collection(
          CollectionsName.facturas.name,
        )
        .doc(
          facturaId,
        )
        .delete();
  }

  @override
  Future<void> updateFactura(FacturaDataModel factura) {
    return firestore
        .collection(
          CollectionsName.facturas.name,
        )
        .withConverter<FacturaDataModel>(
          fromFirestore: (snapshot, _) => FacturaDataModel.fromJson(
            {
              ...snapshot.data()!,
              'uid': snapshot.id,
            },
          ),
          toFirestore: (post, _) => post.toJson(),
        )
        .doc(
          factura.uid,
        )
        .set(
          factura,
          SetOptions(merge: true),
        );
  }

  @override
  Stream<FacturaDataModel> getFactura(String facturaId) {
    return firestore
        .collection(CollectionsName.facturas.name)
        .doc(facturaId)
        .withConverter<FacturaDataModel>(
          fromFirestore: FacturaDataModel.fromFirestore,
          toFirestore: (factura, _) => factura.toJson(),
        )
        .snapshots()
        .map(
          (snapshot) => snapshot.data()!,
        );
  }

  @override
  Future<List<FacturaDataModel>> getUserFacturas(String uid) async {
    return firestore
        .collection(CollectionsName.facturas.name)
        .where('ownerId', isEqualTo: uid)
        .orderBy('timestamp', descending: true)
        .limit(50)
        .withConverter<FacturaDataModel>(
          fromFirestore: FacturaDataModel.fromFirestore,
          toFirestore: (factura, _) => factura.toJson(),
        )
        .get()
        .then(
          (snapshot) => snapshot.docs
              .map(
                (e) => e.data(),
              )
              .toList(),
        );
  }

  @override
  Stream<List<FacturaDataModel>> getFacturasStream(String idEmpresa) {
    return firestore
        .collection(CollectionsName.facturas.name)
        .orderBy('timestamp', descending: true)
        .limit(100)
        .withConverter<FacturaDataModel>(
          fromFirestore: (snapshot, _) => FacturaDataModel.fromJson(
            {
              ...snapshot.data()!,
              'uid': snapshot.id,
            },
          ),
          toFirestore: (post, _) => post.toJson(),
        )
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(
                (e) => e.data(),
              )
              .toList(),
        );
  }
}

final facturaDataSourceProvider = Provider(
  (ref) => _FacturaDataSource(
    firestore: FirebaseFirestore.instance
      ..settings = const Settings(
        persistenceEnabled: true,
      ),
  ),
);
