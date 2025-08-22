import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/data.dart';
import '../domain.dart';

abstract interface class SucursalesUseCase{
  Stream<List<Sucursal>> getSucursalesStream();
  Future<void> createSucursal(SucursalDataModel sucursal);
  Future<void> editSucursal(SucursalDataModel sucursal);
  Stream<Sucursal> getSucursalById(String uid);
  
  Stream<PuntosEmision> getPuntoEmisionById(String uid, String idSucursal);
  Future<void> editPuntoEmision( String idSucursal, SucursalPuntoEmisionDataModel puntoEmision);

  Stream<List<Sucursal>> getSucursalesByEmpresaStream(String idEmpresa);
  Stream<List<PuntosEmision>> getPuntosEmisionBySucursalStream(String idSucursal);
  Future<void> incrementarSecuencialPuntoEmision({
    required String idSucursal,
    required String uidPuntoEmision,
  });

  Future<void> updatePuntoEmisionNumeroConValidacion(String sucursalId, String puntoEmisionUid, String nuevoNumero);

  Future<int> obtenerSecuencialPuntoEmision({
    required String idSucursal, 
    required String uidPuntoEmision
  });
}

class _SucursalesUseCase implements SucursalesUseCase {
  _SucursalesUseCase(
      this._sucursalRepository);

  final SucursalRepository _sucursalRepository;

  @override

  Future<void> createSucursal(
      SucursalDataModel sucursal) async {

    await _sucursalRepository.createSucursal(
      uid: sucursal.uid,
      idEmpresa: sucursal.idEmpresa,
      ciudad: sucursal.ciudad,
      direccion: sucursal.direccion,
      celular: sucursal.celular,
      puntosEmision: sucursal.puntosEmision ?? [],
      nombre: sucursal.nombre,
      establecimientoSri: sucursal.establecimiento,
      provincia: sucursal.provincia,
      isEnabled: sucursal.isEnabled
      );
  }

  @override
  Future<void> editSucursal(SucursalDataModel sucursal) {
    return _sucursalRepository.updateSucursal(sucursal);
  }

  @override
  Stream<List<Sucursal>> getSucursalesStream() async* {
     try {
      final sucursalesStream = _sucursalRepository.getSucursalesStream().map(
        (event) => event
            .map(
              (sucursalDataModel) => Sucursal.fromDataModel(sucursalDataModel),
            )
            .toList(),
      );
      yield* sucursalesStream;
    } catch (e) {
      throw Exception('Error al obtener las sucursales: $e');
    }
  }
  
  @override
  Stream<Sucursal> getSucursalById(String uid) {
    return _sucursalRepository.getSucursalById(uid).map(
          (sucursal) => Sucursal.fromDataModel(sucursal),
        );
  }

   @override
  Stream<List<Sucursal>> getSucursalesByEmpresaStream(String idEmpresa) async* {
     try {
      final sucursalesStream = _sucursalRepository.getSucursalesByEmpresaStream(idEmpresa).map(
        (event) => event
            .map(
              (empresaDataModel) => Sucursal.fromDataModel(empresaDataModel),
            )
            .toList(),
      );
      yield* sucursalesStream;
    } catch (e) {
      throw Exception('Error al obtener las sucursales por empresa: $e');
    }
  }
  
  @override
  Stream<List<PuntosEmision>> getPuntosEmisionBySucursalStream(String idSucursal) async* {
    try {
      final puntosStream = _sucursalRepository.getPuntosEmisionBySucursalStream(idSucursal).map(
        (event) => event
            .map(
              (puntosDataModel) => PuntosEmision.fromDataModel(puntosDataModel),
            )
            .toList(),
      );
      yield* puntosStream;
    } catch (e) {
      throw Exception('Error al obtener los puntos por empresa: $e');
    }
  }
  
  @override
  Future<void> incrementarSecuencialPuntoEmision({required String idSucursal, required String uidPuntoEmision}) {
     return _sucursalRepository.incrementarSecuencialPuntoEmision(idSucursal: idSucursal, uidPuntoEmision: uidPuntoEmision);
  }
  
  @override
  Future<void> updatePuntoEmisionNumeroConValidacion(String sucursalId, String puntoEmisionUid, String nuevoNumero) {
    return _sucursalRepository.updatePuntoEmisionNumeroConValidacion(sucursalId, puntoEmisionUid, nuevoNumero);
  }

    @override
  Future<int> obtenerSecuencialPuntoEmision(
      {required String idSucursal, required String uidPuntoEmision}) {
    return _sucursalRepository.obtenerSecuencialPuntoEmision(
        idSucursal: idSucursal, uidPuntoEmision: uidPuntoEmision);
  }
  
  @override
  Future<void> editPuntoEmision( String idSucursal, SucursalPuntoEmisionDataModel puntoEmision) {
   return _sucursalRepository.updatePuntoEmision(idSucursal, puntoEmision);
  }


  @override
  Stream<PuntosEmision> getPuntoEmisionById(String uid, String idSucursal){
    return _sucursalRepository.getPuntoEmisionById(uid, idSucursal).map(
          (puntoEmision) => PuntosEmision.fromDataModel(puntoEmision),
        );
  }
}

// 3- Create a provider
final sucursalesUseCaseProvider = Provider<SucursalesUseCase>(
  (ref) => _SucursalesUseCase(    
    ref.watch(sucursalRepositoryProvider),
  ),
);
