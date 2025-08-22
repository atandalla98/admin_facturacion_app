import '../models/sucursal/sucursal.dart';
import '../models/sucursal/sucursal_punto_emision.dart';

abstract interface class SucursalRepository {
  Stream<List<SucursalDataModel>> getSucursalesStream();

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
  });

  Future<void> updateSucursal(SucursalDataModel sucursal);
  Future<void> updatePuntoEmision(
    String idSucursal,
    SucursalPuntoEmisionDataModel puntoEmisionActualizado,
  );

  Stream<SucursalDataModel> getSucursalById(String uid);

  Stream<SucursalPuntoEmisionDataModel> getPuntoEmisionById(
    String uid,
    String idSucursal,
  );

  Stream<List<SucursalDataModel>> getSucursalesByEmpresaStream(
      String idEmpresa);

  Future<void> updateSucursalPuntosEmision(
      String uid, List<SucursalPuntoEmisionDataModel> sucursal);

  Stream<List<SucursalPuntoEmisionDataModel>> getPuntosEmisionBySucursalStream(
      String idSucursal);

  Future<void> incrementarSecuencialPuntoEmision({
    required String idSucursal,
    required String uidPuntoEmision,
  });

  Future<void> updatePuntoEmisionNumeroConValidacion(
      String sucursalId, String puntoEmisionUid, String nuevoNumero);

  Future<int> obtenerSecuencialPuntoEmision({
    required String idSucursal,
    required String uidPuntoEmision,
  });
}
