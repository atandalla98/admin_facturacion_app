// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import '../../settingsSRI/models/tipo_ambiente.dart';
// import '../../settingsSRI/providers/tipo_ambiente_state.dart';

// /// Provider que manejará la selección del tipo de ambiente
// final selectedTipoComprobanteProvider = StateProvider<TipoAmbienteSRIDataModel?>((ref) => null);

// class TipoComprobanteSelector extends ConsumerWidget {
//   const TipoComprobanteSelector({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     // Obtenemos la lista de tipos de emisión desde el StreamProvider
//     final tipoAmbienteStreamAsyncValue =
//         ref.watch(tipoAmbienteSRIStreamProvider);

//     return tipoAmbienteStreamAsyncValue.when(
//       data: (tipoAmbientes) {
//         if (tipoAmbientes.isEmpty) {
//           return const Center(
//             child: Text('No hay tipos de ambiente disponibles'),
//           );
//         }

//         // Verificar y asignar el valor inicial si no está configurado
//         final selectedTipoAmbienteNotifier =
//             ref.read(selectedTipoAmbienteProvider.notifier);
//         final selectedTipoAmbiente = ref.read(selectedTipoAmbienteProvider);

//         if (selectedTipoAmbiente == null) {
//           WidgetsBinding.instance.addPostFrameCallback((_) {
//             selectedTipoAmbienteNotifier.state = tipoAmbientes.first;
//           });
//         }

//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             Text(
//               'Seleccione el Tipo de Ambiente:',
//               style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 12),
//             ),
//             const SizedBox(height: 6),
//             ...tipoAmbientes.map((tipo) {
//               final isSelected = ref.watch(selectedTipoAmbienteProvider) == tipo;
//               return AnimatedContainer(
//                 duration: const Duration(milliseconds: 300),
//                 margin: const EdgeInsets.symmetric(vertical: 4),
//                 decoration: BoxDecoration(
//                   border: Border.all(
//                     color: isSelected
//                         ? Theme.of(context).colorScheme.primary
//                         : Colors.grey.shade300,
//                   ),
//                   borderRadius: BorderRadius.circular(12),
//                   boxShadow: isSelected
//                       ? [
//                           BoxShadow(
//                             color: Theme.of(context)
//                                 .colorScheme
//                                 .primary
//                                 .withOpacity(0.2),
//                             blurRadius: 8,
//                             offset: const Offset(0, 4),
//                           ),
//                         ]
//                       : [],
//                 ),
//                 child: ListTile(
//                   leading: AnimatedContainer(
//                     duration: const Duration(milliseconds: 300),
//                     height: 20,
//                     width: 20,
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       border: Border.all(
//                         color: isSelected
//                             ? Theme.of(context).colorScheme.primary
//                             : Colors.grey,
//                         width: 2,
//                       ),
//                       color: isSelected
//                           ? Theme.of(context).colorScheme.primary
//                           : Colors.transparent,
//                     ),
//                     child: isSelected
//                         ? Icon(
//                             Icons.check,
//                             color: Theme.of(context).colorScheme.onPrimary,
//                             size: 16,
//                           )
//                         : null,
//                   ),
//                   title: Text(
//                     tipo.nombre, // Asumiendo que `nombre` es un campo del modelo
//                     style: TextStyle(
//                       color: isSelected
//                           ? Theme.of(context).colorScheme.primary
//                           : Colors.grey.shade800,
//                           fontSize: 12,
//                       fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//                     ),
//                   ),
//                   onTap: () {
//                     ref.read(selectedTipoAmbienteProvider.notifier).state = tipo;
//                   },
//                 ),
//               );
//             }),
//           ],
//         );
//       },
//       loading: () => const Center(child: CircularProgressIndicator()),
//       error: (error, stackTrace) => Center(
//         child: Text('Error al cargar los tipos de ambiente: $error'),
//       ),
//     );
//   }
// }
