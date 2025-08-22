import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:file_picker/file_picker.dart';

import '../../../domain/domain.dart';
import '../../../domain/entity/entity.dart';

// // Provider para gestionar el estado del archivo
// final uploadFirmaElectronicaProvider = StateNotifierProvider<UploadFileNotifier, UploadFileState>(
//   (ref) => UploadFileNotifier(),
// );

// // Estado para gestionar la subida de archivos
// class UploadFileState {
//   final bool isLoading;
//   final bool isUploaded;
//   final String? errorMessage;

//   UploadFileState({
//     this.isLoading = false,
//     this.isUploaded = false,
//     this.errorMessage,
//   });
// }

// // Notifier para manejar la lógica de subir el archivo
// class UploadFileNotifier extends StateNotifier<UploadFileState> {
//   UploadFileNotifier() : super(UploadFileState());

//   final FirebaseStorage _firebaseStorage = FirebaseStorage.instance;

//   Future<void> uploadFile() async {
//     try {
//       // Resetear estado
//       state = UploadFileState(isLoading: true);

//       // Selección del archivo
//       FilePickerResult? result = await FilePicker.platform.pickFiles();
//       if (result == null) {
//         throw Exception('No seleccionaste un archivo');
//       }

//       // Subir archivo a Firebase Storage
//       final filePath = result.files.single.path;
//       final fileName = result.files.single.name;

//       if (filePath == null) throw Exception('Error al obtener la ruta del archivo.');

//       final ref = _firebaseStorage.ref().child('firmas/$fileName');
//       await ref.putFile(File(filePath));

//       // Actualizar estado al completar
//       state = UploadFileState(isUploaded: true);
//     } catch (e) {
//       state = UploadFileState(errorMessage: e.toString());
//     } finally {
//       state = UploadFileState(isLoading: false);
//     }
//   }
// }

// Pantalla principal


class UploadFileFacturaMetadata {
  UploadFileFacturaMetadata({
    required this.uid,
    required this.filePath,
    required this.type,
  });

  final String uid;
  final String filePath;
  final FileTypeFactura type;
}

final updateFileFacturaStateProvider =
    FutureProvider.autoDispose.family<void, UploadFileFacturaMetadata>(
  (ref, metadata) {
    return ref.watch(empresasUseCaseProvider).updateFacturaElectronica(
          uid: metadata.uid,
          filePath: metadata.filePath,
          type: metadata.type,
        );
  },
);

final uploadProgressFacturaProvider =
    StreamProvider.autoDispose.family<double, UploadFileFacturaMetadata>(
  (ref, metadata) {
    return ref.watch(empresasUseCaseProvider).getUploadProgressFactura(
          uid: metadata.uid,
          filePath: metadata.filePath,
          type: metadata.type,
        );
  },
);