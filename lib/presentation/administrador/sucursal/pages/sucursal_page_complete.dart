// import 'package:facturacion_app/common/common.dart';

// import 'package:facturacion_app/core/design/context_helper.dart';
// import 'package:facturacion_app/presentation/administrador/empresa/state/empresa_state.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import '../../../../domain/domain.dart';
// import '../../profile/state/profile_state.dart';
// import '../../provincias/state/provincia_state.dart';
// import '../../../shared/shared.dart';
// import '../state/form/sucursal_form_provider.dart';
// import '../state/update_sucursal_provider.dart';
// import '../widgets/card_puntos_emision.dart';

// class SucursalPageComplete extends ConsumerWidget {
//   final String idSucursal;
//   const SucursalPageComplete({super.key, required this.idSucursal});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final currentUser = ref.watch(currentUserStateProvider);
//     final empresas = ref.watch(empresasStateProvider);

//     final isCreatingNew = idSucursal == 'new';
//     final appBarTitle = isCreatingNew ? 'Crear Sucursal' : 'Editar Sucursal';
//     final snackbarMsg =
//         isCreatingNew ? 'Sucursal Creado' : 'Sucursal Actualizado';

//     final sucursalState = ref.watch(createUpdateSucursalProvider(idSucursal));

//     if (sucursalState.isLoading) {
//       return const CommonPageScaffold(
//         title: 'Cargando...',
//         child: FullLoaderScreen(),
//       );
//     }

//     ref.listen<SucursalFormState>(sucursalFormProvider(sucursalState.sucursal!),
//         (previous, next) {
//       if (next.errorMessage!.isNotEmpty) {
//         showErrorMessage(context, next.errorMessage!);
//       }
//     });

//     return CommonPageScaffold(
//       title: appBarTitle,
//       floatingActionButton: FloatingActionButton.extended(
//           icon: Icon(
//             Icons.add_rounded,
//             color: context.theme.colorScheme.onSurface,
//           ),
//           label: Row(
//             children: [
//               Text(
//                 'Guardar',
//                 style: context.typography.bodyMedium?.copyWith(
//                     fontWeight: FontWeight.bold,
//                     color: context.theme.colorScheme.onSurface),
//               ),
//             ],
//           ),
//           elevation: 3,
//           onPressed: () {
//             final sucursalForm =
//                 ref.read(sucursalFormProvider(sucursalState.sucursal!));

//             if (sucursalForm.nombre.value.isEmpty ||
//                 sucursalForm.establecimiento.value.isEmpty ||
//                 sucursalForm.celular.value.isEmpty ||
//                 sucursalForm.provincia.value.isEmpty ||
//                 sucursalForm.ciudad.value.isEmpty ||
//                 sucursalForm.direccion.value.isEmpty) {
//               showErrorMessage(context, 'Obligatorio llenar todos los campos');
//               return;
//             }

//             ref
//                 .read(sucursalFormProvider(sucursalState.sucursal!).notifier)
//                 .onFormSubmit(currentUser.value!.uid)
//                 .then((success) {
//               if (success) {
//                 if (isCreatingNew)
//                   AppRouter.go(
//                     context,
//                     RouterNames.homePage,
//                   );
//                 showSuccessMessage(context, snackbarMsg);
//               }
//             });
//           }),
//       child: GestureDetector(
//         onTap: () {
//           FocusScope.of(context).unfocus();
//         },
//         child: _SucursalView(
//           sucursal: sucursalState.sucursal!,
//         ),
//       ),
//     );
//   }
// }

// class _SucursalView extends ConsumerWidget {
//   final Sucursal sucursal;

//   const _SucursalView({
//     required this.sucursal,
//   });

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final textStyles = Theme.of(context).textTheme;

//     return ListView(
//       children: [
//         // SizedBox(
//         //     height: 250,
//         //     width: 600,
//         //     child: ClipRRect(
//         //         borderRadius: const BorderRadius.all(Radius.circular(20)),
//         //         child: Image.asset('assets/recursos/admin/franquiciado.png',
//         //             fit: BoxFit.cover))),

//         const SizedBox(height: 15),
//         _SucursalInformation(
//           sucursal: sucursal,
//         ),
//       ],
//     );
//   }
// }

// class _SucursalInformation extends ConsumerWidget {
//   final Sucursal sucursal;

//   const _SucursalInformation({
//     required this.sucursal,
//   });

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final sucursalForm = ref.watch(sucursalFormProvider(sucursal));
//     final provinciasStream = ref.watch(provinciasStreamProvider);
//     final empresasAsyncValue = ref.watch(empresasStateProvider);
//     final isReadyForPuntosEmision =
//         ref.watch(isReadyForPuntosEmisionProvider(sucursal));
//     final puntosEmision =
//         ref.watch(sucursalFormProvider(sucursal)).puntosEmision;

//     // Inicializar selectedProvincia y selectedCanton desde empresaForm, validando que no sean vacíos o nulos
//     final selectedProvincia =
//         (ref.watch(selectedProvinciaProvider)?.isNotEmpty ?? false)
//             ? ref.watch(selectedProvinciaProvider)
//             : (sucursalForm.provincia.value.isNotEmpty
//                 ? sucursalForm.provincia.value
//                 : null);

//     final selectedCanton =
//         (ref.watch(selectedCantonProvider)?.isNotEmpty ?? false)
//             ? ref.watch(selectedCantonProvider)
//             : (sucursalForm.ciudad.value.isNotEmpty
//                 ? sucursalForm.ciudad.value
//                 : null);

//     final selectedEmpresa =
//         (ref.watch(selectedProvinciaProvider)?.isNotEmpty ?? false)
//             ? ref.watch(selectedProvinciaProvider)
//             : (sucursalForm.provincia.value.isNotEmpty
//                 ? sucursalForm.provincia.value
//                 : null);

//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 15),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Dropdown para seleccionar empresa
//           empresasAsyncValue.when(
//             data: (empresas) {
//               final empresaSelecionada = (selectedEmpresa != null &&
//                       empresas.any((empresa) => empresa.uid == selectedEmpresa))
//                   ? selectedEmpresa
//                   : null;

//               if (empresas.isEmpty) {
//                 // Mostrar mensaje cuando no hay empresas
//                 return DropdownButtonFormField<String>(
//                   value: empresaSelecionada,
//                   hint: const Text('No hay empresas disponibles'),
//                   items: empresas.map((empresa) {
//                     return DropdownMenuItem<String>(
//                       value: empresa.uid,
//                       child: Text(empresa.nombreComercial),
//                     );
//                   }).toList(),
//                   onChanged: (value) {
//                     if (value != null) {
//                       ref
//                           .read(sucursalFormProvider(sucursal).notifier)
//                           .onEmpresaChanged(value);
//                     }
//                   },
//                   decoration: InputDecoration(
//                     labelText: 'Empresa',
//                   ),
//                 );
//               }

//               // Comprobar si ya hay una empresa seleccionada en el form
//               Empresa? empresaSeleccionada;
//               try {
//                 empresaSeleccionada = empresas.firstWhere(
//                   (empresa) => empresa.uid == sucursalForm.idEmpresa,
//                 );
//               } catch (e) {
//                 empresaSeleccionada = null; // Si no se encuentra, es null
//               }

//               return DropdownButtonFormField<String>(
//                 value: empresaSeleccionada?.uid,
//                 hint: const Text('Selecciona una empresa'),
//                 items: empresas.map((empresa) {
//                   return DropdownMenuItem<String>(
//                     value: empresa.uid,
//                     child: Text(empresa.nombreComercial),
//                   );
//                 }).toList(),
//                 onChanged: (value) {
//                   if (value != null) {
//                     // Actualizar el idEmpresa en el form
//                     ref.read(sucursalFormProvider(sucursal).notifier).state =
//                         sucursalForm.copyWith(idEmpresa: value);
//                   }
//                 },
//                 decoration: InputDecoration(
//                   labelText: 'Empresa',
//                   errorText: sucursalForm.idEmpresa.isEmpty
//                       ? 'Debe seleccionar una empresa'
//                       : null,
//                 ),
//               );
//             },
//             loading: () => const CircularProgressIndicator(),
//             error: (e, _) => Text('Error al cargar empresas: $e'),
//           ),

//           const SizedBox(height: 10),

//           // Dropdown para Provincia
//           provinciasStream.when(
//             data: (provincias) {
//               // Asegurarse de que el valor de selectedProvincia no sea nulo o vacío y esté en la lista de provincias
//               final provinciaSeleccionada = (selectedProvincia != null &&
//                       provincias.any(
//                           (provincia) => provincia.id == selectedProvincia))
//                   ? selectedProvincia
//                   : null;

//               return DropdownButtonFormField<String>(
//                 value:
//                     provinciaSeleccionada, // Valor actual de la provincia seleccionada
//                 hint: const Text('Selecciona una provincia'),
//                 items: provincias.map((provincia) {
//                   return DropdownMenuItem<String>(
//                     value: provincia.id, // Usamos el ID internamente
//                     child: Text(provincia.nombre), // Mostramos el nombre
//                   );
//                 }).toList(),
//                 onChanged: (value) {
//                   if (value != null) {
//                     // Actualizar la provincia seleccionada
//                     ref.read(selectedProvinciaProvider.notifier).state = value;
//                     // Reiniciar la ciudad seleccionada
//                     ref.read(selectedCantonProvider.notifier).state = null;

