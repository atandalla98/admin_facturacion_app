
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/core.dart';
import '../../../../domain/domain.dart';
import '../../empresa/state/empresa_state.dart';
import '../../home/empresa_sucursal/empresa_seleccion_page.dart';
import 'msg_no_empresa.dart';
import 'profile_header.dart';

class AppUserCard extends ConsumerWidget {
  final AppUser user;
  final String userId;

  const AppUserCard({super.key, required this.user, required this.userId});

  @override
  Widget build(BuildContext context, ref) {
    final selectedEmpresaId = ref.watch(selectedEmpresaProvider);
    if (selectedEmpresaId == null) {
      return const MsgNoEmpresa();
    }
    final empresaAsyncValue =
        ref.watch(empresaDetailStateProvider(selectedEmpresaId));

            bool hasValidImageUrl() {
      return user.avatar.isNotEmpty;
    }

    return Card(
      elevation: 5,
      margin: const EdgeInsets.all(0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ProfileHeader(
            //   coverImageUrl: user.cover,
            //   profileImageUrl: user.avatar,
            //   uid: user.uid,
            //   currentUserId: user.id,
            // ),

            // const SizedBox(
            //   height: 12,
            // ),
            // Avatar y Nombre
            Row(
              children: [
                 if (hasValidImageUrl())
                  FutureBuilder(
                    future: precacheImage(NetworkImage(user.avatar), context),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.done) {
                        // Imagen cargada exitosamente
                        return CircleAvatar(
                          radius: 40,
                          backgroundColor: Colors.grey[200],
                          backgroundImage: NetworkImage(user.avatar),
                        );
                      } else {
                        // Mientras carga, mostramos un indicador de progreso
                        return CircleAvatar(
                          radius: 40,
                          backgroundColor: Colors.grey[200],
                          child: const CircularProgressIndicator(),
                        );
                      }
                    },
                  )
                else
                  // Si no hay URL válida, mostramos el fondo blanco con el ícono
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.white.withOpacity(0.9),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.add_a_photo_outlined,
                          size: 25,
                          color: Colors.grey[600],
                        ),
                   
                      ],
                    ),
                  ),

              
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        user.name, // Mostrar nombre completo o '???'
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      const SizedBox(height: 0),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          empresaAsyncValue.when(
                            data: (empresa) {
                              return Text(
                                empresa.nombreComercial,
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Color.fromARGB(255, 125, 125, 125),
                                ),
                              );
                            },
                            loading: () => const CircularProgressIndicator(),
                            error: (error, stack) => const Text('Error'),
                          ),
                          IconButton(
                              onPressed: () {
                                AppRouter.go(
                                  context,
                                  RouterNames.usuarioPage,
                                  pathParameters: {
                                    'idUsuario': userId,
                                  },
                                );
                              },
                              icon: const Icon(
                                Icons.edit_rounded,
                                size: 22,
                              )),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            

            const Divider(height: 30),
            
            // Información adicional
            _buildInfoRow(
              context: context,
              icon: Icons.email,
              label: 'Email: ',
              content: user.email ?? 'No disponible',
            ),
            _buildInfoRow(
              context: context,
              icon: Icons.phone,
              label: 'Celular: ',
              content: user.celular ?? 'No disponible',
            ),
            _buildInfoRow(
              context: context,
              icon: Icons.badge,
              label: 'Cédula/RUC: ',
              content: user.cedulaRuc ?? 'No disponible',
            ),

            const SizedBox(height: 10),

            // Biografía
            if (user.bio != null && user.bio!.isNotEmpty)
              Text(
                user.bio!,
                style: const TextStyle(
                  fontStyle: FontStyle.italic,
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
          ],
        ),
      ),
    );
  }

  // Método auxiliar para construir una fila de información
  Widget _buildInfoRow({
    required BuildContext context,
    required IconData icon,
    required String label,
    required String content,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon,
              color: context.theme.colorScheme.secondary.withOpacity(0.5),
              size: 20),
          const SizedBox(width: 8),
          RichTextWhiteWidget(title: label, subtitle: content)
        ],
      ),
    );
  }
}
