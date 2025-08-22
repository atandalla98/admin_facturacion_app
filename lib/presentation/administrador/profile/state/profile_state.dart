import 'package:admin_facturacion_app/domain/domain.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final profileCompletionProvider = StateProvider<bool>((ref) => false);


final userProfileProvider = StreamProvider.family<AppUser, String>(
  (ref, uid) {
    return ref.watch(userUseCaseProvider).getUserInfo(uid);
  },
);

final userClientesProvider = FutureProvider.autoDispose.family<List<Cliente>, String>(
  (ref, uid) {
    return ref
        .watch(
          userUseCaseProvider,
        )
        .getUserClientes(uid);
  },
);

final signOutProvider = FutureProvider.autoDispose(
  (ref) {
    return ref
        .watch(
          userUseCaseProvider,
        )
        .signOut();
  },
);

final deleteClienteProvider = FutureProvider.autoDispose.family<void, String>(
  (ref, clienteId) {
    ref.watch(clientesUseCaseProvider).deleteCliente(clienteId);
    final user = ref
        .watch(
          currentUserStateProvider,
        )
        .asData
        ?.value;
    return ref.refresh(
      userClientesProvider(user!.uid),
    );
  },
);

final currentUserStateProvider = StreamProvider.autoDispose<AppUser>(
  (ref) {
    return ref
        .watch(
          userUseCaseProvider,
        )
        .getCurrentUserInfo();
  },
);

class EditProfileData {
  EditProfileData({
    required this.uid,
    required this.firstName,
    required this.lastName,
    required this.bio,
    required this.email,
    required this.celular,
    required this.cedulaRuc,
    required this.idRol,
    required this.idPuntoEmision,
    required this.idEmpresa,
    required this.idSucursal,
    required this.isActivated
  });
  final String uid;
  final String firstName;
  final String lastName;
  final String bio;
  final String email;
  final String celular;
  final String cedulaRuc;  
  final String idRol;
  final String idSucursal;
  final String idPuntoEmision;
  final String idEmpresa;
  final bool isActivated;
}

final editProfileStateProvider =
    FutureProvider.autoDispose.family<void, EditProfileData>(
  (ref, update) {
    return ref
        .watch(
          editProfileUseCaseProvider,
        )
        .editProfile(
          uid: update.uid,
          firstName: update.firstName,
          lastName: update.lastName,
          bio: update.bio,
          email: update.email,
          celular: update.celular,
          cedulaRuc: update.cedulaRuc,
          idRol: update.idRol,
          idPuntoEmision: update.idPuntoEmision,
          isActivated: update.isActivated
        );
  },
);

class UploadImageMetadata {
  UploadImageMetadata({
    required this.uid,
    required this.filePath,
    required this.type,
  });

  final String uid;
  final String filePath;
  final ImageType type;
}

final updateImageStateProvider =
    FutureProvider.autoDispose.family<void, UploadImageMetadata>(
  (ref, metadata) {
    return ref.watch(editProfileUseCaseProvider).updateProfileImage(
          uid: metadata.uid,
          filePath: metadata.filePath,
          type: metadata.type,
        );
  },
);

final uploadProgressProvider =
    StreamProvider.autoDispose.family<double, UploadImageMetadata>(
  (ref, metadata) {
    return ref.watch(editProfileUseCaseProvider).getUploadProgress(
          uid: metadata.uid,
          filePath: metadata.filePath,
          type: metadata.type,
        );
  },
);

class DeleteImageMetadata {
  DeleteImageMetadata({
    required this.uid,
    required this.imageUrl,
    required this.type,
  });

  final String uid;
  final String imageUrl;
  final ImageType type;
}

final deleteImageStateProvider =
    FutureProvider.autoDispose.family<void, DeleteImageMetadata>(
  (ref, metadata) {
    return ref.watch(editProfileUseCaseProvider).deleteProfileImage(
          uid: metadata.uid,
          imageUrl: metadata.imageUrl,
          type: metadata.type,
        );
  },
);
