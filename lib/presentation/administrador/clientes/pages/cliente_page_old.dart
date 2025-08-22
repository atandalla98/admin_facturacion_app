
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import '../../../data/data.dart';
// import '../state/cliente_state.dart';

// class ClienteDetailPage extends ConsumerStatefulWidget {
//   const ClienteDetailPage({super.key, required this.clienteId});

//   final String? clienteId;

//   @override
//   ConsumerState<ClienteDetailPage> createState() => _ClienteDetailPageState();
// }

// class _ClienteDetailPageState extends ConsumerState<ClienteDetailPage> {
//   final ScrollController _scrollController = ScrollController();

//   final controllerIdentificacion = TextEditingController();
//   final controllerNombre = TextEditingController();
//   final controllerApellido = TextEditingController();
//   final controllerNombreComercial = TextEditingController();
//   final controllerDireccion = TextEditingController();
//   final controllerCorreo = TextEditingController();
//   final controllerCelular = TextEditingController();

//   final tipoIdentificacionSeleccionado = ValueNotifier<TipoIdentificacion?>(null);

//   bool isFormValid() {
//     return tipoIdentificacionSeleccionado.value != null &&
//         controllerIdentificacion.text.isNotEmpty &&
//         controllerNombre.text.isNotEmpty &&
//         controllerApellido.text.isNotEmpty &&
//         controllerDireccion.text.isNotEmpty &&
//         controllerCorreo.text.isNotEmpty &&
//         controllerCelular.text.isNotEmpty;
//   }

//   @override
//   void dispose() {
//     _scrollController.dispose();
//     controllerIdentificacion.dispose();
//     controllerNombre.dispose();
//     controllerApellido.dispose();
//     controllerNombreComercial.dispose();
//     controllerDireccion.dispose();
//     controllerCorreo.dispose();
//     controllerCelular.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isCreatingNewClient = widget.clienteId == 'new';
//     final cliente = isCreatingNewClient
//         ? null
//         : ref.watch(clienteDetailStateProvider(widget.clienteId ?? ''));

//     return Scaffold(
//       appBar: AppBar(
//         title:
//             Text(isCreatingNewClient ? 'Crear Cliente' : 'Actualizar Cliente'),
//       ),
//       body: cliente?.when(
//             data: (clienteData) {
//               if (controllerIdentificacion.text.isEmpty) {
//                 controllerIdentificacion.text = clienteData.identificacion;
//                 controllerNombre.text = clienteData.nombre;
//                 controllerApellido.text = clienteData.apellido;
//                 controllerNombreComercial.text = clienteData.nombreComercial;
//                 controllerDireccion.text = clienteData.direccion;
//                 controllerCorreo.text = clienteData.correo;
//                 controllerCelular.text = clienteData.celular;
//                 tipoIdentificacionSeleccionado.value = clienteData.tipoIdentificacion;
//               }

//               return _buildForm(isCreatingNewClient);
//             },
//             loading: () => const Center(child: CircularProgressIndicator()),
//             error: (error, stackTrace) => Center(child: Text('Error: $error')),
//           ) ??
//           _buildForm(isCreatingNewClient),
//     );
//   }

//   Widget _buildForm(bool isCreatingNewClient) {
//     return LayoutBuilder(
//       builder: (context, constraints) {
//         return SingleChildScrollView(
//           controller: _scrollController,
//           padding: const EdgeInsets.all(16.0),
//           child: ConstrainedBox(
//             constraints: BoxConstraints(minHeight: constraints.maxHeight),
//             child: IntrinsicHeight(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 children: [
//                   ValueListenableBuilder<TipoIdentificacion?>(
//                     valueListenable: tipoIdentificacionSeleccionado,
//                     builder: (context, value, _) {
//                       return DropdownButton<TipoIdentificacion?>(
//                         value: value,
//                         onChanged: (newValue) {
//                           if (newValue != null) {
//                             tipoIdentificacionSeleccionado.value = newValue;
//                             setState(() {}); // Actualizar el estado para activar/desactivar el botón
//                           }
//                         },
//                         items: TipoIdentificacion.values.map((tipo) {
//                           return DropdownMenuItem(
//                             value: tipo,
//                             child: Text(tipo.toString().split('.').last),
//                           );
//                         }).toList(),
//                         hint: const Text('Seleccione un tipo de identificación'),
//                         isExpanded: true,
//                       );
//                     },
//                   ),
//                   const SizedBox(height: 16),
//                   _buildTextField(
//                       controller: controllerIdentificacion,
//                       label: '* Identificación'),
//                   const SizedBox(height: 16),
//                   _buildTextField(
//                       controller: controllerNombre, label: '* Nombre'),
//                   const SizedBox(height: 16),
//                   _buildTextField(
//                       controller: controllerApellido, label: '* Apellido'),
//                   const SizedBox(height: 16),
//                   _buildTextField(
//                       controller: controllerNombreComercial,
//                       label: 'Nombre Comercial (Opcional)'),
//                   const SizedBox(height: 16),
//                   _buildTextField(
//                       controller: controllerDireccion, label: '* Dirección'),
//                   const SizedBox(height: 16),
//                   _buildTextField(
//                       controller: controllerCorreo, label: '* Correo'),
//                   const SizedBox(height: 16),
//                   _buildTextField(
//                       controller: controllerCelular, label: '* Celular'),
//                   const SizedBox(height: 16),

//                   ElevatedButton(
//                     onPressed: isFormValid() ? _handleSaveOrUpdate : null,
//                     child: Text(isCreatingNewClient ? 'Guardar' : 'Actualizar'),
//                   ),
//                   // SizedBox(
//                   //   height: MediaQuery.of(context).viewInsets.bottom,
//                   // ),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }

