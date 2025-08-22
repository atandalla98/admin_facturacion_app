
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/core.dart';
import '../../../domain/domain.dart';
import '../state/usuario_state.dart';

class UsuariosPage extends ConsumerWidget {

  const UsuariosPage({super.key, });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Suponiendo que tienes un provider que devuelve la lista de facturas
    final usuariosAsyncValue = ref.watch(usuariosStateProvider);
    const appBarTitle = 'Lista de Usuarios';

    return CommonPageScaffold(
      title: appBarTitle,
      floatingActionButton: FloatingActionButton(
              onPressed: () {
                AppRouter.go(
                  context,
                  RouterNames.usuarioPage,
                  pathParameters: {
                    'idUsuario': 'new',
                  },
                );
              },
              child: const Icon(Icons.add_rounded),
            ),
      actions: [
        IconButton.filledTonal(
            onPressed: () {
              AppRouter.go(context, RouterNames.usuarioRolesPage);
            },
            icon: Icon(Icons.security))
      ],
      child: usuariosAsyncValue.when(
        data: (usuarios) {
          if (usuarios.isEmpty) {
            return const Center(child: Text('No hay usuarios disponibles'));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(0),
            itemCount: usuarios.length,
            itemBuilder: (context, index) {
              final usuario = usuarios[index];
              return UsuarioCard(usuario: usuario);
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) =>
            Center(child: Text('Error al cargar los usuarios: $error')),
      ),
    );
  }
}

class UsuarioCard extends StatelessWidget {
  final AppUser usuario;

  const UsuarioCard({super.key, required this.usuario});

  @override
  Widget build(BuildContext context) {
    final defaultImage = 'assets/images/no-image.png';
    return InkWell(
      onTap: () {
        // Acción al presionar la card
        AppRouter.go(
          context,
          RouterNames.usuarioPage,
          pathParameters: {
            'idUsuario': usuario.uid,
          },
        );
      },
      child: Card(
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Foto de perfil del usuario
              Column(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundImage:
                        usuario.photoUrl != null && usuario.photoUrl!.isNotEmpty
                            ? NetworkImage(usuario.photoUrl!)
                            : AssetImage(defaultImage),
                    backgroundColor: Colors.grey[200],
                  ),
                  SizedBox(height: 10,),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
   
                      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      color: context.theme.colorScheme.onPrimary,
                      child: Text(
                        usuario.idRol ?? 'Sin Rol',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 16),
              // Información del usuario
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Nombre completo
                    Text(
                      usuario.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

             
                    const SizedBox(height: 10),
                    // Cedula o RUC
                    Row(
                      children: [
                        const Icon(
                          Icons.assignment_ind_rounded,
                          size: 16,
                          color: Color.fromARGB(255, 255, 165, 30),
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            '${usuario.cedulaRuc}',
                            style: context.typography.headlineMedium?.copyWith(
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                   
                    // Número de celular
                    Row(
                      children: [
                        const Icon(
                          Icons.phone,
                          size: 16,
                          color: Colors.green,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            usuario.celular!.isNotEmpty
                                ? '${usuario.celular}'
                                : 'Sin número de contacto',
                            style: const TextStyle(fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              // Icono de más acciones (opcional)
              IconButton(
                icon: const Icon(Icons.more_vert),
                onPressed: () {
                  // Agrega acciones adicionales aquí, si es necesario
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
