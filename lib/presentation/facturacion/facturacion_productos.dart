// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import '../../common/common.dart';
// import '../home/widgets/current_user_card.dart';
// import 'state/factura_state.dart';
// import 'widgets/proceed_payment_button.dart';
// import 'widgets/productos_cardview.dart';
// import 'widgets/total_card.dart';
// import 'widgets/widgets.dart';

// class FacturacionProductosScreen extends ConsumerWidget {
//   const FacturacionProductosScreen({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final selectedClientId = ref.watch(selectedClientIdProvider);
//     final productosSeleccionados = ref.watch(productosSeleccionadosProvider);

//     const appBarTitle = 'Facturación';
//     const snackbarMsg = 'Registro Correcto' ;

//     return CommonPageScaffold(
//         title: appBarTitle,
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               const CurrentUserCard(),
              
//               const SizedBox(height: 10),
//               const ClienteSelector(),
//               const ActionButtons(),
//               const SizedBox(height: 10),
//               if (selectedClientId != null)
//                 Container(
//                     padding: const EdgeInsets.all(0),
//                     decoration: BoxDecoration(
//                         color: Theme.of(context)
//                             .colorScheme
//                             .onSurface
//                             .withOpacity(0.1),
//                         borderRadius: BorderRadius.circular(14)),
//                     child: const ProductosCardView()),
//               if (productosSeleccionados.isNotEmpty) const TotalCard(),
              
//               if (productosSeleccionados.isNotEmpty)
//                 const ProceedToPaymentButton(),
//             ],
//           ),
//         ));
//   }
// }
