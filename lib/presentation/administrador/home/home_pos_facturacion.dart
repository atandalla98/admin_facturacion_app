
// import 'package:animate_do/animate_do.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import '../../../core/core.dart';
// import '../../facturacion/widgets/widgets.dart';
// import 'change_punto_emision.dart';
// import 'widgets/home_card_empresa.dart';
// import 'widgets/home_container_precio.dart';
// import 'widgets/home_input_buscar_producto.dart';

// class HomePosFacturacion extends ConsumerWidget {

//   final bool modoApp;
//   const HomePosFacturacion({super.key, required this.modoApp});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     return Stack(
//       children: [
//         GestureDetector(
//           onTap: () {
//             SystemChannels.textInput.invokeMethod('TextInput.hide');
//           },
//           child: FocusScope(
//             child: CommonPageScaffold(
//               actions: [
//                 // IconButton(
//                 //             icon: Icon(isDarkmode
//                 //                 ? Icons.light_mode_outlined
//                 //                 : Icons.dark_mode_outlined),
//                 //             onPressed: () {
//                 //               ref
//                 //                   .read(themeNotifierProvider.notifier)
//                 //                   .toggleDarkmode();
//                 //             }),
//                 IconButton(
//                   onPressed: () {
//                     showModalBottomSheet(
//                       context: context,
//                       backgroundColor:
//                           Theme.of(context).scaffoldBackgroundColor,
//                       shape: const RoundedRectangleBorder(
//                         borderRadius: BorderRadius.vertical(
//                           top: Radius.circular(20),
//                         ),
//                       ),
//                       builder: (BuildContext context) {
//                         return const ProductosBottomSheet();
//                       },
//                     );
//                   },
//                   icon: const Icon(Icons.propane_rounded),
//                 ),

//                 IconButton(
//                   icon: const Icon(Icons.swap_horiz),
//                   tooltip: 'Cambiar Punto de Emisión',
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => const ChangePuntoEmisionPage(),
//                       ),
//                     );
//                   },
//                 ),
//               ],
//               title: 'Zero APP - ${modoApp}',
//               child: SingleChildScrollView(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         Row(
//                           children: [
//                             Expanded(
//                               flex: 4,
//                               child: BounceInLeft(
//                                 child: const HomeEmpresaCard(),
//                               ),
//                             ),
//                             Expanded(
//                               flex: 3,
//                               child: BounceInRight(
//                                 child: const HomeContainerPrecio(),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                     FlipInX(child: HomeInputBuscarProducto()),
//                     BounceInUp(
//                       child: Container(
//                         padding: const EdgeInsets.all(0),
//                         decoration: BoxDecoration(
//                           color: Theme.of(context)
//                               .colorScheme
//                               .onSurface
//                               .withOpacity(0.1),
//                           borderRadius: BorderRadius.circular(14),
//                         ),
//                         child: const ProductosCardViewTable(),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }