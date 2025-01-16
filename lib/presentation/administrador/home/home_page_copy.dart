
// import 'package:facturacion_app/common/common.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import '../clientes/state/cliente_state.dart';
// import '../../cliente/facturacion/state/factura_state.dart';
// import '../../cliente/facturacion/widgets/widgets.dart';
// import '../profile/state/profile_state.dart';
// import '../../usuarios/pages/complete_profile.dart';
// import 'home_state.dart';
// import 'widgets/current_user_card.dart';

// class HomePage extends ConsumerStatefulWidget {
//   HomePage({super.key});

//   final ScrollController scrollController = ScrollController();

//   @override
//   ConsumerState<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends ConsumerState<HomePage> {
//   int _selectedIndex = 0;

//   void _onItemTapped(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });

//     if (index == 1) {
//       AppRouter.go(context, RouterNames.facturasPage);
//     } else if (index == 2) {
//       AppRouter.go(context, RouterNames.clientesPage);
//     } else if (index == 3) {
//       AppRouter.go(context, RouterNames.productosPage);
//     } else if (index == 4) {
//       AppRouter.go(context, RouterNames.settingsPage);
//     }
//   }

//   BottomNavigationBarItem _buildBottomNavigationBarItem({
//     required IconData icon,
//     required String label,
//     required int index,
//   }) {
//     bool isSelected = _selectedIndex == index;
//     return BottomNavigationBarItem(
//       icon: Container(
//         decoration: BoxDecoration(
//           shape: BoxShape.circle,
//           color: isSelected
//               ? Theme.of(context).colorScheme.primary.withOpacity(0.2)
//               : Colors.transparent,
//         ),
//         padding: const EdgeInsets.all(8), // Tamaño del círculo
//         child: Icon(
//           icon,
//           color:
//               isSelected ? Theme.of(context).colorScheme.primary : Colors.grey,
//         ),
//       ),
//       label: label,
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final currentUserAsync = ref.watch(currentUserStateProvider);
//     final clientes = ref.watch(clientesStateProvider);
//     final selectedClientId = ref.watch(selectedClientIdProvider);
//     final productosSeleccionados = ref.watch(productosSeleccionadosProvider);

//     // Observar si el perfil está completo
//     final isProfileComplete = ref.watch(profileCompletionProvider);

//     if (currentUserAsync.isLoading || clientes.isLoading) {
//       return const CommonPageScaffold(
//         title: 'Loading...',
//         child: CircularProgressIndicator(),
//       );
//     }

//     if (!currentUserAsync.hasValue || currentUserAsync.hasError) {
//       return CommonPageScaffold(
//         title: 'Error',
//         child: ElevatedButton(
//           onPressed: () {
//             ref.read(signOutStateProvider);
//           },
//           child: const Text('¡Tu no has iniciado sesión!'),
//         ),
//       );
//     }

//     // Obtener el usuario actual
//     final currentUser = currentUserAsync.value!;

//     // Verificar si el perfil está completo (tanto el provider como los campos de usuario)
//     final bool userHasCompleteProfile = (currentUser.firstName != null &&
//             currentUser.firstName!.isNotEmpty) &&
//         (currentUser.lastName != null && currentUser.lastName!.isNotEmpty) &&
//         (currentUser.cedulaRuc != null && currentUser.cedulaRuc!.isNotEmpty);

//     if (!userHasCompleteProfile && !isProfileComplete) {
//       return CompleteProfilePage(idUsuario: currentUser.uid, currentUser: currentUser,);
//     }

//     return clientes.when(
//       data: (clientes) {
//         return CommonPageScaffold(
//           title: 'Zero Fact',
//           leading: TextButton(
//             child: UserAvatar(
//               photoUrl: currentUserAsync.value!.avatar,
//             ),
//             onPressed: () {
//               AppRouter.go(
//                 context,
//                 RouterNames.userProfilePage,
//                 pathParameters: {
//                   'userId': currentUserAsync.value!.uid,
//                 },
//               );
//             },
//           ),
//           actions: [],
//           bottomNavigationBar: BottomNavigationBar(
//             currentIndex: _selectedIndex,
//             onTap: _onItemTapped,
//             items: [
//               _buildBottomNavigationBarItem(
//                 icon: Icons.home_rounded,
//                 label: 'Home',
//                 index: 0,
//               ),
//               _buildBottomNavigationBarItem(
//                 icon: Icons.local_pharmacy_outlined,
//                 label: 'Facturas',
//                 index: 1,
//               ),
//               _buildBottomNavigationBarItem(
//                 icon: Icons.person_sharp,
//                 label: 'Clientes',
//                 index: 2,
//               ),
//               _buildBottomNavigationBarItem(
//                 icon: Icons.shopping_cart,
//                 label: 'Productos',
//                 index: 3,
//               ),
//               _buildBottomNavigationBarItem(
//                 icon: Icons.settings,
//                 label: 'Ajustes',
//                 index: 4,
//               ),
//             ],
//           ),
//           child: clientes.isEmpty
//               ? const Center(
//                   child: Text(
//                       '¡Aún no hay publicaciones! Empieza a seguir a otros.'),
//                 )
//               : SingleChildScrollView(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Row(
//                         crossAxisAlignment: CrossAxisAlignment.center,
//                         children: [
//                           Expanded(child: const CurrentUserCard()),
                          
//                           selectedClientId != null
//                           ? Expanded(child: const ClienteSelector())
//                           : SizedBox()
//                         ],
//                       ),
              
//                       const SizedBox(height: 10),
//                       const ActionButtons(),
//                       const SizedBox(height: 10),
//                       if (selectedClientId != null)
//                         Container(
//                             padding: const EdgeInsets.all(0),
//                             decoration: BoxDecoration(
//                                 color: Theme.of(context)
//                                     .colorScheme
//                                     .onSurface
//                                     .withOpacity(0.1),
//                                 borderRadius: BorderRadius.circular(14)),
//                             child: const ProductosCardView()),
//                       if (productosSeleccionados.isNotEmpty) const TotalCard(),
//                       if (productosSeleccionados.isNotEmpty)
//                         const ProceedToPaymentButton(),

//                       // ListView.builder(
//                       //   controller: widget.scrollController,
//                       //   itemCount: clientes.length,
//                       //   shrinkWrap: true,
//                       //   itemBuilder: (context, index) {
//                       //     return ClienteCard(
//                       //       currentUserId: currentUser.value!.uid,
//                       //       cliente: clientes[index],
//                       //     );
//                       //   },
//                       // ),
//                     ],
//                   ),
//                 ),
//         );
//       },
//       loading: () {
//         return const CommonPageScaffold(
//           title: 'Cargando noticias...',
//           child: Center(
//             child: CircularProgressIndicator(),
//           ),
//         );
//       },
//       error: (error, stackTrace) {
//         debugPrint('Error: $error');
//         return const CommonPageScaffold(
//           title: 'Error',
//           child: Text('Error cargando publicaciones!'),
//         );
//       },
//     );
//   }
// }
