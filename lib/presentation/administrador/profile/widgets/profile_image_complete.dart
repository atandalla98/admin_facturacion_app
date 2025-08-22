
import 'package:admin_facturacion_app/domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../state/profile_state.dart';
import 'image_progress.dart';
class ProfileImageCompleteUpdater extends ConsumerWidget {
  ProfileImageCompleteUpdater({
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
    final mediaQuery = MediaQuery.of(context).size;

    bool hasValidImageUrl() {
      return imageUrl.isNotEmpty;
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
                // Si la URL es válida, utilizamos FutureBuilder para mostrar la imagen
                if (hasValidImageUrl())
                  FutureBuilder(
                    future: precacheImage(NetworkImage(imageUrl), context),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.done) {
                        // Imagen cargada exitosamente
                        return CircleAvatar(
                          radius: 65,
                          backgroundColor: Colors.grey[200],
                          backgroundImage: NetworkImage(imageUrl),
                        );
                      } else {
                        // Mientras carga, mostramos un indicador de progreso
                        return CircleAvatar(
                          radius: 50,
                          backgroundColor: Colors.grey[200],
                          child: const CircularProgressIndicator(),
                        );
                      }
                    },
                  )
                else
                  // Si no hay URL válida, mostramos el fondo blanco con el ícono
                  CircleAvatar(
                    radius: 60,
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
              ],
            )
          : Stack(
              children: [
                Container(
                  width: double.infinity,
                  height: mediaQuery.height * 0.3,
                  color: Colors.grey[300],
                  child: Center(
                    child: Icon(
                      Icons.add_a_photo_outlined,
                      size: 50,
                      color: Colors.grey[600],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Theme.of(context).primaryColor,
                    ),
                    padding: EdgeInsets.all(8),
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
