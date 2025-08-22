// import 'package:admin_facturacion_app/presentation/administrador/home/home_page_pos.dart';
// import 'package:animate_do/animate_do.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// import '../../core/core.dart';
// import '../administrador/home/empresa_sucursal/empresa_seleccion_page.dart';
// import '../administrador/home/empresa_sucursal/puntos_emision_seleccion_page.dart';
// import '../administrador/home/empresa_sucursal/sucursal_seleccion_page.dart';
// import '../administrador/home/widgets/home_card_empresa.dart';
// import '../administrador/home/widgets/home_container_precio.dart';
// import '../administrador/home/widgets/home_input_buscar_producto.dart';
// import '../administrador/profile/state/profile_state.dart';
// import 'widgets/widgets.dart';
// import '../administrador/home/change_punto_emision.dart';

// class HomePosFacturacion extends ConsumerWidget {

//   const HomePosFacturacion({super.key,});
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final modoApp = ref.watch(modoAppProviderPos);
//     return Stack(
//       children: [
//         GestureDetector(
//                    onTap: () {
//             SystemChannels.textInput.invokeMethod('TextInput.hide');
//           },
//           child: FocusScope(
//             child: CommonPageScaffold(
//               automaticallyImplyLeading: false, // Desactiva el botón de "Atrás"
//               leading: IconButton(
//                     icon: const Icon(Icons.logout_outlined),
//                     onPressed: () async {
//                       ref.read(signOutProvider);
//                       final prefs = await SharedPreferences.getInstance();
//                        prefs.remove('selectedEmpresaId'); 
//                        prefs.remove('selectedSucursalId');
//                        prefs.remove('selectedPuntoEmisionId');
//                        prefs.remove('modoApp');
//                       ref.read(selectedEmpresaProvider.notifier).state = null; 
//                       ref.read(selectedSucursalProvider.notifier).state = null;
//                       ref.read(selectedPuntoEmisionProvider.notifier).state = null;
//                       ref.read(modoAppProviderPos.notifier).state = null;
//                     },
//                   ),
//               actions: [
               
//                   IconButton(
//                     icon: const Icon(Icons.swap_horiz),
//                     tooltip: 'Cambiar Punto de Emisión',
//                     onPressed: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) => const ChangePuntoEmisionPage(),
//                         ),
//                       );
//                     },
//                   ),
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
//                               flex: 3,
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
