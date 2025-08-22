import 'package:admin_facturacion_app/domain/entity/identificacion.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/data.dart';

abstract interface class IdentificacionesUseCase{
  Stream<List<Identificacion>> getIdentificacionesStream();
  Future<void> createIdentificacion(IdentificacionClienteDataModel identificacion);
  Future<void> editIdentificacion(IdentificacionClienteDataModel identificacion);
  Stream<Identificacion> getIdentificacionById(String idIdentificacion);
}

class _IdentificacionesUseCase implements IdentificacionesUseCase {
  _IdentificacionesUseCase(
      this._authRepository, this._identificacionRepository);

  final AuthRepository _authRepository;
  final IdentificacionRepository _identificacionRepository;

  @override
  Future<void> createIdentificacion(
      IdentificacionClienteDataModel identificacion) async {
    final user = _authRepository.currentUser;

    await _identificacionRepository.createIdentificacion(
        userId: user.uid,
        idIdentificacion: user.uid,
        codigo: identificacion.codigo,
        identificacion: identificacion.identificacion,
        isEnabled: identificacion.isEnabled);
  }

  @override
  Future<void> editIdentificacion(IdentificacionClienteDataModel identificacion) {
    return _identificacionRepository.updateIdentificacion(identificacion);
  }

  @override
  Stream<List<Identificacion>> getIdentificacionesStream() async* {
     try {
      final identificacionesStream = _identificacionRepository.getIdentificacionesStream().map(
        (event) => event
            .map(
              (identificacionDataModel) => Identificacion.fromDataModel(identificacionDataModel),
            )
            .toList(),
      );
      yield* identificacionesStream;
    } catch (e) {
      throw Exception('Error al obtener las identificaciones: $e');
    }
  }
  
  @override
  Stream<Identificacion> getIdentificacionById(String idIdentificacion) {
    return _identificacionRepository.getIdentificacionById(idIdentificacion).map(
          (identificacion) => Identificacion.fromDataModel(identificacion),
        );
  }

}

// 3- Create a provider
final identificacionesUseCaseProvider = Provider<IdentificacionesUseCase>(
  (ref) => _IdentificacionesUseCase(
    ref.watch(authRepositoryProvider),
    ref.watch(identificacionRepositoryProvider),
  ),
);
