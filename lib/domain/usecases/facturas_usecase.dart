import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/data.dart';
import '../domain.dart';
import '../entity/entity.dart';
import '../logics/helpers.dart';

abstract interface class FacturasUseCase {
  Stream<List<Factura>> getFacturasStream(String idEmpresa);
  Future<FacturaDataModel?> createFactura(FacturaDataModel factura);

  Future<void> editFactura(FacturaDataModel factura);
  Stream<Factura> getFacturaDetail(String facturaId);
  Future<void> deleteFactura(String facturaId);

  Stream<Cliente> getClienteConsumidorFinal(String identificacion);

}

class _FacturasUseCase implements FacturasUseCase {
  _FacturasUseCase(this._authRepository, this._facturaRepository,
      this._clienteRepository,);

  final AuthRepository _authRepository;
  final FacturaRepository _facturaRepository;
  final ClienteRepository _clienteRepository;


  @override
  Future<FacturaDataModel?> createFactura(FacturaDataModel factura) async {
    final user = _authRepository.currentUser;

    // Usar todos los campos del modelo ClienteDataModel para crear el cliente
    return await _facturaRepository.createFactura(
      userId: user.uid,
      numeroFactura: factura.numeroFactura,
      idEmpresa: factura.idEmpresa,
      idCliente: factura.idCliente,
      idUsuario: factura.idUsuario,
      listaProductosConCantidad: factura.listaProductosConCantidad,
      subtotalConIVA: factura.subtotalConIVA,
      subtotalSinIVA: factura.subtotalSinIVA,
      impuestoIVA: factura.impuestoIVA,
      impuestoICE: factura.impuestoICE,
      impuestoIRBPNR: factura.impuestoIRBPNR,
      pvpReal: factura.pvpReal,
      totalImpuestos: factura.totalImpuestos,
      total: factura.total,
      claveAcceso: factura.claveAcceso,
      formaPago: factura.formaPago,
      guiaRemision: factura.guiaRemision,
      tipoAmbiente: factura.tipoAmbiente,
      tipoEmision: factura.tipoEmision,
      detallesPago: factura.detallesPago,
      isEnabled: factura.isEnabled,
    );
  }

  @override
  Stream<List<Factura>> getFacturasStream(String idEmpresa) async* {
    try {
      final facturasStream =
          _facturaRepository.getFacturasStream(idEmpresa).map(
                (event) => event
                    .map(
                      (facturaDataModel) =>
                          Factura.fromDataModel(facturaDataModel),
                    )
                    .toList(),
              );
      yield* facturasStream;
    } catch (e) {
      throw Exception('Error al obtener los facturas: $e');
    }
  }

  @override
  Future<void> deleteFactura(String facturaId) {
    return _facturaRepository.deleteFactura(facturaId);
  }

  @override
  Stream<Factura> getFacturaDetail(String facturaId) {
    return _facturaRepository.getFactura(facturaId).map(
          (factura) => Factura.fromDataModel(factura),
        );
  }

  @override
  Future<void> editFactura(FacturaDataModel factura) {
    return _facturaRepository.updateFactura(factura);
  }

  @override
  Stream<Cliente> getClienteConsumidorFinal(String identificacion) {
    return _clienteRepository.getClienteConsumidorFinal(identificacion).map(
          (cliente) => Cliente.fromDataModel(cliente),
        );
  }

}

// 3- Create a provider
final facturasUseCaseProvider = Provider<FacturasUseCase>(
  (ref) => _FacturasUseCase(
    ref.watch(authRepositoryProvider),
    ref.watch(facturaRepositoryProvider),
    ref.watch(clienteRepositoryProvider),
  
  ),
);
