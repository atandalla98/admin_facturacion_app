
import 'package:admin_facturacion_app/domain/domain.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/core.dart';
import '../../profile/state/profile_state.dart';
import '../../profile/widgets/image_progress.dart';
import '../state/producto_state.dart';

class ProductoImageUpdater extends ConsumerWidget {
  ProductoImageUpdater({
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
    const defaultImage = 'assets/images/no-image.png';
    final mediaQuery = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: () async {
        final image = await imagePicker.pickImage(source: ImageSource.gallery);

        if (image != null) {
          final metaData = UploadImageMetadata(
            uid: userId,
            filePath: image.path,
            type: type,
          );

          ref.read(updateImageProductoStateProvider(metaData));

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
              children: [
                CircleAvatar(
                  radius: 70,
                    backgroundImage: imageUrl.isNotEmpty // Verifica si imageUrl no está vacío
                      ? CachedNetworkImageProvider(imageUrl)
                      : const AssetImage(defaultImage) as ImageProvider,
                  backgroundColor: Colors.grey,
                ),
                Positioned(
                  top: 0,
                  left: 0,
                  child: GestureDetector(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: const Text('Borrar Imagen'),
                            content: const Text(
                              'Estás seguro de borrar la imagen?',
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  AppRouter.pop(context);
                                },
                                child: const Text('Cancelar'),
                              ),
                              TextButton(
                                onPressed: () {
                                  final metaData = DeleteImageMetadata(
                                    uid: userId,
                                    imageUrl: imageUrl,
                                    type: type,
                                  );

                                  ref.read(deleteImageStateProvider(metaData));

                                  AppRouter.pop(context);
                                },
                                child: const Text('Borrar'),
                              ),
                            ],
                          );
                        },
                      );
                    },
                    child: CircleAvatar(
                      radius: 15,
                      backgroundColor: const Color.fromARGB(255, 244, 93, 73),
                      child: Icon(
                        color: context.theme.iconTheme.color,
                        Icons.delete_forever_rounded,
                        size: 20,
                      ),
                    ),
                  ),
                ),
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
              ],
            )
          : Stack(
              children: [
                CachedNetworkImage(
                  imageUrl: imageUrl,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  height: mediaQuery.height * 0.16,
                  errorWidget: (context, url, error) => const SizedBox(
                    child: Center(
                      child: Text('Error Loading!'),
                    ),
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
