
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.coverImageUrl,
    required this.profileImageUrl,
    required this.uid,
    required this.currentUserId,
  });

  final String coverImageUrl;
  final String profileImageUrl;
  final String uid;
  final String currentUserId;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(0), // Margen alrededor del contenedor
      decoration: BoxDecoration(
        border: Border.all(width: 3, color: const Color.fromARGB(0, 92, 92, 92)), // Borde alrededor del contenedor
        
        borderRadius: BorderRadius.circular(20), // Bordes redondeados
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            spreadRadius: 5,
            blurRadius: 10,
            offset: const Offset(0, 3), // Sombra debajo del contenedor
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20), // Asegura que el contenido también siga los bordes redondeados
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch, // Asegura que el contenido se expanda horizontalmente
          children: [
            CachedNetworkImage(
              imageUrl: coverImageUrl,
              width: double.infinity,
              fit: BoxFit.cover, // Hace que la imagen ocupe todo el ancho
              height: 150, // Altura de la imagen
              errorWidget: (context, url, error) => const SizedBox(
                child: Center(
                  child: Text('Error Loading!'),
                ),
              ),
            ),
               // Transform.translate(
          //   offset: const Offset(0, -50),
          //   child: Row(
          //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //     crossAxisAlignment: CrossAxisAlignment.end,
          //     children: [
          //       Padding(
          //         padding: const EdgeInsets.only(left: 16),
          //         child: CircleAvatar(
          //           radius: 50,
          //           backgroundImage: CachedNetworkImageProvider(
          //             profileImageUrl,
          //           ),
          //         ),
          //       ),
          //       if (uid == currentUserId)
          //         OutlinedButton(
          //           onPressed: () {
          //             AppRouter.go(
          //               context,
          //               RouterNames.editProfilePage,
          //               pathParameters: {
          //                 'userId': currentUserId,
          //               },
          //             );
          //           },
          //           child: const Text('Editar Perfil'),
          //         ),
          //     ],
          //   ),
          // ),
          ],
        ),
      ),
    );
  }
}
