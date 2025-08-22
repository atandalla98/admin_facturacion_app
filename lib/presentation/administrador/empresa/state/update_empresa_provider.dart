



import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../domain/domain.dart';
import '../../../../exceptions/app_exceptions.dart';


final createUpdateEmpresaProvider = StateNotifierProvider.autoDispose.family<UpdateEmpresaNotifier, UpdateEmpresaState, String>(
  (ref, idEmpresa) {
    final empresasUseCase = ref.watch(empresasUseCaseProvider);

    return UpdateEmpresaNotifier(
      empresasUseCase: empresasUseCase, 
      idEmpresa: idEmpresa
    );
  },
);


class UpdateEmpresaNotifier extends StateNotifier<UpdateEmpresaState> {
  final EmpresasUseCase empresasUseCase;
  final String idEmpresa;

  UpdateEmpresaNotifier({
    required this.empresasUseCase,
    required this.idEmpresa,
  }) : super(UpdateEmpresaState(id: idEmpresa)) {
    loadEmpresa();
  }

  Empresa newEmptyEmpresa() {
    return Empresa(
      uid: 'new',
      userId: '',
      ciudad: '',
      email: '',
      provincia: '',
      razonSocial: '',
      ruc: '',
      direccion: '',
      nombreComercial: '',
      celular: '',
      contribuyenteEspecial: '',
      obligadoLlevarContabilidad: false,
      urlFileFacturaElectronica: '',
      timestamp: DateTime.now(),
      isEnabled: true,
    );
  }

  Future<void> loadEmpresa() async {
    try {
      if (state.id == 'new') {
        state = state.copyWith(
          isLoading: false,
          empresa: newEmptyEmpresa(),
        );
        return;
      }

      // Usamos el use case para obtener los detalles del idEmpresa
      final empresaStream = empresasUseCase.getEmpresaById(state.id);

 // Escuchar el stream y actualizar el estado
      empresaStream.listen((empresa) {
        state = state.copyWith(
          isLoading: false,
          empresa: empresa,
        );
      }).onError((error) {
        // Manejamos el error con AppException
        state = state.copyWith(
          isLoading: false,
          errorMessage: AppFirebaseException('UNKNOWN_ERROR', error.toString()).toString(),
        );
      });

    } catch (e) {
      // En el bloque catch, lanzar la AppException con un código y mensaje personalizado
      state = state.copyWith(
        isLoading: false,
        errorMessage: AppFirebaseException(e.toString(), 'Error al cargar empresa: $e').toString(),
      );
    }
  }
}


class UpdateEmpresaState {
  final String id;
  final Empresa? empresa;
  final bool isLoading; 
  final bool isSaving;
  final String? errorMessage;

  UpdateEmpresaState({
    required this.id, 
    this.empresa, 
    this.isLoading = true, 
    this.isSaving = false,
    this.errorMessage = ''
  });

  UpdateEmpresaState copyWith({
    String? id,
    Empresa? empresa,
    bool? isLoading,
    bool? isSaving,
    String? errorMessage
  }) {
    return UpdateEmpresaState(
      id: id ?? this.id,
      empresa: empresa ?? this.empresa,
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      errorMessage: errorMessage ?? this.errorMessage
    );
  }
}
