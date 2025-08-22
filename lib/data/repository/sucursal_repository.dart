

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/sucursal_data_source.dart';
import '../interfaces/sucursal_interface.dart';
import '../models/sucursal/sucursal.dart';
import '../models/sucursal/sucursal_punto_emision.dart';

class _SucursalRepository implements SucursalRepository {
  const _SucursalRepository(
    this.contentDataSource,
  );
  final SucursalRepository contentDataSource;

  @override
  Future<SucursalDataModel?> createSucursal({
    required String uid,
    required String idEmpresa,
    required String nombre,
    required String establecimientoSri, 
    required String celular,
    required List<SucursalPuntoEmisionDataModel> puntosEmision,
    required String direccion,
    required String provincia,
    required String ciudad,
  
    required bool isEnabled,

  }) {
    return contentDataSource.createSucursal(  
      uid: uid,
      idEmpresa: idEmpresa,
      nombre: nombre,
      celular: celular,
      establecimientoSri: establecimientoSri,
      puntosEmision: puntosEmision,
      direccion: direccion,
      provincia: provincia,
      ciudad: ciudad,
      isEnabled : isEnabled
    );
  }
  
  @override
  Stream<List<SucursalDataModel>> getSucursalesStream() {
    return contentDataSource.getSucursalesStream();
  }
  
  @override
  Future<void> updateSucursal(SucursalDataModel sucursal) {
    return contentDataSource.updateSucursal(sucursal);
  }
  
  @override
  Stream<SucursalDataModel> getSucursalById(String uid) {
    return contentDataSource.getSucursalById(uid);
  }
  
  @override
  Stream<List<SucursalDataModel>> getSucursalesByEmpresaStream(String idEmpresa) {
    return contentDataSource.getSucursalesByEmpresaStream(idEmpresa);
  }
  
  @override
  Future<void> updateSucursalPuntosEmision(String uid, List<SucursalPuntoEmisionDataModel> sucursal) {
    return contentDataSource.updateSucursalPuntosEmision(uid, sucursal);
  }
  
  @override
  Stream<List<SucursalPuntoEmisionDataModel>> getPuntosEmisionBySucursalStream(String idSucursal) {
    return contentDataSource.getPuntosEmisionBySucursalStream(idSucursal);
  }
  
  @override
  Future<void> incrementarSecuencialPuntoEmision({required String idSucursal, required String uidPuntoEmision}) {
    return contentDataSource.incrementarSecuencialPuntoEmision(idSucursal: idSucursal, uidPuntoEmision: uidPuntoEmision);
  }
  
  @override
  Future<void> updatePuntoEmisionNumeroConValidacion(String sucursalId, String puntoEmisionUid, String nuevoNumero) {
    return contentDataSource.updatePuntoEmisionNumeroConValidacion(sucursalId, puntoEmisionUid, nuevoNumero);
  }
  
  @override
  Future<int> obtenerSecuencialPuntoEmision({required String idSucursal, required String uidPuntoEmision}) {
    return contentDataSource.obtenerSecuencialPuntoEmision(idSucursal: idSucursal, uidPuntoEmision: uidPuntoEmision);
  }
  
  @override
  Stream<SucursalPuntoEmisionDataModel> getPuntoEmisionById(String uid, String idSucursal) {
    return contentDataSource.getPuntoEmisionById(uid, idSucursal );
  }
  
  @override
  Future<void> updatePuntoEmision(String idSucursal, SucursalPuntoEmisionDataModel puntoEmisionActualizado) {
    return contentDataSource.updatePuntoEmision(idSucursal, puntoEmisionActualizado);
  }

  
}

final sucursalRepositoryProvider = Provider<SucursalRepository>(
  (ref) => _SucursalRepository(
    ref.watch(sucursalDataSourceProvider),
  ),
);
