
import 'package:admin_facturacion_app/domain/domain.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../shared/custom_dialog_action.dart';
import '../state/profile_state.dart';
import 'image_progress.dart';

class ProfileImageUpdater extends ConsumerWidget {
  ProfileImageUpdater({
    super.key,
    required this.imageUrl,
    required this.userId,
    required this.type,
  });

  final ImagePicker imagePicker = ImagePicker();
  final ImageType type;
  final String imageUrl;
  final String userId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const defaultImage = 'assets/images/face_vector.png';
    final mediaQuery = MediaQuery.of(context).size;

    String getImageUrl() {
      if (imageUrl.isEmpty) {
        return ''; // Usa la imagen predeterminada si no hay URL
      }
      return imageUrl;
    }

    return GestureDetector(
      onTap: () async {
        final image = await imagePicker.pickImage(source: ImageSource.gallery);

        if (image != null) {
          final metaData = UploadImageMetadata(
            uid: userId,
            filePath: image.path,
            type: type,
          );

          ref.read(updateImageStateProvider(metaData));

          if (context.mounted) {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return DialogProgressBar(metaData: metaData);
              },
            );
          }
        }
      },
      child: type == ImageType.avatar
          ? Stack(
              alignment: Alignment.center,
              children: [
                if (getImageUrl().isNotEmpty)
                  FutureBuilder(
                    future: precacheImage(NetworkImage(getImageUrl()), context),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.done) {
                        // Imagen cargada exitosamente
                        return CircleAvatar(
                          radius: 70,
                          backgroundColor: Colors.grey[200],
                          backgroundImage: NetworkImage(getImageUrl()),
                        );
                      } else {
                        // Mientras carga, mostramos un indicador de progreso
                        return CircleAvatar(
                          radius: 70,
                          backgroundColor: Colors.grey[200],
                          child: const CircularProgressIndicator(),
                        );
                      }
                    },
                  )
                else
                  // Si no hay URL válida, mostramos el fondo blanco con el ícono
                  CircleAvatar(
                    radius: 70,
                    backgroundColor: Colors.white.withOpacity(0.9),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.add_a_photo_outlined,
                          size: 25,
                          color: Colors.grey[600],
                        ),
                   SizedBox(height: 2),
                        Text(
                          "Subir imagen",
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.grey[700],
                          ),
                        ),
                      ],
                    ),
                  ),

                if (getImageUrl().isNotEmpty)
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Center(
                      child: Icon(
                        Icons.camera,
                        color: Theme.of(context).primaryColorLight,
                      ),
                    ),
                  ),
                Positioned(
                  top: 0,
                  left: 0,
                  child: GestureDetector(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return CustomDialogAction(
                            icon: Icons.warning_amber_rounded, // Icono opcional
                            iconColor:
                                Colors.redAccent, // Color del icono opcional
                            title: 'Borrar Imagen', // Título del diálogo
                            body:
                                '¿Estás seguro de que deseas eliminar esta imagen? Esta acción no se puede deshacer.',
                            actions: [
                              TextButton(
                                style: TextButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 24, vertical: 12),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  backgroundColor: Theme.of(context)
                                      .colorScheme
                                      .primary
                                      .withOpacity(0.1),
                                ),
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: Text(
                                  'Cancelar',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .primary,
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),
                              ),
                              TextButton(
                                style: TextButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 24, vertical: 12),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  backgroundColor:
                                      Colors.redAccent.withOpacity(0.1),
                                ),
                                onPressed: () {
                                  final metaData = DeleteImageMetadata(
                                    uid: userId,
                                    imageUrl: imageUrl,
                                    type: type,
                                  );

                                  ref.read(deleteImageStateProvider(metaData));

                                  Navigator.pop(context);
                                },
                                child: Text(
                                  'Borrar',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        color: Colors.redAccent,
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    },
                    child: const Icon(
                      Icons.delete_forever_rounded,
                      color: Color.fromARGB(255, 244, 93, 73),
                    ),
                  ),
                ),
              ],
            )
          : Stack(
              children: [
                CachedNetworkImage(
                  imageUrl: getImageUrl(),
                  width: double.infinity,
                  fit: BoxFit.cover,
                  height: mediaQuery.height * 0.16,
                  placeholder: (context, url) => const Center(
                    child: CircularProgressIndicator(),
                  ),
                  errorWidget: (context, url, error) => Image.asset(
                    defaultImage,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    color: Theme.of(context).primaryColor,
                    child: Icon(
                      Icons.camera,
                      color: Theme.of(context).primaryColorLight,
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