//                     // Actualizar el campo provincia en el form usando el ID
//                     ref
//                         .read(sucursalFormProvider(sucursal).notifier)
//                         .onProvinciaChanged(value);
//                   }
//                 },
//                 decoration: InputDecoration(
//                   labelText: 'Provincia',
//                   errorText: sucursalForm.provincia.errorMessage,
//                 ),
//               );
//             },
//             loading: () => const CircularProgressIndicator(),
//             error: (e, _) => Text('Error al cargar provincias: $e'),
//           ),

//           const SizedBox(height: 10),

//           // Dropdown para Ciudad
//           selectedProvincia != null
//               ? provinciasStream.when(
//                   data: (provincias) {
//                     final provincia = provincias.firstWhere(
//                       (prov) => prov.id == selectedProvincia,
//                       orElse: () => provincias
//                           .first, // Aseguramos que no cause un error si no encuentra coincidencias
//                     );

//                     // Asegurarse de que el valor de selectedCanton esté en la lista de ciudades
//                     final cantonSeleccionado = (selectedCanton != null &&
//                             provincia.ciudades.contains(selectedCanton))
//                         ? selectedCanton
//                         : null;

//                     return DropdownButtonFormField<String>(
//                       value:
//                           cantonSeleccionado, // Valor actual de la ciudad seleccionada
//                       hint: const Text('Selecciona una ciudad'),
//                       items: provincia.ciudades.map((ciudad) {
//                         return DropdownMenuItem<String>(
//                           value: ciudad,
//                           child: Text(ciudad),
//                         );
//                       }).toList(),
//                       onChanged: (value) {
//                         if (value != null) {
//                           // Actualizar la ciudad seleccionada
//                           ref.read(selectedCantonProvider.notifier).state =
//                               value;
//                           // Actualizar el campo ciudad en el form
//                           ref
//                               .read(sucursalFormProvider(sucursal).notifier)
//                               .onCiudadChanged(value);
//                         }
//                       },
//                       decoration: InputDecoration(
//                         labelText: 'Ciudad',
//                         errorText: sucursalForm.ciudad.errorMessage,
//                       ),
//                     );
//                   },
//                   loading: () => const CircularProgressIndicator(),
//                   error: (e, _) => Text('Error al cargar ciudades: $e'),
//                 )
//               : DropdownButtonFormField<String>(
//                   value: null,
//                   hint: const Text('Selecciona una provincia primero'),
//                   items: const [],
//                   onChanged:
//                       null, // Deshabilitado hasta que se seleccione una provincia
//                 ),

//           const SizedBox(height: 15),
//           CustomTextField(
//             isTopField: true,
//             isBottomField: true,
//             label: 'Nombre Sucursal',
//             initialValue: sucursalForm.nombre.value,
//             onChanged: (value) => ref
//                 .read(sucursalFormProvider(sucursal).notifier)
//                 .onNombreChanged(value),
//             // onChanged: ref.read(franquiciadoFormProvider(franquiciado).notifier).onNombreChanged,
//             errorMessage: sucursalForm.nombre.errorMessage,
//           ),
//           const SizedBox(
//             height: 10,
//           ),

//           CustomTextField(
//             keyboardType: TextInputType.number,
//             isTopField: true,
//             isBottomField: true,
//             label: 'Establecimiento',
//             initialValue: sucursalForm.establecimiento.value,
//             onChanged: (value) => ref
//                 .read(sucursalFormProvider(sucursal).notifier)
//                 .onEstablecimientoChanged(value),
//             // onChanged: ref.read(franquiciadoFormProvider(franquiciado).notifier).onNombreChanged,
//             errorMessage: sucursalForm.establecimiento.errorMessage,
//           ),
//           const SizedBox(
//             height: 10,
//           ),

//           CustomTextField(
//             isTopField: true,
//             isBottomField: true,
//             label: 'Direccion',
//             keyboardType: TextInputType.multiline,
//             initialValue: sucursalForm.direccion.value,
//             onChanged: (value) => ref
//                 .read(sucursalFormProvider(sucursal).notifier)
//                 .onDireccionChanged(value),
//             errorMessage: sucursalForm.direccion.errorMessage,
//           ),
//           const SizedBox(
//             height: 10,
//           ),

//           CustomTextField(
//             hint: '098 765 4321',
//             isTopField: true,
//             isBottomField: true,
//             label: 'Celular',
//             keyboardType: TextInputType.number,
//             initialValue: sucursalForm.celular.value,
//             onChanged: (value) => ref
//                 .read(sucursalFormProvider(sucursal).notifier)
//                 .onCelularChanged(value),
//             errorMessage: sucursalForm.celular.errorMessage,
//           ),

//           const SizedBox(height: 15),

//           isReadyForPuntosEmision || puntosEmision.isNotEmpty
//               ? CardPuntosEmision(sucursal: sucursal)
//               : Center(
//                   child: Card(
//                     child: Padding(
//                       padding: EdgeInsets.all(16.0),
//                       child: Text('No existen puntos de emisión'),
//                     ),
//                   ),
//                 ),
//         ],
//       ),
//     );
//   }
// }