//   TextField _buildTextField(
//       {required TextEditingController controller, required String label}) {
//     return TextField(
//       controller: controller,
//       decoration: InputDecoration(
//         labelText: label,
//         border: const OutlineInputBorder(),
//       ),
//     );
//   }

//   void _handleSaveOrUpdate() {
//     if (widget.clienteId != 'new') {
//       // Actualizar cliente existente
//       final updatedCliente = ClienteDataModel(
//           tipoIdentificacion: tipoIdentificacionSeleccionado.value!,
//           uid: widget.clienteId!,
//           idCliente: widget.clienteId!,
//           identificacion: controllerIdentificacion.text,
//           nombre: controllerNombre.text,
//           apellido: controllerApellido.text,
//           nombreComercial: controllerNombreComercial.text,
//           direccion: controllerDireccion.text,
//           correo: controllerCorreo.text,
//           celular: controllerCelular.text,
//           isEnabled: true,
//           isGringo: false,
//           timestamp: DateTime.now()
//           // Otros campos si los tienes
//           );
//       ref.read(editClienteStateProvider(updatedCliente));
//     } else {
//       // Crear nuevo cliente
//       final newCliente = ClienteDataModel(
//           tipoIdentificacion: tipoIdentificacionSeleccionado.value!,
//           uid: '',
//           idCliente: '',
//           identificacion: controllerIdentificacion.text,
//           nombre: controllerNombre.text,
//           apellido: controllerApellido.text,
//           nombreComercial: controllerNombreComercial.text,
//           direccion: controllerDireccion.text,
//           correo: controllerCorreo.text,
//           celular: controllerCelular.text,
//           isEnabled: true,
//           isGringo: false,
//           timestamp: DateTime.now()
//           // Otros campos si los tienes
//           );
//       ref.read(createClienteStateProvider(newCliente));
//     }

//     Navigator.pop(
//         context); // Cierra la página o modal después de guardar/actualizar
//   }
// }

// // class CommentBody extends ConsumerWidget {
// //   const CommentBody({
// //     super.key,
// //     required this.comment,
// //   });

// //   final Comment comment;

// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     final commentOwner = ref.watch(getUserInfoStateProvider(comment.ownerId));
// //     final currentUser = ref.watch(currentUserStateProvider);
// //     return commentOwner.when(
// //       data: (appUser) {
// //         if (appUser == null) {
// //           return const Text('Error: User is not found!');
// //         }
// //         return Column(
// //           children: [
// //             ListTile(
// //               leading: GestureDetector(
// //                 onTap: () {
// //                   AppRouter.go(
// //                     context,
// //                     RouterNames.userProfilePage,
// //                     pathParameters: {
// //                       'userId': appUser.uid,
// //                     },
// //                   );
// //                 },
// //                 child: UserAvatar(
// //                   photoUrl: appUser.avatar,
// //                 ),
// //               ),
// //               title: Text(appUser.name),
// //               subtitle: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   Text(comment.content),
// //                   const SizedBox(height: 8),
// //                   Text(
// //                     comment.createdAtString,
// //                     style: Theme.of(context).textTheme.labelSmall,
// //                   ),
// //                 ],
// //               ),
// //               trailing: currentUser.value?.uid == comment.ownerId
// //                   ? IconButton(
// //                       icon: Icon(
// //                         Icons.delete_forever_outlined,
// //                         color: Theme.of(context).colorScheme.error,
// //                       ),
// //                       onPressed: () {
// //                         ref.read(
// //                           deleteCommentProvider(
// //                             CommentDeleteMetadata(
// //                               postId: comment.postId,
// //                               commentId: comment.uid,
// //                             ),
// //                           ),
// //                         );
// //                       },
// //                     )
// //                   : null,
// //             ),
// //             const Divider(),
// //           ],
// //         );
// //       },
// //       error: (_, __) {
// //         return const SizedBox();
// //       },
// //       loading: () {
// //         return const Text('Loading...');
// //       },
// //     );
// //   }
// // }

// // class CommentForm extends StatefulWidget {
// //   const CommentForm({
// //     super.key,
// //     required this.postId,
// //     required this.onPostComment,
// //   });

// //   final String postId;
// //   final void Function(String) onPostComment;

// //   @override
// //   CommentFormState createState() => CommentFormState();
// // }

// // class CommentFormState extends State<CommentForm> {
// //   final _controller = TextEditingController();
// //   final _maxChars = 100;

// //   @override
// //   Widget build(BuildContext context) {
// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.stretch,
// //       children: [
// //         TextField(
// //           controller: _controller,
// //           style: Theme.of(context).textTheme.bodySmall,
// //           // maximum length of the text field
// //           maxLength: _maxChars,
// //           // Allows the text field to expand vertically
// //           maxLines: null,
// //           // Multiline text field
// //           keyboardType: TextInputType.multiline,
// //           // Limit the number of characters
// //           inputFormatters: [
// //             // This is a built-in formatter that limits the number of characters
// //             LengthLimitingTextInputFormatter(
// //               _maxChars,
// //             ),
// //           ],
// //           decoration: const InputDecoration(
// //             hintText: "Enter your text here",
// //             border: OutlineInputBorder(),
// //           ),
// //         ),
// //         TextButton(
// //           onPressed: () {
// //             // Trigger comment submission
// //             final commentContent = _controller.text;
// //             if (commentContent.isNotEmpty) {
// //               widget.onPostComment(commentContent);
// //             }
// //             // handle clear the text field
// //             // if successfully posted
// //             // for now, let's just clear the text field
// //             _controller.clear();
// //           },
// //           child: const Text('Post Comment'),
// //         ),
// //       ],
// //     );
// //   }

// //   @override
// //   void dispose() {
// //     _controller.dispose();
// //     super.dispose();
// //   }
// // }
